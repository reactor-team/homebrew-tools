# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.12"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.12/reactor-cli_v1.20261224.12_darwin-arm64.tar.gz"
      sha256 "ead67502ceb9f7a155e9bc97da77ee14d5e54e4ed170910cdb30999c49534c14"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.12/reactor-cli_v1.20261224.12_darwin-amd64.tar.gz"
      sha256 "847f35cbe4c45c10d08927d122f63d641672adb17b09f9e91dd034f00090b803"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.12/reactor-cli_v1.20261224.12_linux-arm64.tar.gz"
      sha256 "a5bc7a63369c63f82c6a8d93ee0692fb4c804cdca908c5a8b363e5d56b8e5d2d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.12/reactor-cli_v1.20261224.12_linux-amd64.tar.gz"
      sha256 "adc65dd3a3d6aa163d577bd9da8d7675db27df2dc18fa0a74ea37408cd61f177"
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
