# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.1/reactor-cli_v1.20261221.1_darwin-arm64.tar.gz"
      sha256 "b59a05d8e772f8779ee1377c908262fe2792b2d7bf7ff337d0fd45980608dd75"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.1/reactor-cli_v1.20261221.1_darwin-amd64.tar.gz"
      sha256 "a574e21a4d0419e0d92168ccf7cbeec668ac5cb4f42660bdf2b35a38554a76f0"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.1/reactor-cli_v1.20261221.1_linux-arm64.tar.gz"
      sha256 "cbe642f06b4d504e51c4ddb72b4fe5347c710fb4fea9bf70eee6b1fa38b34ab0"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.1/reactor-cli_v1.20261221.1_linux-amd64.tar.gz"
      sha256 "6a33e1696a8baf1c6094358c4c603b4da9929d1e1c365584bae6eddc54f2cc0c"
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
