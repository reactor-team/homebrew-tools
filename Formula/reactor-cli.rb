# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.10"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.10/reactor-cli_v1.20261215.10_darwin-arm64.tar.gz"
      sha256 "97ac3e2c4efea706ad38954957740de99f2aa3f58b9bfdaf42db6ebe505f5f86"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.10/reactor-cli_v1.20261215.10_darwin-amd64.tar.gz"
      sha256 "7efb40d2623efd5c0d901ea3d268b75abb41bf33929fd4205aa7fd997be10f7a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.10/reactor-cli_v1.20261215.10_linux-arm64.tar.gz"
      sha256 "ac4799fbda9013e9973fe62fecd1a10602eef315119586daeb1445734f969708"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.10/reactor-cli_v1.20261215.10_linux-amd64.tar.gz"
      sha256 "4531f41c4b718d7cd54a017c7d750a2c491cd2cfe7999aa8e024c0be50581e57"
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
