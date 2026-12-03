class TailscaleProxy < Formula
  desc "Lightweight CLI proxy for Tailscale exit nodes (no root required). Exposes a local HTTP/SOCKS5 proxy."
  homepage "https://github.com/e-kotov/tailscale-proxy-app"
  license "BSD-3-Clause"
  version "0.1.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/e-kotov/tailscale-proxy-app/releases/download/v0.1.3/tailscale-proxy_0.1.3_macOS_arm64.tar.gz"
      sha256 "0bf4aef675d8ab7f394686b421e6d9bcf4bf2345f1e0b02b8aa233361fd61abd"
    else
      url "https://github.com/e-kotov/tailscale-proxy-app/releases/download/v0.1.3/tailscale-proxy_0.1.3_macOS_x86_64.tar.gz"
      sha256 "88022060dd42431ef1511d7bc3d7ed20e994488d24d6cb85298d87f63e9d0938"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/e-kotov/tailscale-proxy-app/releases/download/v0.1.3/tailscale-proxy_0.1.3_linux_arm64.tar.gz"
      sha256 "9a8576fbdf83f115d7fd7fc93866a1154ada69aa347916eb08afa80eb0b37fa9"
    else
      url "https://github.com/e-kotov/tailscale-proxy-app/releases/download/v0.1.3/tailscale-proxy_0.1.3_linux_x86_64.tar.gz"
      sha256 "cfc7c5d8e33b59edadb55aa5e3cb4b28b524bcb27ca2df891bc5049685a940e2"
    end
  end

  def install
    bin.install "tailscale-proxy"
  end

  test do
    system "#{bin}/tailscale-proxy --version"
  end
end
