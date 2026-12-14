# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261214.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.2/reactor-cli_v1.20261214.2_darwin-arm64.tar.gz"
      sha256 "afa8cab282fb36b0e99faeb78d0584193f717002902fe55dc887f3f5f23346bf"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.2/reactor-cli_v1.20261214.2_darwin-amd64.tar.gz"
      sha256 "eb22157d28921cef763dfebe3a4a1493138d7ab1a148305506fde4ad483e1923"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.2/reactor-cli_v1.20261214.2_linux-arm64.tar.gz"
      sha256 "eab4d9694ff7500150b294dd122cb1f189082535cdd8b4964390756964705e07"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261214.2/reactor-cli_v1.20261214.2_linux-amd64.tar.gz"
      sha256 "0117e7725e775f879981cc07eb5e494f1c747814e0b92b95a1744f07303f5f46"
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
