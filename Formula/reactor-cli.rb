# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.18"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.18/reactor-cli_v1.20261221.18_darwin-arm64.tar.gz"
      sha256 "1449e7deec1d172db595a0c6e6cda075d5203e7cd29ecbd100806e886c4a410a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.18/reactor-cli_v1.20261221.18_darwin-amd64.tar.gz"
      sha256 "29b734d1cf1f45bf83bbd1d374933c2443871993e3772cd53ef9819f5518f5d3"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.18/reactor-cli_v1.20261221.18_linux-arm64.tar.gz"
      sha256 "113053a84daa7152b87f0c2d32a0432e34c1fe225bd931472a150d2e56a89f8c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.18/reactor-cli_v1.20261221.18_linux-amd64.tar.gz"
      sha256 "59cdd9402b922da31105abfe53d26f5f0da2298c0c438141e37a45b525077e32"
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
