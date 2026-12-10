# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261210.6"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261210.6/reactor-cli_v1.20261210.6_darwin-arm64.tar.gz"
      sha256 "46361ce4a99ea961b3325bf5e8b9851b73d4b2ecf111bb6e2762220e13b02172"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261210.6/reactor-cli_v1.20261210.6_darwin-amd64.tar.gz"
      sha256 "78fde342bee219bbd16663c653b58e29442854f652fed0637c51993d876821ab"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261210.6/reactor-cli_v1.20261210.6_linux-arm64.tar.gz"
      sha256 "70422a54353e3af4af96803e3eebc71c4cb906744d478a7dfa8303a95d245ad5"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261210.6/reactor-cli_v1.20261210.6_linux-amd64.tar.gz"
      sha256 "203485eae917ce63eacab38c7906b40d81d06f55e46ec99119f49b4946a36fe0"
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
