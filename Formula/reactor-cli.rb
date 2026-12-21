# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.22"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.22/reactor-cli_v1.20261221.22_darwin-arm64.tar.gz"
      sha256 "8e3bb7a56d10561a08f9a64b6bf68a1639ae3547d9a237ef21b5a35c7996f8ca"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.22/reactor-cli_v1.20261221.22_darwin-amd64.tar.gz"
      sha256 "026e25e58961d6c87cdea9753ac19e421d4b0c737b22c1279aef88f5a2a8048f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.22/reactor-cli_v1.20261221.22_linux-arm64.tar.gz"
      sha256 "3d83efa9eaea7500277b475c9fdd412e080d44d150902c28c06f4508415a179c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.22/reactor-cli_v1.20261221.22_linux-amd64.tar.gz"
      sha256 "afcc1b6d9cc24b45ae95b0ff73741d8ee29a60973a769702c5190f99c267c003"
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
