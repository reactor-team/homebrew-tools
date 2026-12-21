# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.4/reactor-cli_v1.20261221.4_darwin-arm64.tar.gz"
      sha256 "60cf7195ed423a43f0e8b33287095057813d45dba7a424b42507075d703eb462"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.4/reactor-cli_v1.20261221.4_darwin-amd64.tar.gz"
      sha256 "421bfce297dd2b38bdad079df4f05ab57a23ef081a5ce00028aaa6634fdb3ee2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.4/reactor-cli_v1.20261221.4_linux-arm64.tar.gz"
      sha256 "432c8929d64a2b189f74a5bb2cd0e21183537c8c74661b903512fe2fce02c204"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.4/reactor-cli_v1.20261221.4_linux-amd64.tar.gz"
      sha256 "848f318687c596105233914301cfb52ba8de7773efd185adfe42bb9c608cc2d4"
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
