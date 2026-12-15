# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.45"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.45/reactor-cli_v1.20261215.45_darwin-arm64.tar.gz"
      sha256 "a0f79812fce2c4508ad66e22642d64e866ece42eb0e5a43bf057cf85f582ec41"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.45/reactor-cli_v1.20261215.45_darwin-amd64.tar.gz"
      sha256 "4056bb257854507db006682951c0bcbafb285b1cade6e1ff3723e2707f1c30dd"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.45/reactor-cli_v1.20261215.45_linux-arm64.tar.gz"
      sha256 "ee429904e5dcb6ad7c44d5587a0728ead504ae61183373236f382666b86e85fb"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.45/reactor-cli_v1.20261215.45_linux-amd64.tar.gz"
      sha256 "398f795e6659c4b7edb272ede58bbec3a0e27615228a5434aadb6ab167468aca"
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
