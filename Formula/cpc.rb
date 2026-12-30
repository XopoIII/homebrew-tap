# frozen_string_literal: true

class Cpc < Formula
  desc "Command-line interface for the Chipacabra software updater"
  homepage "https://github.com/Xopoiii/Chipacabra"
  version "0.29.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.29.0/cpc-aarch64-apple-darwin.tar.gz"
      sha256 "9c73b4cde75b4bef64b94b9799c07d57388014c5abce8de3576710294a25d8d8"
    end

    on_intel do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.29.0/cpc-x86_64-apple-darwin.tar.gz"
      sha256 "26391640ab07fb4dd3b69f1a806161c0975e254a404ceb17751858fc27a1fd6b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.29.0/cpc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2ed492ecad4e9f626f8a6a1fe10be1dfa0293675959ed78768a71f56502707a"
    end
  end

  def install
    bin.install "cpc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cpc --version")
  end
end
