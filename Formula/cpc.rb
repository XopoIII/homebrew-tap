# frozen_string_literal: true

class Cpc < Formula
  desc "Command-line interface for the Chipacabra software updater"
  homepage "https://github.com/Xopoiii/Chipacabra"
  version "0.28.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.28.0/cpc-aarch64-apple-darwin.tar.gz"
      sha256 "bf5380ac86c651f9bbd11abd32881687dffd3192046310b6c519284085376d9c"
    end

    on_intel do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.28.0/cpc-x86_64-apple-darwin.tar.gz"
      sha256 "283d8de357560e659a69dd5a8edff2c1cd5f73d977027489c509cd6fa4b65920"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Xopoiii/Chipacabra/releases/download/v0.28.0/cpc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8d2067c2e00dad051343613f0b3b0cc3d7918257947b6edfd3a81ec38351532a"
    end
  end

  def install
    bin.install "cpc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cpc --version")
  end
end
