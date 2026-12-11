# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.23"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.23/reactor-cli_v1.20261211.23_darwin-arm64.tar.gz"
      sha256 "f59a4a3c03eadfbb906fbeb8e68c559815e636303b29b08b81fc96bf8f98023a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.23/reactor-cli_v1.20261211.23_darwin-amd64.tar.gz"
      sha256 "4da5a0e1a80cf62dd3a801d8b47c9934517ff193a64e334b00ee897b2ef462c1"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.23/reactor-cli_v1.20261211.23_linux-arm64.tar.gz"
      sha256 "e55924669c64b4f3698e1975dee645474e99e0d18d98013450e5c16a70ee8374"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.23/reactor-cli_v1.20261211.23_linux-amd64.tar.gz"
      sha256 "407c8470c5c1ca9f6cbf1ed17be268e9c661150aefc5447409437961033ad4f2"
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
