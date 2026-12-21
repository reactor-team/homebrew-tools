# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261221.3"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.3/reactor-cli_v1.20261221.3_darwin-arm64.tar.gz"
      sha256 "d7f673ea3113d1ac7e9e398b1f25e5902c863dcf665ae40fb40972ed8ca764ca"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.3/reactor-cli_v1.20261221.3_darwin-amd64.tar.gz"
      sha256 "544b87c7766d5dbe710589d69243e1fc129800b0d52a9872c2fd7101337dcbf5"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.3/reactor-cli_v1.20261221.3_linux-arm64.tar.gz"
      sha256 "866eee9f4ea43cdd490de932b8309b4f68fae93cfbad4802a26a3d24e1913a5c"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261221.3/reactor-cli_v1.20261221.3_linux-amd64.tar.gz"
      sha256 "2b92ce809da4fb7ac611229143cc3467730b7c681d99658da6d87527b7b37651"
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
