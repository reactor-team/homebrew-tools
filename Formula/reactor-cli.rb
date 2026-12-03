# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.19"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.19/reactor-cli_v1.20261203.19_darwin-arm64.tar.gz"
      sha256 "f140dd60644279e81d6ff56289445af118f1bb1b29dd545d185c7f32c05c276e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.19/reactor-cli_v1.20261203.19_darwin-amd64.tar.gz"
      sha256 "2941ae1f62fc756e522d65a1ce62ffd86b0079a8c0eaded30cdcdd7a3778b4c6"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.19/reactor-cli_v1.20261203.19_linux-arm64.tar.gz"
      sha256 "4788fc3927a61fd6eaaf5e1ab732579d509076c8193326cecf3d2292d0cd1ae9"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.19/reactor-cli_v1.20261203.19_linux-amd64.tar.gz"
      sha256 "4d1a9998798eea6b4f3d8848c179e413678746a5b4ea557e8e11844567534df5"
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
