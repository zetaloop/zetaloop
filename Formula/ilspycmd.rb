class Ilspycmd < Formula
  desc "Command-line .NET assembly decompiler"
  homepage "https://github.com/icsharpcode/ILSpy"
  url "https://api.nuget.org/v3-flatcontainer/ilspycmd.any/11.3.0.10298/ilspycmd.any.11.3.0.10298.nupkg"
  sha256 "5c4ca58e1ce27bcf7fc1b3b73afdf97e40a7132647e59f5d8577c4d0605663c4"
  license "MIT"

  livecheck do
    url "https://api.nuget.org/v3-flatcontainer/ilspycmd.any/index.json"
    strategy :json do |json|
      json["versions"]&.grep(/^\d+(?:\.\d+)+$/)&.last
    end
  end

  uses_from_macos "unzip" => :build

  def install
    system "unzip", "-q", "ilspycmd.any.#{version}.nupkg", "-d", "package"
    libexec.install Dir["package/tools/net10.0/any/*"]
    (bin/"ilspycmd").write_env_script "dotnet", [libexec/"ilspycmd.dll"], {}
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ilspycmd --version")
  end
end
