# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.4/reactor-cli_v1.20261224.4_darwin-arm64.tar.gz"
      sha256 "86130e964b4a80e4d52b5c7c68918fe5ebffe698df7760180df19de7cc30da11"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.4/reactor-cli_v1.20261224.4_darwin-amd64.tar.gz"
      sha256 "7181f61a8e6077cc3c82f2f7b5cf1a7ca1c34374bea725a17754afb28cf6ab2a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.4/reactor-cli_v1.20261224.4_linux-arm64.tar.gz"
      sha256 "9d7cc546549acbc6b975c225c6f8ed84a069d817182aabd1dbe5f0958253f7e1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.4/reactor-cli_v1.20261224.4_linux-amd64.tar.gz"
      sha256 "671344f23a059f09a238a1a467436335d0279f0b38e44f9bff5393c5a92de87a"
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
