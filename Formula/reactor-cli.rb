# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.13"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.13/reactor-cli_v1.20261211.13_darwin-arm64.tar.gz"
      sha256 "d05253351ea49e9f69e000548d01f1f95efa8581c5a03b3fc0689f0dce9b27aa"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.13/reactor-cli_v1.20261211.13_darwin-amd64.tar.gz"
      sha256 "7a740db38da74e83b78470cc17bd3a0f8556bbcec18e80b942ef80d4d1796511"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.13/reactor-cli_v1.20261211.13_linux-arm64.tar.gz"
      sha256 "257dc6e7e50d8744b861e4dd4d1b1c80b5d33ec495f27488429ba26df15770ea"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.13/reactor-cli_v1.20261211.13_linux-amd64.tar.gz"
      sha256 "329fc174d3c8b43473650a8e639ae0b7bc1619ab3d1ba86f524557e47034b2b8"
    end
  end

  def install
    bin.install "reactor"
    # `reactor upgrade` reads this file and prints the command instead of
    # replacing a binary that Homebrew owns.
    (lib/"reactor-cli/upgrade-command").write "brew upgrade reactor-team/tools/reactor-cli\n"
  end

  test do
    output = shell_output("#{bin}/reactor version 2>&1")
    assert_match version.to_s, output
    assert_equal "brew upgrade reactor-team/tools/reactor-cli\n",
                 (lib/"reactor-cli/upgrade-command").read
  end
end
