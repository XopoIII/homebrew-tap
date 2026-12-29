# frozen_string_literal: true

class Cpc < Formula
  desc "Command-line interface for the Chipacabra software updater"
  homepage "https://github.com/Xopoiii/Chipacabra"
  version "0.26.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.26.1/cpc-aarch64-apple-darwin.tar.gz"
      sha256 "dcb51a0acf43b19e6e3ca91554b6ccca124cd06146b1d77afc5ce032f82db89b"
    end

    on_intel do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.26.1/cpc-x86_64-apple-darwin.tar.gz"
      sha256 "6ebe077f647dda5dc48f1400d6605d0e4e3916ded94a0cdb0762b3e0dbc274e9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.26.1/cpc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d68b4922569a40bbdf794c818b7cb92095402ad5f18a8b0e1c4de5c779d978d"
    end
  end

  def install
    bin.install "cpc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cpc --version")
  end
end
