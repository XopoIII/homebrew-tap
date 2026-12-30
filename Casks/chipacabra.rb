# typed: strict
# frozen_string_literal: true

cask "chipacabra" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.29.0"
  sha256 arm:   "b1441845545c8ddae98918d67539527b574a5666224c6af3ad89a303fe7a6cb3",
         intel: "b1802916dd7f606758a86c8ac6f4848506161dbe1a09d2ede114c08168164f48"

  url "https://github.com/Xopoiii/Chipacabra/releases/download/v#{version}/chipacabra-gui-#{arch}-apple-darwin.dmg"
  name "Chipacabra"
  desc "Inventory-first software updater"
  homepage "https://github.com/Xopoiii/Chipacabra"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Chipacabra.app"
end
