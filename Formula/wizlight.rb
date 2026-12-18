class Wizlight < Formula
  desc "Async client for Philips WiZ smart bulbs over the local UDP protocol, plus the wizlight CLI"
  homepage "https://github.com/LucasAmion/wizlight-rs"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/LucasAmion/wizlight-rs/releases/download/v0.1.3/wizlight-aarch64-apple-darwin.tar.xz"
      sha256 "b54a9a377ef2f9df7b321e817afa2ec833c275398a9e75cd2d9a54a34e294f66"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LucasAmion/wizlight-rs/releases/download/v0.1.3/wizlight-x86_64-apple-darwin.tar.xz"
      sha256 "62ff9fc0aa67363ca48e390423936618538b1afad78ba2b8ecc95adfaf89d020"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/LucasAmion/wizlight-rs/releases/download/v0.1.3/wizlight-aarch64-unknown-linux-musl.tar.xz"
      sha256 "9181b3af939bca283021f5b62b78269adc1f6dd50ea7e8f937e81cce5cf50d29"
    end
    if Hardware::CPU.intel?
      url "https://github.com/LucasAmion/wizlight-rs/releases/download/v0.1.3/wizlight-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e28d14af5ef91566bb12ad4f7617f75306c8b2850a81f3e4049ec15593148856"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "wizlight"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "wizlight"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "wizlight"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "wizlight"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
