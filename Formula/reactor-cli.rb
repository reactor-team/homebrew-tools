# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.26"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.26/reactor-cli_v1.20261130.26_darwin-arm64.tar.gz"
      sha256 "7f22ff8d160b907e955317a81916edf4704e9ba663cafcc2f506ac9317d6625e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.26/reactor-cli_v1.20261130.26_darwin-amd64.tar.gz"
      sha256 "8341f0bb9b67ae0d706efa8786172c951ca630914b8a07b4e7677a07779c8694"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.26/reactor-cli_v1.20261130.26_linux-arm64.tar.gz"
      sha256 "64b8d2cc1fed588d7ea6c9f7d0d615828a3e9de48d8fb5da1bb5ec2fc709d836"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.26/reactor-cli_v1.20261130.26_linux-amd64.tar.gz"
      sha256 "123a9f9ef9eb8bac6580c0b06d52e5b68906cdda9f86f83c4deac6d899862c45"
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
