# Homebrew cask for KubeMonitor — copy into a `homebrew-tap` repo at Casks/kubemonitor.rb.
# Install:
#   brew tap govind0229/homebrew-tap
#   brew install --cask kubemonitor
# Assets come from the public releases repo (govind0229/kubemonitor),
# so no token is needed. `version` and `sha256` are bumped by the release workflow
# (or manually: sha256 of the macos-universal zip below).
cask "kubemonitor@0.1.4" do
  version "0.1.4"
  sha256 "f78b3a746a3d707b68ce9947acf30cfd2ecb3d226da192d87179256eaf46e744"

  url "https://github.com/govind0229/kubemonitor/releases/download/v#{version}/KubeMonitor-v#{version}-macos-universal.zip"
  name "KubeMonitor"
  desc "Kubernetes cluster monitor"
  homepage "https://github.com/govind0229/kubemonitor"

  # Plain app copy: brew installs as the current user, so no sudo prompt and the
  # bundle stays user-owned (the in-app updater can replace it). No postflight
  # stanza: it would force `brew trust` on third-party taps.
  app "KubeMonitor.app"

  caveats <<~EOS
    KubeMonitor is ad-hoc signed (not notarized). On first launch either
    right-click -> Open, or remove the quarantine flag:
      xattr -dr com.apple.quarantine /Applications/KubeMonitor.app
  EOS
end
