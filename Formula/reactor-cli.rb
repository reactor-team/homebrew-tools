# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261218.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.4/reactor-cli_v1.20261218.4_darwin-arm64.tar.gz"
      sha256 "56313bb374ef5b29cfa4fee1aa4140305de2a6404d9e7808bd6253705a607ce0"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.4/reactor-cli_v1.20261218.4_darwin-amd64.tar.gz"
      sha256 "39cd029286c29085dcf959bbc10971aabcb0c8a27bcfd4e5ea67cc3244884920"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.4/reactor-cli_v1.20261218.4_linux-arm64.tar.gz"
      sha256 "6ac47bbf17c9343aad1e0688eaf217ce5e0e57e16288e1389ed4eeb8b282d4d1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261218.4/reactor-cli_v1.20261218.4_linux-amd64.tar.gz"
      sha256 "d7caa6cab1eef4e946d830f4d9fdae986a214d68046c843425b1762c9f0708de"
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
