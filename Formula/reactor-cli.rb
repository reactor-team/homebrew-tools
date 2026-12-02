# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.21"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.21/reactor-cli_v1.20261202.21_darwin-arm64.tar.gz"
      sha256 "63d1f71082d3575b1944d4db391b23651244e0cc8dd2dff9a3f9b0d091acbdca"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.21/reactor-cli_v1.20261202.21_darwin-amd64.tar.gz"
      sha256 "16ddb4043b7229655eb0595f582d76b0b4366e9aad8fbbdc226914a357918871"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.21/reactor-cli_v1.20261202.21_linux-arm64.tar.gz"
      sha256 "c4220dd82cad11f961074ce2276b927f7da6b491af089cbb8d7a6a8987d83900"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.21/reactor-cli_v1.20261202.21_linux-amd64.tar.gz"
      sha256 "749bc3436430bdff76a35154fb802d391b431fa207ac7cfc11680798ec7576e8"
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
