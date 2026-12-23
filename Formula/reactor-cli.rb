# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.28"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.28/reactor-cli_v1.20261223.28_darwin-arm64.tar.gz"
      sha256 "1410a3cc780fe17b814c39314ab66650e684e3839f9e5923bd39deda1ec42d10"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.28/reactor-cli_v1.20261223.28_darwin-amd64.tar.gz"
      sha256 "f913d86566c702ba885d95c08351e19c623a8d73b3d3a8c98204d88afce83670"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.28/reactor-cli_v1.20261223.28_linux-arm64.tar.gz"
      sha256 "e4e531ede42139e7f3234ca2bdeb8b4b2f977d3b8dd65e13ae4fb9b44931a4f3"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.28/reactor-cli_v1.20261223.28_linux-amd64.tar.gz"
      sha256 "3579ff3b500920b10f81e1fd44742fdc7ce08b556431c9b9a3c897e19d273e07"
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
