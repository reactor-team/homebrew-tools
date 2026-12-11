# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.18"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.18/reactor-cli_v1.20261211.18_darwin-arm64.tar.gz"
      sha256 "10724dae4c0c69ad22aba131b89065364d15cba491d1bf0d1b566e5535ddb5d8"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.18/reactor-cli_v1.20261211.18_darwin-amd64.tar.gz"
      sha256 "566bb6c48667dd4198752013532a00370917ccf4a742683a1f2349085a04e273"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.18/reactor-cli_v1.20261211.18_linux-arm64.tar.gz"
      sha256 "084261b555313ac36e7f16382ebdd5d93bba119acd8bc69d0dff89b24fe8e93d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.18/reactor-cli_v1.20261211.18_linux-amd64.tar.gz"
      sha256 "be6179620f71b8d9fcea1c1c2eed567502cc8af4da9e0a029b13dbcfcd5eafa0"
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
