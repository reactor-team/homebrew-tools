# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.19"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.19/reactor-cli_v1.20261201.19_darwin-arm64.tar.gz"
      sha256 "dc823334d1ff48f594638375c5723bb823e9605c604eed9c802df230de6f06d8"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.19/reactor-cli_v1.20261201.19_darwin-amd64.tar.gz"
      sha256 "9cc5d5a19e5682d2dd966eca0d929a92699070e36789f605a5096401c3aeb555"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.19/reactor-cli_v1.20261201.19_linux-arm64.tar.gz"
      sha256 "f3226354992956e82d09f814251d69a612aab2c8c0d20d9a2884367d2c073fff"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.19/reactor-cli_v1.20261201.19_linux-amd64.tar.gz"
      sha256 "13ed348b42fb9831870200e2db5971a47667c56b438a1141deedde267f50e000"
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
