cask "swale" do
  arch arm: "arm64", intel: "x64"
  os macos: "osx", linux: "linux"

  version "1.3.1"
  sha256 arm:          "963ae7f8f68aedbb7861c33b218403cd8d3e9b976b4eb0b1a5875f321a649ef7",
         intel:        "7bd881e2b3c6fc7a5ec4dea3b8ff649363c713a172dfc3f34211ea704f238f29",
         arm64_linux:  "2a7285e1932ff605e8853cff4766cbdfcb27ab4f33ce07328f7e0776bd714a39",
         x86_64_linux: "e8a69a421057b0dd236e1c85ffe0b702ce7cda74e6bbdac47fefc7bce8889142"

  url "https://github.com/swaleio/swale-cli/releases/download/v#{version}/swale-cli-#{os}-#{arch}"
  name "Swale CLI"
  desc "Push and pull files, manage workflows and start runs on Swale"
  homepage "https://swale.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  container type: :naked

  binary "swale-cli-#{os}-#{arch}", target: "swale"

  zap trash: "~/.swale"
end
