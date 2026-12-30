# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261230.11"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.11/reactor-cli_v1.20261230.11_darwin-arm64.tar.gz"
      sha256 "169fc92721d5a4295d975ad9a6c56e8e35612a17e336475e0d08a3c28b3c1bb9"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.11/reactor-cli_v1.20261230.11_darwin-amd64.tar.gz"
      sha256 "a195b7c157928775ad5d1690979787ad76c2946406246b2da1d116380409dbbc"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.11/reactor-cli_v1.20261230.11_linux-arm64.tar.gz"
      sha256 "cbe6935f907ab97fb642acd0fd74708bf4d9e55e5801d8e6d5162010a0fbc20a"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.11/reactor-cli_v1.20261230.11_linux-amd64.tar.gz"
      sha256 "e52b17b0ba36dff1a0a7d72ba179bda7d9c57070f8a1204166a02b21ea4530bd"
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
