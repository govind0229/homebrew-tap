# Homebrew cask for KubeMonitor — copy into a `homebrew-tap` repo at Casks/kubemonitor.rb.
# Install:
#   brew tap govind0229/homebrew-tap
#   brew install --cask kubemonitor
# Assets come from the public releases repo (govind0229/kubemonitor),
# so no token is needed. `version` and `sha256` are bumped by the release workflow
# (or manually: sha256 of the macos-universal zip below).
cask "kubemonitor" do
  version "0.1.0"
  sha256 "31c9b915aba5cb0369978a38bd9db82c5d9914a678eb463ae8f0f876948e0ad1"

  url "https://github.com/govind0229/kubemonitor/releases/download/v#{version}/KubeMonitor-v#{version}-macos-universal.zip"
  name "KubeMonitor"
  desc "Kubernetes cluster monitor"
  homepage "https://github.com/govind0229/kubemonitor"

  app "KubeMonitor.app"

  # No postflight/system_command stanzas: they would force `brew trust` on
  # third-party taps. The app is unsigned — users right-click → Open once.
  caveats <<~EOS
    KubeMonitor is ad-hoc signed (not notarized). On first launch either
    right-click → Open, or remove the quarantine flag:
      xattr -dr com.apple.quarantine /Applications/KubeMonitor.app
  EOS
end
