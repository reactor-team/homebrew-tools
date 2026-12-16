# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261216.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.9/reactor-cli_v1.20261216.9_darwin-arm64.tar.gz"
      sha256 "4a37290c36623fbe443fc5a758c8e9e13d489b4cc4a002c5da4161974ec5e574"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.9/reactor-cli_v1.20261216.9_darwin-amd64.tar.gz"
      sha256 "9e9cdc37467740ebcbacffa5aab8fe5f34c8e75386e28512a2da147b38920906"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.9/reactor-cli_v1.20261216.9_linux-arm64.tar.gz"
      sha256 "100a9bc83ecdb2376f215c4c1616b553b437bfa4ed6c46dad1b955bf710a9689"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261216.9/reactor-cli_v1.20261216.9_linux-amd64.tar.gz"
      sha256 "eef9b5397e1b5e67eb56ec44d4870edcdb8d40e1b02aee291fbeb60849a5e049"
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
