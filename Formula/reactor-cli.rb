# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.14"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.14/reactor-cli_v1.20261211.14_darwin-arm64.tar.gz"
      sha256 "3c51be492fa451301ae2841153ee1c9eaa43a8697eba72d506ee6ce78188b710"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.14/reactor-cli_v1.20261211.14_darwin-amd64.tar.gz"
      sha256 "5bebd501a4fa46df1fbcc36f157510a517f6596d91084b2c34f87c7dea78d9fa"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.14/reactor-cli_v1.20261211.14_linux-arm64.tar.gz"
      sha256 "fce8219b90b9550adb43f3253c86a07fc5de3f208916e0733c7f55e2ae9f0da3"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.14/reactor-cli_v1.20261211.14_linux-amd64.tar.gz"
      sha256 "493fa7e52b21be840c9021d0c026284e623dc046f82afe910f732f2e874bd41e"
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
