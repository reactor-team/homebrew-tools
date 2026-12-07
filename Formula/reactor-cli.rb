# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261207.6"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261207.6/reactor-cli_v1.20261207.6_darwin-arm64.tar.gz"
      sha256 "f86aad0e85a4a716f4dc51a5cea118840d8b008d65622b203103355ec7f7df05"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261207.6/reactor-cli_v1.20261207.6_darwin-amd64.tar.gz"
      sha256 "4abf80306db057dd2e40f2f4f45483f7fddb9ccb8fc88ade55e2f6500a1eba0a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261207.6/reactor-cli_v1.20261207.6_linux-arm64.tar.gz"
      sha256 "54231ecfadbaf9db90fa5a5828b85a2d663f0852575b973e2e4a3f552c9f7174"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261207.6/reactor-cli_v1.20261207.6_linux-amd64.tar.gz"
      sha256 "be5df9e76b4c2043a85d6377214355a4cd6357b45e8ca3428d9f4e6ba0dcd09c"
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
