# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261230.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.9/reactor-cli_v1.20261230.9_darwin-arm64.tar.gz"
      sha256 "536355d06f7ca43955c535c725a9a01f2ab2270659b6bf033dd541c87849ce47"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.9/reactor-cli_v1.20261230.9_darwin-amd64.tar.gz"
      sha256 "d5ac3304b720bcb9b19bcbe2718dd3aa0cd7fa226df1011805165bf1297bf5b4"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.9/reactor-cli_v1.20261230.9_linux-arm64.tar.gz"
      sha256 "0b512a981642cfe734033c428fe12071b0441783a582a46f28140ad48ecb779d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.9/reactor-cli_v1.20261230.9_linux-amd64.tar.gz"
      sha256 "d4d9f8da405e0a2941c3980b3b747ec3d7b66156edec33e4e67b0a2c7fad21f7"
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
