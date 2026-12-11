# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.24"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.24/reactor-cli_v1.20261211.24_darwin-arm64.tar.gz"
      sha256 "801e6b038b7d13970d6b4a4e62767930bbdaedc681bfa6a027c850aa61f2e267"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.24/reactor-cli_v1.20261211.24_darwin-amd64.tar.gz"
      sha256 "0da3ad2f5a1a0a8fdaef9e7d02ceeaa54d04b0efce37073d5cef3225f66d8d13"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.24/reactor-cli_v1.20261211.24_linux-arm64.tar.gz"
      sha256 "867d0fd0fddcb3bdf5c6a3cc871aee7666509fbeab95357ab61516db3aea987e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.24/reactor-cli_v1.20261211.24_linux-amd64.tar.gz"
      sha256 "c8dce935aa11a86a7a90e17758ed421b0516dbda4bffa976e1718d27d730bc5e"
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
