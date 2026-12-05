# Homebrew cask for KubeMonitor — copy into a `homebrew-tap` repo at Casks/kubemonitor.rb.
# Install:
#   brew tap govind0229/homebrew-tap
#   brew install --cask kubemonitor
# Assets come from the public releases repo (govind0229/kubemonitor),
# so no token is needed. `version` and `sha256` are bumped by the release workflow
# (or manually: sha256 of the macos-universal pkg below).
cask "kubemonitor" do
  version "0.1.0"
  sha256 "c766f0be81246c7abe54e5cb892fb7d30f3d9d2c323f680bc78ebce615c58fb0"

  url "https://github.com/govind0229/kubemonitor/releases/download/v#{version}/KubeMonitor-v#{version}-macos-universal.pkg"
  name "KubeMonitor"
  desc "Kubernetes cluster monitor"
  homepage "https://github.com/govind0229/kubemonitor"

  # .pkg install bypasses quarantine: no Gatekeeper prompt even unsigned.
  pkg "KubeMonitor-v#{version}-macos-universal.pkg"

  uninstall pkgutil: "com.craftkube.kubemonitor",
            delete:  "/Applications/KubeMonitor.app"
end
