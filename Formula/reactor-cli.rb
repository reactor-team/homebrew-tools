# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.35"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.35/reactor-cli_v1.20261208.35_darwin-arm64.tar.gz"
      sha256 "b2867a5f2efc84d0584bdc63b53c25ed40349a727a1aa8a538bac1c6c282867d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.35/reactor-cli_v1.20261208.35_darwin-amd64.tar.gz"
      sha256 "da0fca0189ff9744a57bfa70dc6c29978dbb731372442ddce02dc05d39926046"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.35/reactor-cli_v1.20261208.35_linux-arm64.tar.gz"
      sha256 "53d5b688eb34c44459088d40ee08f338a46f994e72b97718a85f7b552d8f0f5d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.35/reactor-cli_v1.20261208.35_linux-amd64.tar.gz"
      sha256 "9a87e50e9cb54577dc778b51394a8f5c66beb8b747005c8dc41b5412fc723345"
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
