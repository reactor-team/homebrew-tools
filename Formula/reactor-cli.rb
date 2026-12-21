# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.8"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.8/reactor-cli_v1.20261221.8_darwin-arm64.tar.gz"
      sha256 "911318f7bdb40ca5b89369d3c46298b5370730085fd8dd08743f07456774a915"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.8/reactor-cli_v1.20261221.8_darwin-amd64.tar.gz"
      sha256 "121817107c0a519063572b9e65de7161562768863fc57cfd37923237f3fc23c1"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.8/reactor-cli_v1.20261221.8_linux-arm64.tar.gz"
      sha256 "4ff3f5527be69fe39229fab4bc0198f5930d08f489d98217635df5b9f60170d6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.8/reactor-cli_v1.20261221.8_linux-amd64.tar.gz"
      sha256 "110b18d4a20ed517f3dab93f7a459d17f0b5d14f467326ab5193a23bce2f1463"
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
