#include <nix/fetchers/fetchers.hh>
#include <nix/util/processes.hh>
#include <nix/util/source-accessor.hh>
#include <nix/util/url.hh>

namespace nix::fetchers {
struct PyPI : InputScheme {
    std::string_view schemeName() const override { return "pypi"; }
    std::string schemeDescription() const override { return "PyPI wheel"; }

    const std::map<std::string, AttributeInfo> &allowedAttrs() const override {
        static const std::map<std::string, AttributeInfo> attrs{
            {"package", {}}, {"python", {}}, {"platform", {}}};
        return attrs;
    }

    std::optional<Input> inputFromURL(const Settings &, const ParsedURL &, bool) const override {
        return {};
    }

    std::optional<Input> inputFromAttrs(const Settings &, const Attrs &attrs) const override {
        Input input;
        input.attrs = attrs;
        return input;
    }

    ParsedURL toURL(const Input &input) const override {
        auto url = parseURL("pypi:" + getStrAttr(input.attrs, "package"));
        for (auto key : {"python", "platform"})
            if (auto value = maybeGetStrAttr(input.attrs, key))
                url.query[key] = *value;
        return url;
    }

    std::pair<ref<SourceAccessor>, Input>
    getAccessor(const Settings &settings, Store &store, const Input &input) const override {
        auto result = runProgram(PYTHON, false, {
            "-I", RESOLVER, getStrAttr(input.attrs, "package"),
            maybeGetStrAttr(input.attrs, "python").value_or(""),
            maybeGetStrAttr(input.attrs, "platform").value_or("")});
        auto url = result.substr(result.find('\n') + 1);
        auto file = Input::fromAttrs(settings, {{"type", std::string("file")}, {"url", url}});
        auto [source, locked] = file.getAccessor(settings, store);
        HashSink sink(HashAlgorithm::SHA256);
        source->readFile(CanonPath::root, sink);
        if (sink.finish().hash != Hash::parseAny(result.substr(0, result.find('\n')), HashAlgorithm::SHA256))
            throw Error("PyPI checksum mismatch for %s", url);
        return {source, locked};
    }
};

extern "C" void nix_plugin_entry() {
    registerInputScheme(std::make_shared<PyPI>());
}
} // namespace nix::fetchers
