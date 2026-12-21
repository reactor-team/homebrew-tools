# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.12"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.12/reactor-cli_v1.20261221.12_darwin-arm64.tar.gz"
      sha256 "3ccb0cce9ffbef5446bb3e348a253179883b177b979c3fff03055b907b07be36"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.12/reactor-cli_v1.20261221.12_darwin-amd64.tar.gz"
      sha256 "554931fe449e79eaf5fa85b4bdfc8e790ce301c1dd80868bc053ec5cc8bd7cc2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.12/reactor-cli_v1.20261221.12_linux-arm64.tar.gz"
      sha256 "b7f06315e0c97b73a0a793c97da30745bee61d90a8ea9577409f3cf4f555590c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.12/reactor-cli_v1.20261221.12_linux-amd64.tar.gz"
      sha256 "47e19797378de12d0fea027fd4403d6bb7119ab28ff144d0c44f537377fb3611"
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
