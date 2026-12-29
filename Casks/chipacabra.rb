# typed: strict
# frozen_string_literal: true

cask "chipacabra" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.26.1"
  sha256 arm:   "366e2ea4cefd5609d5cde12ebcfcea54eb3fc75e1dde4e39b143b67760ec97c2",
         intel: "4a23fe1dca5410faade134c26756711b5baee572025716f673a2792f36004ea7"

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
