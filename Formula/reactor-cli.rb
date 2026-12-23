# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.10"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.10/reactor-cli_v1.20261223.10_darwin-arm64.tar.gz"
      sha256 "ff0f887d3c09153b093f3441911748f14cecdaa7728471a4508132f9d4eed252"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.10/reactor-cli_v1.20261223.10_darwin-amd64.tar.gz"
      sha256 "6475e60918005e226fcbfb8f190b3e5897fb365ed6b18a34d0866e48fb813fea"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.10/reactor-cli_v1.20261223.10_linux-arm64.tar.gz"
      sha256 "163d720d21080281eff45374beaf80fe5507cb90cf3536017c47b437ff029d7e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.10/reactor-cli_v1.20261223.10_linux-amd64.tar.gz"
      sha256 "a048c71ec4f33c974cf0988530310e0c572537348e6514a5b3903fd44be12161"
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
