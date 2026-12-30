# typed: strict
# frozen_string_literal: true

cask "chipacabra" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.28.0"
  sha256 arm:   "a865a51c29c97ee71ff0999cc9f57aabf7512424853e8273497fb3fc4cd067af",
         intel: "05b86482ac65c2703ba663d2fa5b81d823ecf0ad061472876c717fc790546c5f"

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
