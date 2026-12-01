# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.2"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.2/reactor-cli_v1.20261201.2_darwin-arm64.tar.gz"
      sha256 "3971c6f0a2e4027df52ccb264342f67a1ce0547ab0b042a58540b66d5b02bdc2"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.2/reactor-cli_v1.20261201.2_darwin-amd64.tar.gz"
      sha256 "b58f582e35efcaf58600ee3490ce0afe9181ca5d0922e533701e966f8ffa6835"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.2/reactor-cli_v1.20261201.2_linux-arm64.tar.gz"
      sha256 "ac88c15165fa2d40e0e04ad25bf29615128c9dcfbf8ea98077aebe285555de36"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.2/reactor-cli_v1.20261201.2_linux-amd64.tar.gz"
      sha256 "99f1539fd766cae5a001aab8b519d51c810a065d2ac529afb3ade4598748d13d"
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
