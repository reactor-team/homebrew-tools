# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261209.6"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.6/reactor-cli_v1.20261209.6_darwin-arm64.tar.gz"
      sha256 "30006018e488687713f0d3b46f52c54fe309345e8d2963335cb7052d67e87b7a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.6/reactor-cli_v1.20261209.6_darwin-amd64.tar.gz"
      sha256 "a29330dd80c50da4a65f9018c8a31ab9fc36209763c4628e0132e1e45771988b"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.6/reactor-cli_v1.20261209.6_linux-arm64.tar.gz"
      sha256 "cbf3f5c61df2b9036223475235541f236d8a105e64810ed1412395f6fe7ba64a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.6/reactor-cli_v1.20261209.6_linux-amd64.tar.gz"
      sha256 "54564d9cc448ae0784416edcc2a63be10fb07686f5c75a7681c0fbe54ab3e2a4"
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
