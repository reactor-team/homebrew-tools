# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261217.4"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261217.4/reactor-cli_v1.20261217.4_darwin-arm64.tar.gz"
      sha256 "8dabc2eb38de2e7fc745910a3ea472a54a2a1f6bf3dbcbf39b963d5abf83a3e1"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261217.4/reactor-cli_v1.20261217.4_darwin-amd64.tar.gz"
      sha256 "aa9b8e40225b206f3c79116031268b110901e1ad70f38d26da8259c43ed006fd"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261217.4/reactor-cli_v1.20261217.4_linux-arm64.tar.gz"
      sha256 "d6da8363a5f1b36cd73c7e166d04ce4465401e80ca7391e3943844adf4846711"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261217.4/reactor-cli_v1.20261217.4_linux-amd64.tar.gz"
      sha256 "19a13798ef15c95e1887bea523a1d3f40eff9612ce415b183d508bd4516184a5"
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
