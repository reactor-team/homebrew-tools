# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.21"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.21/reactor-cli_v1.20261130.21_darwin-arm64.tar.gz"
      sha256 "5fc5ad432784abe548bde34692f0babdd832f0cbb6d4b7676544fcfc526aeb0f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.21/reactor-cli_v1.20261130.21_darwin-amd64.tar.gz"
      sha256 "7f643e66c66f5d2736ca80cd0d2a4ab8f4fb041e2255a4083148b948987c52e2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.21/reactor-cli_v1.20261130.21_linux-arm64.tar.gz"
      sha256 "c98b49b3c6dfa78b68b8bddf42db883f6db44f205391139da4b0659add52946e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.21/reactor-cli_v1.20261130.21_linux-amd64.tar.gz"
      sha256 "aa319d1c2eb7ea37aa0772ddf7ff920869f03f6cdec62bfeab316a078c0527cb"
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
