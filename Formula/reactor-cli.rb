# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.9"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.9/reactor-cli_v1.20261130.9_darwin-arm64.tar.gz"
      sha256 "b99572bddadfe98946b19de973e62a55e81aeee92f25e7bbcd53aeb4f5395b93"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.9/reactor-cli_v1.20261130.9_darwin-amd64.tar.gz"
      sha256 "1ef825e98d4ef933751d16d68a1afe61044ff9d7cad402a82642dba7fca6d4ee"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.9/reactor-cli_v1.20261130.9_linux-arm64.tar.gz"
      sha256 "5e9dff1c2db8f21d1a0b74d80b31b0e1c4b54a6352bcd3a222787551e4caf700"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.9/reactor-cli_v1.20261130.9_linux-amd64.tar.gz"
      sha256 "4637d879786513677a62e5ea4b9993bd1f3cc37b2df147d0a05d25dff28892ce"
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
