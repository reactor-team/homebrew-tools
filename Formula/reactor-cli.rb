# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261230.1"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.1/reactor-cli_v1.20261230.1_darwin-arm64.tar.gz"
      sha256 "6a2cfd768ffa1fbc0d1953b39449322162bf3ddb5c8e4196ff9bf02c0cb85d72"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.1/reactor-cli_v1.20261230.1_darwin-amd64.tar.gz"
      sha256 "57f96c50ae8d8ef32d1f523d944a13ae51c2647d62da9bfee60c6d204667c5ea"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.1/reactor-cli_v1.20261230.1_linux-arm64.tar.gz"
      sha256 "42c51fabf4b2b0d5e0ed7c9a525d8793e2bc5f5e60465dcdb35c89d32734c3f5"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.1/reactor-cli_v1.20261230.1_linux-amd64.tar.gz"
      sha256 "d5fef6bd8715c8b6de46d579c0bedf7629c09554a05c22812393ca0c5668a665"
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
