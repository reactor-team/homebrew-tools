# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.8"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.8/reactor-cli_v1.20261204.8_darwin-arm64.tar.gz"
      sha256 "8b32e5584eaa38a60778542e7be4a149ebcc85426c5d5ffea8b3238c73d864c1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.8/reactor-cli_v1.20261204.8_darwin-amd64.tar.gz"
      sha256 "4b0b0d860bcd5ac010f3c2d95a039de5d2ad930433e160514c71e84b01a85487"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.8/reactor-cli_v1.20261204.8_linux-arm64.tar.gz"
      sha256 "e846cdadcbc50ebf5036f7fcaa6782b9f8b71e6d56c85509e7dc65c1820315cd"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.8/reactor-cli_v1.20261204.8_linux-amd64.tar.gz"
      sha256 "24fb820de32143978447d8bbf4b715a4c91c3b96e5ef63e8863ba088c4317a44"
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
