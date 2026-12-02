# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.7"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.7/reactor-cli_v1.20261202.7_darwin-arm64.tar.gz"
      sha256 "31d00c86a335fb7dac6111d04553951c988a790a28fe90587e249abfa54c4664"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.7/reactor-cli_v1.20261202.7_darwin-amd64.tar.gz"
      sha256 "0fe3b202c3d0b6463ee372135c087ff02ae658c2276716625e9f8e90d58f373f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.7/reactor-cli_v1.20261202.7_linux-arm64.tar.gz"
      sha256 "a080370aa20021a129a0e0d6d0ef41c1d7f7db8c2073cf8532254457d1545bd5"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.7/reactor-cli_v1.20261202.7_linux-amd64.tar.gz"
      sha256 "f00f25bf050cd7ae5026eed03cca2c7fb3ed52fa7c26104e48c1dcf96018dbb4"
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
