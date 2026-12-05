# Homebrew cask for KubeMonitor — copy into a `homebrew-tap` repo at Casks/kubemonitor.rb.
# Install:
#   brew tap govind0229/homebrew-tap
#   brew install --cask kubemonitor
# Assets come from the public releases repo (govind0229/kubemonitor),
# so no token is needed. `version` and `sha256` are bumped by the release workflow
# (or manually: sha256 of the macos-universal pkg below).
cask "kubemonitor" do
  version "0.1.1"
  sha256 "cc71482589738afe2bc9dab6477c37bf32bb6c146c616f5c46b206dd451edb13"

  url "https://github.com/govind0229/kubemonitor/releases/download/v#{version}/KubeMonitor-v#{version}-macos-universal.pkg"
  name "KubeMonitor"
  desc "Kubernetes cluster monitor"
  homepage "https://github.com/govind0229/kubemonitor"

  # .pkg install bypasses quarantine: no Gatekeeper prompt even unsigned.
  pkg "KubeMonitor-v#{version}-macos-universal.pkg"

  uninstall pkgutil: "com.govind0229.kubemonitor",
            delete:  "/Applications/KubeMonitor.app"
end
