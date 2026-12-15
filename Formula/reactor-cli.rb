# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261215.44"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.44/reactor-cli_v1.20261215.44_darwin-arm64.tar.gz"
      sha256 "902ca7f8969f6d16e6ec39b399c2f4a75fe0354502f93989efb46239edf7a211"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.44/reactor-cli_v1.20261215.44_darwin-amd64.tar.gz"
      sha256 "fc47be6d9b0a6f46f472b336d63d51d94463e8caedfa5768fe9e1aa2760f9d1a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.44/reactor-cli_v1.20261215.44_linux-arm64.tar.gz"
      sha256 "809b897998a16080215a6a53c5436fa8f5adee67be98e660c26c390387de47a7"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261215.44/reactor-cli_v1.20261215.44_linux-amd64.tar.gz"
      sha256 "52ea510bb034572a6173f559aeb04ca93d12c45a8da7e5c475bc63aeba0bffb2"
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
