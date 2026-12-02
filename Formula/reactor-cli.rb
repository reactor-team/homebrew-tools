# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261202.27"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.27/reactor-cli_v1.20261202.27_darwin-arm64.tar.gz"
      sha256 "c73de363b54d3c03e69893c327a8e344c1e6ec516e013e78ee5e0db5d49a475b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.27/reactor-cli_v1.20261202.27_darwin-amd64.tar.gz"
      sha256 "0af74190efc77884583dbfffc9cca62ba6208588ff2e601ca7db87c6bd566ab7"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.27/reactor-cli_v1.20261202.27_linux-arm64.tar.gz"
      sha256 "3991039a2dd1abf99b35e54765c728804d13f45cbeba517d04cb8b71faa9281f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261202.27/reactor-cli_v1.20261202.27_linux-amd64.tar.gz"
      sha256 "4b1d71e702e79e460722d1482ff72cb9d075f08bbc740348a5c39319996e2acc"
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
