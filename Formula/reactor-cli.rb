# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.21"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.21/reactor-cli_v1.20261208.21_darwin-arm64.tar.gz"
      sha256 "264cd65e6d056b7c1265e4ec53fa6404b9c768c1bffd6d07d4b99ca9e696daed"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.21/reactor-cli_v1.20261208.21_darwin-amd64.tar.gz"
      sha256 "4f1d172e0d30e72eeaec9a71ca2b2e17b027680e9a4d56207f00c83b9bd849e2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.21/reactor-cli_v1.20261208.21_linux-arm64.tar.gz"
      sha256 "12311a57bd34aea35244a0e91387fd71b715ac38704de9af841f9af9752f423a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.21/reactor-cli_v1.20261208.21_linux-amd64.tar.gz"
      sha256 "ff1025fada1f9e4f14afe5c3df3a3c4dc25b41cf5b3b443ea43587b62e87a401"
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
