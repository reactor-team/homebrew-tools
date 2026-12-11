# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.35"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.35/reactor-cli_v1.20261211.35_darwin-arm64.tar.gz"
      sha256 "39e346d2e96f9a4b1b42c3d0cac7ad2d09c7d1ee414e6fcf84d3cf8b25dcec91"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.35/reactor-cli_v1.20261211.35_darwin-amd64.tar.gz"
      sha256 "d031db5f8917279835dee68ced198f56a44f389ad2b4b51f8f94dca4c766040c"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.35/reactor-cli_v1.20261211.35_linux-arm64.tar.gz"
      sha256 "eeb3c6602bcc7a45bc85d12c56e580be7af809e83e8ed1c0bcab09681098507c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.35/reactor-cli_v1.20261211.35_linux-amd64.tar.gz"
      sha256 "6a85f9a6beffd7feeab31503e3e9e6dad1d22e8d72de8b026bf79c84c6249dbd"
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
