# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261201.18"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.18/reactor-cli_v1.20261201.18_darwin-arm64.tar.gz"
      sha256 "ef579884c7feb779b8da41aac71e57c9fe8dad725fe4d3b99103e6ef2fe5b2ac"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.18/reactor-cli_v1.20261201.18_darwin-amd64.tar.gz"
      sha256 "b11bb7a9a2628c6c951fe9cf5b46b24e44c70709a500950478566b05d5827ecb"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.18/reactor-cli_v1.20261201.18_linux-arm64.tar.gz"
      sha256 "566607a1c7e50226c2b072ff758fe156fbbe22f34604264f894628501c01d0fd"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261201.18/reactor-cli_v1.20261201.18_linux-amd64.tar.gz"
      sha256 "5ebfa144ce6ee77b22575a3baada40097874232742c3f2ae1d2eed58b3bae188"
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
