# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.11"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.11/reactor-cli_v1.20261223.11_darwin-arm64.tar.gz"
      sha256 "4203661ff76891767e24b1936b736804ca1d7c19f499236885c58a78bcce1dd4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.11/reactor-cli_v1.20261223.11_darwin-amd64.tar.gz"
      sha256 "35037365566756bfc0e5ccee7773d07c0d03260b44848bac85c5f54ec43e0261"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.11/reactor-cli_v1.20261223.11_linux-arm64.tar.gz"
      sha256 "3489319013880aaa0f36e5b2326aec366eeb234bbf1cf404b1ad75c15c752c51"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.11/reactor-cli_v1.20261223.11_linux-amd64.tar.gz"
      sha256 "1bd14311e137530fffad8a988220eab8ead58f6de5be8c6a320593d1aca11892"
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
