# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261130.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.4/reactor-cli_v1.20261130.4_darwin-arm64.tar.gz"
      sha256 "93457fd40a5de479f6f1158c0b48a0c6479eaf547863047e5255d1ccab7a80e3"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.4/reactor-cli_v1.20261130.4_darwin-amd64.tar.gz"
      sha256 "8d783fb7dc5cea235c69f4386f29c2c9089fa28c235004d4a596744f2b52dc6b"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.4/reactor-cli_v1.20261130.4_linux-arm64.tar.gz"
      sha256 "632a209a395f37a8d32226869e811b56b1351754a73355a959a79aa65cdbf7b3"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261130.4/reactor-cli_v1.20261130.4_linux-amd64.tar.gz"
      sha256 "ef264e721dcb3915434ad763561dfe8fa096762f9b935207bfcf03b34306e9a5"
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
