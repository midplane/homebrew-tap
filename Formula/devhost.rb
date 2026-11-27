class Devhost < Formula
  desc "Map *.localhost HTTPS domains to local ports via Caddy"
  homepage "https://github.com/midplane/devhost"
  url "https://github.com/midplane/devhost/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6182148a6681943af0bb245fa8550b117dfb101d3a19ed9a19ab7a5baa467db2"
  license "MIT"

  depends_on "caddy"

  def install
    bin.install "devhost.sh" => "devhost"
  end

  def caveats
    <<~EOS
      Trust Caddy's local root CA once so browsers accept *.localhost certs:

        #{bin}/devhost trust
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/devhost rm 2>&1", 1)
  end
end
