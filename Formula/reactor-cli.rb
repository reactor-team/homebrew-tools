# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.31"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.31/reactor-cli_v1.20261208.31_darwin-arm64.tar.gz"
      sha256 "cc9611e5664ec790bd8631a52c2f1c53c3c4de3cacf0d1909cee878588896811"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.31/reactor-cli_v1.20261208.31_darwin-amd64.tar.gz"
      sha256 "0e729082daf82c88df6f2d65bc1fcfdc658f656ded0c06b5bc383be52cdb179c"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.31/reactor-cli_v1.20261208.31_linux-arm64.tar.gz"
      sha256 "b0e5075107962839ea466ba1171579d98b57bd72c95e6322654094ab3697766b"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.31/reactor-cli_v1.20261208.31_linux-amd64.tar.gz"
      sha256 "90d93bc6df9b0acb1a692f88b4c212249bdb516dc63a70db8802bfd227116e2a"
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
