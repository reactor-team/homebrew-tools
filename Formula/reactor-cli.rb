# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.4/reactor-cli_v1.20261215.4_darwin-arm64.tar.gz"
      sha256 "15e15bb9739054095f3eccebed2d8c679168c6fcb2a195f4c7cd55732d766641"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.4/reactor-cli_v1.20261215.4_darwin-amd64.tar.gz"
      sha256 "9f1f1f621b892ee6bc17a4d9117d99da72d7502e01a57d74540fd61143207ccb"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.4/reactor-cli_v1.20261215.4_linux-arm64.tar.gz"
      sha256 "18673a73b45fd0ec5c04d525d273cea4a39fa057a56db372d68b61e77b55d4ae"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.4/reactor-cli_v1.20261215.4_linux-amd64.tar.gz"
      sha256 "98e412a40ace2071c6e120083421f3f483eb6f9145b337244f2a91c6f56f0fa3"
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
