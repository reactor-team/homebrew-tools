# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.30"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.30/reactor-cli_v1.20261208.30_darwin-arm64.tar.gz"
      sha256 "e37e39508db235b782d2cab512273fa6f3a3b2e274977cb83eb9b7bcf86f1e69"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.30/reactor-cli_v1.20261208.30_darwin-amd64.tar.gz"
      sha256 "95030ec3a8b47459be87f53555de274c33a7d34a9a732da7c63a4b7b44a83f42"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.30/reactor-cli_v1.20261208.30_linux-arm64.tar.gz"
      sha256 "27f1d570081f815745457bc2270ef3fb3f8e6679d1213e050d9ed199f9755f11"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.30/reactor-cli_v1.20261208.30_linux-amd64.tar.gz"
      sha256 "e7f3221283ff63488e30eec6009e645921cac62898054d62d27b2da936792f92"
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
