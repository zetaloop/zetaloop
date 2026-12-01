using System;
using System.Collections.Generic;
using System.IO;
using System.Text;

public static class Antigravity
{
    public static void PreferZsh(string path)
    {
        using (var file = File.Open(path, FileMode.Open, FileAccess.ReadWrite, FileShare.None))
        using (var reader = new BinaryReader(file))
        {
            byte[] image = reader.ReadBytes(checked((int)file.Length));
            Func<int, int> word = p => BitConverter.ToInt32(image, p);
            int pe = word(0x3c);
            int machine = BitConverter.ToUInt16(image, pe + 4);
            if (word(pe) != 0x4550 || (machine != 0x8664 && machine != 0xaa64))
                throw new InvalidDataException("Expected an x64 or ARM64 PE executable");
            bool arm = machine == 0xaa64;
            int text = Section(image, pe, ".text"), rdata = Section(image, pe, ".rdata");
            int textStart = word(text + 20), textRva = word(text + 12);
            int dataStart = word(rdata + 20), dataEnd = dataStart + word(rdata + 16);
            int dataDelta = word(rdata + 12) - dataStart;
            int zsh = Find(image, dataStart, dataEnd, Encoding.ASCII.GetBytes("zsh")) + dataDelta;

            // Go's functab entries contain a text-relative PC and an offset to _func.
            byte[] header = { 0xf1, 0xff, 0xff, 0xff, 0, 0, (byte)(arm ? 4 : 1), 8 };
            int pcln = Find(image, dataStart, dataEnd, header);
            int count = word(pcln + 8), names = pcln + word(pcln + 32);
            int namesEnd = pcln + word(pcln + 40), table = pcln + word(pcln + 64);
            var sites = new List<int>();
            foreach (var target in new[] {
                new { Name = "GetDefaultShellName", Literal = "pwsh", Count = 2 },
                new { Name = "NewLocalTerminal", Literal = "pwsh.exe", Count = 1 }
            })
            {
                string symbol = "google3/third_party/jetski/terminal/terminal." + target.Name;
                int name = Find(image, names, namesEnd, Encoding.ASCII.GetBytes(symbol + "\0")) - names;
                byte[] literal = Encoding.ASCII.GetBytes(target.Literal);
                int previous = sites.Count;
                for (int i = 0; i < count; i++)
                {
                    int entry = table + i * 8;
                    if (word(table + word(entry + 4) + 4) != name)
                        continue;
                    int start = textStart + word(entry), end = textStart + word(entry + 8);
                    for (int p = start; p + 12 <= end; p += arm ? 4 : 1)
                    {
                        int pc = textRva + p - textStart;
                        if (Redirect(image, p, pc, arm, literal, dataDelta, zsh))
                            sites.Add(p);
                    }
                    break;
                }
                if (sites.Count - previous != target.Count)
                    throw new InvalidDataException("Unexpected shell references in " + symbol);
            }
            foreach (int p in sites)
            {
                file.Position = p;
                file.Write(image, p, 12);
            }
        }
    }

    private static bool Redirect(byte[] image, int p, int pc, bool arm, byte[] literal, int dataDelta, int zsh)
    {
        if (arm)
        {
            // ADRP X0; ADD X0, X0, #offset; ORR X1, XZR, #length (or MOV X1, #length).
            uint page = BitConverter.ToUInt32(image, p), add = BitConverter.ToUInt32(image, p + 4);
            uint length = BitConverter.ToUInt32(image, p + 8);
            if ((page & 0x9f00001f) != 0x90000000 || (add & 0xffc003ff) != 0x91000000 ||
                (length != (literal.Length == 4 ? 0xb27e03e1u : 0xb27d03e1u) &&
                 length != (0xd2800001u | (uint)literal.Length << 5)))
                return false;
            int pages = (int)(((page >> 5 & 0x7ffff) << 2) | (page >> 29 & 3));
            int address = (pc & ~4095) + (pages << 12) + (int)(add >> 10 & 4095);
            if (!Matches(image, address - dataDelta, literal))
                return false;
            uint delta = (uint)((zsh >> 12) - (pc >> 12));
            BitConverter.GetBytes(0x90000000u | (delta & 3) << 29 | (delta >> 2 & 0x7ffff) << 5).CopyTo(image, p);
            BitConverter.GetBytes(0x91000000u | (uint)(zsh & 4095) << 10).CopyTo(image, p + 4);
            BitConverter.GetBytes(0xd2800061u).CopyTo(image, p + 8); // MOV X1, #3
        }
        else
        {
            // LEA RAX, [RIP+disp32]; MOV EBX, length.
            if (image[p] != 0x48 || image[p + 1] != 0x8d || image[p + 2] != 0x05 ||
                image[p + 7] != 0xbb || BitConverter.ToInt32(image, p + 8) != literal.Length)
                return false;
            int next = pc + 7;
            if (!Matches(image, next + BitConverter.ToInt32(image, p + 3) - dataDelta, literal))
                return false;
            BitConverter.GetBytes(zsh - next).CopyTo(image, p + 3);
            image[p + 8] = 3;
        }
        return true;
    }

    private static int Section(byte[] image, int pe, string name)
    {
        int start = pe + 24 + BitConverter.ToUInt16(image, pe + 20);
        for (int i = 0; i < BitConverter.ToUInt16(image, pe + 6); i++)
        {
            int p = start + i * 40;
            if (Encoding.ASCII.GetString(image, p, 8).TrimEnd('\0') == name)
                return p;
        }
        throw new InvalidDataException("Missing PE section " + name);
    }

    private static int Find(byte[] image, int start, int end, byte[] value)
    {
        while (start <= end - value.Length)
        {
            int p = Array.IndexOf(image, value[0], start, end - value.Length - start + 1);
            if (p < 0) break;
            if (Matches(image, p, value)) return p;
            start = p + 1;
        }
        throw new InvalidDataException("Missing " + BitConverter.ToString(value));
    }

    private static bool Matches(byte[] image, int p, byte[] value)
    {
        if (p < 0 || p > image.Length - value.Length) return false;
        for (int i = 0; i < value.Length; i++)
            if (image[p + i] != value[i]) return false;
        return true;
    }
}
