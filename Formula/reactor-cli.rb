# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.37"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.37/reactor-cli_v1.20261208.37_darwin-arm64.tar.gz"
      sha256 "c86a35435c5ca05827a54f81220f5149a0efff72d8b6cb160c80a7aaedb5f58d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.37/reactor-cli_v1.20261208.37_darwin-amd64.tar.gz"
      sha256 "5177a3f44311b367947e8735fb1692dcd4e52bd8e082829dddf8f10a2ddcfdb4"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.37/reactor-cli_v1.20261208.37_linux-arm64.tar.gz"
      sha256 "1b9616783ffd003df8c2df641d0a27aa2f096006d1dac7c198d9a2030dbaae34"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.37/reactor-cli_v1.20261208.37_linux-amd64.tar.gz"
      sha256 "2bfa27fdfe5703c9696a0b69340af396f1f12be5eca8953d73c49bb7d5e0cf5f"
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
