# Generated from authenticated official release assets. Do not edit by hand.
cask "microfat" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.0"
  sha256 arm64_linux:  "597b8a9d7a7a78b801d54e9627a9fb0b5d67d50099ee3a9c5bf415fa62b5316f",
         x86_64_linux: "42b25c04135a3b468d8f21861e011590e66dbab0fc18acfec1d9b04015850d45"

  url "https://github.com/nodewright/microfat/releases/download/v#{version}/microfat_#{version}_linux_#{arch}.tar.gz"
  name "microfat"
  desc "Microarchitecture-specialized Go executables"
  homepage "https://github.com/nodewright/microfat"

  depends_on arch: [:x86_64, :arm64]
  depends_on :linux

  binary "microfat"
  binary "microfat-stub"
  binary "microfat-stub-minimal"

  preflight_steps do
    write_file "microfat-distribution.json", '{"schema":1,"owner":"homebrew"}', append_newline: true
    set_permissions "microfat-distribution.json", "0644"
  end
end
