cask "tailscale-proxy-app" do
  version "0.1.3"

  on_intel do
    url "https://github.com/e-kotov/tailscale-proxy-app/releases/download/v0.1.3/tailscale-proxy-app_0.1.3_macOS_x86_64.tar.gz"
    sha256 "71fbd0615f5966493b7b128d93730408d8626a0a3ec5744267b04462ed0cea4e"
  end

  on_arm do
    url "https://github.com/e-kotov/tailscale-proxy-app/releases/download/v0.1.3/tailscale-proxy-app_0.1.3_macOS_arm64.tar.gz"
    sha256 "6b5cc3ed5a58aa84df48879fcafb6c49a0372c478edb9c16e021182c65fd2271"
  end

  name "Tailscale Proxy App"
  desc "GUI proxy app for Tailscale exit nodes (no root required)"
  homepage "https://github.com/e-kotov/tailscale-proxy-app"

  binary "tailscale-proxy-app"

  zap trash: [
    "~/.config/tailscale-proxy-app",
  ]
end
