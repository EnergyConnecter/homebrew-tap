# Rendered by dist/render-formula.sh from the release's SHA256SUMS. Do not edit by hand.
class EcCli < Formula
  desc "Energy Connect command-line client for the public API"
  homepage "https://github.com/EnergyConnecter/ec-cli"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/EnergyConnecter/ec-cli/releases/download/v0.1.3/ec-aarch64-apple-darwin.tar.gz"
      sha256 "a388db323147770ffcd3f305438a6851b1cbd358f1f1e574387c6a9a1f213eca"
    end
    on_intel do
      url "https://github.com/EnergyConnecter/ec-cli/releases/download/v0.1.3/ec-x86_64-apple-darwin.tar.gz"
      sha256 "5d841496e8ce8d9adddbc895dcc71fc6b16cf702013085d980c41c16b808691c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EnergyConnecter/ec-cli/releases/download/v0.1.3/ec-aarch64-unknown-linux-musl.tar.gz"
      sha256 "551e263cac1d2090935c2a8bbd2d0a0c7a1a8694d96d5e492583ed3d75f30761"
    end
    on_intel do
      url "https://github.com/EnergyConnecter/ec-cli/releases/download/v0.1.3/ec-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ca9325cfcf3c22bed9a7916b30a3798a180fcb41a11678c7641f62dca71640c"
    end
  end

  # homebrew-core has an unrelated `ec` formula that also installs bin/ec.
  conflicts_with "ec"

  def install
    bin.install "ec"
  end

  test do
    assert_equal "ec #{version}", shell_output("#{bin}/ec --version").strip
  end
end
