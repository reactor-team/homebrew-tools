# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261203.12"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.12/reactor-cli_v1.20261203.12_darwin-arm64.tar.gz"
      sha256 "32644ea5b6b368f981bee0a0de97be826990328569f5cf1a4594c3f96175f5a6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.12/reactor-cli_v1.20261203.12_darwin-amd64.tar.gz"
      sha256 "7495f5e1d3769063c13a8f8650ba546bb10e91073df20b1d0468c94146e88db5"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.12/reactor-cli_v1.20261203.12_linux-arm64.tar.gz"
      sha256 "af793f7b808fc35cecd779300d0ad5ce5b5eef83122404fd7dfba1eaba553209"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261203.12/reactor-cli_v1.20261203.12_linux-amd64.tar.gz"
      sha256 "90cb8840e4515a0dcfb7593a31bfb15e2b011a5626de35730159f898590e5aa1"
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
