# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261223.27"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.27/reactor-cli_v1.20261223.27_darwin-arm64.tar.gz"
      sha256 "5c14375447939cec0f5d087e1bc96e416705f9073099ec46fcc47514bc7d0c33"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.27/reactor-cli_v1.20261223.27_darwin-amd64.tar.gz"
      sha256 "ee0bec2f19f9688c209b3efeae8fcb5ec4f5b09082e8d5471eda86e40165efbf"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.27/reactor-cli_v1.20261223.27_linux-arm64.tar.gz"
      sha256 "e3934bc22ad3427b34141d7e28dab99ff13b46aede1d326aeeaff8d8cc702f6b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261223.27/reactor-cli_v1.20261223.27_linux-amd64.tar.gz"
      sha256 "36a285329f43b7f90fd034480435623e95f7adb2dc26b87a90e024750008f6e0"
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
