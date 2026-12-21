# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.6"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.6/reactor-cli_v1.20261221.6_darwin-arm64.tar.gz"
      sha256 "cf841186ad1d297c2ff1765d7c892ac3e8da59cf228ae9880a217ea3aa355d6c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.6/reactor-cli_v1.20261221.6_darwin-amd64.tar.gz"
      sha256 "9248415b70571cb9cd1e4e199fba98e65834dad8e0515699cba279f50960b8f9"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.6/reactor-cli_v1.20261221.6_linux-arm64.tar.gz"
      sha256 "147a8de6cf5fb63c2f9e6ac320e5574afbeacae5de272d48a866b67f6cecee4e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.6/reactor-cli_v1.20261221.6_linux-amd64.tar.gz"
      sha256 "68571084169a064a437fbc91c7ae097d41c0517b770826d065881b62d794793f"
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
