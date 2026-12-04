# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.15"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.15/reactor-cli_v1.20261204.15_darwin-arm64.tar.gz"
      sha256 "27368a1f39c8c162b0f4c72767a2562205fa611bbde6040cef6b132c74fd87eb"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.15/reactor-cli_v1.20261204.15_darwin-amd64.tar.gz"
      sha256 "8e7da06939e46c604b02452863d6586e89d26bc11d62a227140ddc04b5cc2077"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.15/reactor-cli_v1.20261204.15_linux-arm64.tar.gz"
      sha256 "1a9963c82fece73afa01654dda6283b4e734fdfd995fa8ba3b2ddee4228e074c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.15/reactor-cli_v1.20261204.15_linux-amd64.tar.gz"
      sha256 "1ed1960f61846c5f8e20e79ad7a9728eb555f437cc0df0107ea8986fec7c3c5b"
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
