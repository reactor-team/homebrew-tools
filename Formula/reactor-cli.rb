# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261229.8"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261229.8/reactor-cli_v1.20261229.8_darwin-arm64.tar.gz"
      sha256 "2bb5fc000a9ac09b5b510186e1ae451d1eeebb39bcd57b85f700101447ec4bba"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261229.8/reactor-cli_v1.20261229.8_darwin-amd64.tar.gz"
      sha256 "fc3e5be7e775d1b83b57507bdce307c2bd82698ff1f0d84409a1abf03486cfba"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261229.8/reactor-cli_v1.20261229.8_linux-arm64.tar.gz"
      sha256 "82aa9f9dc9c6afebd9ecebc5136d3ccf183760f937bb641c0f77362122aa548a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261229.8/reactor-cli_v1.20261229.8_linux-amd64.tar.gz"
      sha256 "c7e6a33b41cb10bca449d430b705d64acc8c56902b85d5603f4d64f86590b1f9"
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
