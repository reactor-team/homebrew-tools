# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.23"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.23/reactor-cli_v1.20261203.23_darwin-arm64.tar.gz"
      sha256 "dd5b3ac2ab883c08d729be21beb99278f44d9fd3ec3ac60e13d105d587ba86fb"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.23/reactor-cli_v1.20261203.23_darwin-amd64.tar.gz"
      sha256 "72fdc57030c68ba21772cd4bcaf929ab682ca618f2ac61eb95c734b6bc9c3bc3"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.23/reactor-cli_v1.20261203.23_linux-arm64.tar.gz"
      sha256 "64806fcdcbcdf97ae36b7d21b929f2c3a3aed28f6e0d16a536f974bebaf47569"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.23/reactor-cli_v1.20261203.23_linux-amd64.tar.gz"
      sha256 "5925d59fd27d7cb361df7083c8536dc7c8a4c3913785cd386e2fb3bbe3d91c9d"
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
