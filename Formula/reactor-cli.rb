# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.19"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.19/reactor-cli_v1.20261211.19_darwin-arm64.tar.gz"
      sha256 "810a15d2ec4d912814730fcd52c7b162b1ac54ae36fbafd76e276988de6cf0dc"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.19/reactor-cli_v1.20261211.19_darwin-amd64.tar.gz"
      sha256 "634816f922a9d7bffbbfd359f8cf2c7deacc27ce1355fe5cdca33d832848db43"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.19/reactor-cli_v1.20261211.19_linux-arm64.tar.gz"
      sha256 "f20a4b596a31559c3e2b6584607ab1ae3f1aa3ecfe9105a7560b551302afcabb"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.19/reactor-cli_v1.20261211.19_linux-amd64.tar.gz"
      sha256 "bc8d14cbab766ab1a59608fe85020a760c85f80f3ea6d62f33c9f28b83458343"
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
