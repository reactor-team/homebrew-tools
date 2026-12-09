# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261209.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.9/reactor-cli_v1.20261209.9_darwin-arm64.tar.gz"
      sha256 "49920580b6e65ef9f9f917244e9cdb74e9154b412a4b5c91b6d58bca267700ca"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.9/reactor-cli_v1.20261209.9_darwin-amd64.tar.gz"
      sha256 "36b744ff0de3b0c8b8fce515d914b6a09917a90e009a28c5c12fc42d5f1c3d44"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.9/reactor-cli_v1.20261209.9_linux-arm64.tar.gz"
      sha256 "8c8a68edfce162cdfcdab96c0ba65d6a21e54136d9a8cdc3ee693578d3c7ebf5"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.9/reactor-cli_v1.20261209.9_linux-amd64.tar.gz"
      sha256 "41c0166e0eddcfb29481caf8fe4cc7be08beb7fdde67910dc1487d8c66ad44c1"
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
