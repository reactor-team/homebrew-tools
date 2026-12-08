# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.38"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.38/reactor-cli_v1.20261208.38_darwin-arm64.tar.gz"
      sha256 "46bc184df93ca6e62e48b349a2861d25c3545283173f9243880f9642c0fa199e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.38/reactor-cli_v1.20261208.38_darwin-amd64.tar.gz"
      sha256 "82479044f3baeda617460d0fc37a4cd711e072237f4ba75c0990270999196d7b"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.38/reactor-cli_v1.20261208.38_linux-arm64.tar.gz"
      sha256 "d0e1491bb2830072b22eea673e52d7f26e56b8b90097000a04312cf1291c24d4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.38/reactor-cli_v1.20261208.38_linux-amd64.tar.gz"
      sha256 "64549a24417ddeeed3067e22282a0bc2806053256901f612f191c7bedac1a8d5"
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
