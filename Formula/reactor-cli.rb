# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.20"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.20/reactor-cli_v1.20261204.20_darwin-arm64.tar.gz"
      sha256 "cbf51168a00dfcfde47af7cbecdf9cc62d25907b24e1b8dfe47ecd26758d1c37"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.20/reactor-cli_v1.20261204.20_darwin-amd64.tar.gz"
      sha256 "b34d6d8fcd4abd05222d24e0ccc3955c618d8cfe6fc2da259f2f172bb6584897"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.20/reactor-cli_v1.20261204.20_linux-arm64.tar.gz"
      sha256 "5cc0bf485186870c5fcaaa2cc9514f038719f6620b3308ad47e1a42ed0fdafd9"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.20/reactor-cli_v1.20261204.20_linux-amd64.tar.gz"
      sha256 "79ab370369b048b35b1a27384a5e89ae79ea8fcda2b3ff1662d697ecaa9b33ce"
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
