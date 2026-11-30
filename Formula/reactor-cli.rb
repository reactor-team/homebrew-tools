# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.23"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.23/reactor-cli_v1.20261130.23_darwin-arm64.tar.gz"
      sha256 "aa8e0507c6562796b12f2b7d0ce39019bf7717d44664a2c6e97c64add1a60a73"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.23/reactor-cli_v1.20261130.23_darwin-amd64.tar.gz"
      sha256 "dca5212b18714013e648eacea67d9affa003862708b52267e06825113b0a94fa"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.23/reactor-cli_v1.20261130.23_linux-arm64.tar.gz"
      sha256 "34bbea98af6969797607cb433b0d13619fc90dbe0fadfa7c1c572881d58584f4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.23/reactor-cli_v1.20261130.23_linux-amd64.tar.gz"
      sha256 "b64a6846acdeca5d31af8e692311f12bc87f37afd4971d3c331d26ffb503f2c3"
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
