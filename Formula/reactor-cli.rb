# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.3/reactor-cli_v1.20261204.3_darwin-arm64.tar.gz"
      sha256 "34a0a9ca54ccc892941479da17c7a34627238a927d80f8ad75f66b332cc6e42e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.3/reactor-cli_v1.20261204.3_darwin-amd64.tar.gz"
      sha256 "52635b779a0f3938e6f1807c6856ca0beaeae8c46ed7fe4f650bb304ccadc38f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.3/reactor-cli_v1.20261204.3_linux-arm64.tar.gz"
      sha256 "0e3be230468ef2e0def5caeeb23bdea2d33f8977c9bda69d5d6dbb5187dd1749"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.3/reactor-cli_v1.20261204.3_linux-amd64.tar.gz"
      sha256 "6f391638505db9403d59cfe3f5b9ee1d5300b41ceefc153912425469c13a5cac"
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
