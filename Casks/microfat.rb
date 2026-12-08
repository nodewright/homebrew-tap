# Generated from authenticated official release assets. Do not edit by hand.
cask "microfat" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.1"
  sha256 arm64_linux:  "d9ae2194426cd1e5baca45202634d735b7053379a39d6bc6504f290b5b4f0327",
         x86_64_linux: "6e169ec9dff49ef414ab7e57869b194f450338ca5dedc037ba91b9ad263485fd"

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
