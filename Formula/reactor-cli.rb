# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.42"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.42/reactor-cli_v1.20261215.42_darwin-arm64.tar.gz"
      sha256 "b1d470292569c04667d43810a3f709899715cf8305bdb07d18d7f8f4d46cdc6a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.42/reactor-cli_v1.20261215.42_darwin-amd64.tar.gz"
      sha256 "8c9ead919b7fc9a84b30ec4e3675b6879390177832cc37499d3207810e3fc65c"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.42/reactor-cli_v1.20261215.42_linux-arm64.tar.gz"
      sha256 "043e9cce56f44a9ca9c6f17b21133feda979c88420f092dabb5bff029fb164dc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.42/reactor-cli_v1.20261215.42_linux-amd64.tar.gz"
      sha256 "ae8c2c4968aec6fa3efef24e8b42817b9b57096925f438bc41bef79d6132a8ca"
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
