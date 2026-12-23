# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.29"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.29/reactor-cli_v1.20261223.29_darwin-arm64.tar.gz"
      sha256 "770aee45940d1a86f2bd274226d344fe29d7d6726599dd4567f311d44f82985e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.29/reactor-cli_v1.20261223.29_darwin-amd64.tar.gz"
      sha256 "55960ede9717a34f90c9c9e7305d3307770cc5b21be7bb7593f3e2f1454f74fa"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.29/reactor-cli_v1.20261223.29_linux-arm64.tar.gz"
      sha256 "0ca2242f5f62a97eca9386441b1823d3f7863e62e900e1468d020d417be061b2"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.29/reactor-cli_v1.20261223.29_linux-amd64.tar.gz"
      sha256 "e563b7d823fa95522d10eb01fc837192361f58fbfbf46da2e28bac82c7eb9741"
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
