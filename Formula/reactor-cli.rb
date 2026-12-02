# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.13"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.13/reactor-cli_v1.20261202.13_darwin-arm64.tar.gz"
      sha256 "77d335d7fde45c6d07d2e6f15e37974d08ac415c90d2825851978fc9a287de88"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.13/reactor-cli_v1.20261202.13_darwin-amd64.tar.gz"
      sha256 "f077fa6fe7c3c59f22e0ea7bf14ab2b002f5d8713355a52713cfb2c19ad5f73d"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.13/reactor-cli_v1.20261202.13_linux-arm64.tar.gz"
      sha256 "a59d9d34fad14cb144f0a30833fe06eb106ad0354a2536c8b4f80b9182551bb6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.13/reactor-cli_v1.20261202.13_linux-amd64.tar.gz"
      sha256 "90ed0b5cc9594499dfabb674c38b21098a5b01a115757a28718e1d94b2d6ec08"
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
