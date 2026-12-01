# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.4/reactor-cli_v1.20261201.4_darwin-arm64.tar.gz"
      sha256 "8d5339c57a76284861ef447b33b40628ebf22fbced940ce72e9feba47974225c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.4/reactor-cli_v1.20261201.4_darwin-amd64.tar.gz"
      sha256 "aa690ca0466814ceea647bf70c8ab44bf21c573157faba5894268e648eb882b1"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.4/reactor-cli_v1.20261201.4_linux-arm64.tar.gz"
      sha256 "bb285db3a909a186ceb05dd7084eeede1f45ae2c7e23b58fbad59bce998a94a0"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.4/reactor-cli_v1.20261201.4_linux-amd64.tar.gz"
      sha256 "0db86e5e945940ee8e48eb812bf200e17080c027d84e9acd59c14ff21f4d9428"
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
