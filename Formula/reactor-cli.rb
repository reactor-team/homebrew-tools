# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.24"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.24/reactor-cli_v1.20261215.24_darwin-arm64.tar.gz"
      sha256 "d9208ad7c8415001c3189cd56a4d1331fce92fdeddad052aff707f0c2f36ef9d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.24/reactor-cli_v1.20261215.24_darwin-amd64.tar.gz"
      sha256 "f23fbb2dfe34e8955a69077dd2ce6bc4f11b609475a036e219311021443de64e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.24/reactor-cli_v1.20261215.24_linux-arm64.tar.gz"
      sha256 "164087d1bdcd7be1fa86fce1f23cceda6769008c683128ad6acd3140bc938eb3"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.24/reactor-cli_v1.20261215.24_linux-amd64.tar.gz"
      sha256 "ff753d392f017100457b894d34ce9583f67934ff06f284a8a436dc0dfac5c11e"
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
