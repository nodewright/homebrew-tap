# Generated from authenticated official release assets. Do not edit by hand.
cask "microfat" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.0"
  sha256 arm64_linux:  "6df0267aadb2ec07dd50c8a5d3747aefeb12acc314b51ae8dab818c94b0bc344",
         x86_64_linux: "719aba2df5ec6ebd191fc25ce94449978b1d6e637ebd7e3bc2ec1eb505670630"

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
