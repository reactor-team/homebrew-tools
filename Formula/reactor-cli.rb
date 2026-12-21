# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.2/reactor-cli_v1.20261221.2_darwin-arm64.tar.gz"
      sha256 "7fcd4c3897738c2311fd6b37f0a1196ffbd9cfe39fb3d9ad1e66391a7b0435c7"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.2/reactor-cli_v1.20261221.2_darwin-amd64.tar.gz"
      sha256 "dd2b88ef3418e5e3dd4de56945c0b34052128544445ea5290b5619b1aa018027"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.2/reactor-cli_v1.20261221.2_linux-arm64.tar.gz"
      sha256 "4780b8aa857a8f159410bce02557423f489dc4869caff4af6a6285a0b57c09c3"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.2/reactor-cli_v1.20261221.2_linux-amd64.tar.gz"
      sha256 "cc10ffe41cdf847e96008a6a6109b0161050acece43241ab73a55625f8e931e8"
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
