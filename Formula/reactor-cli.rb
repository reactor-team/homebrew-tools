# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261209.10"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.10/reactor-cli_v1.20261209.10_darwin-arm64.tar.gz"
      sha256 "ef2184a76ad8570a77756651699974cb5c3ed87c86d48d842f08e475a929bf03"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.10/reactor-cli_v1.20261209.10_darwin-amd64.tar.gz"
      sha256 "5c9f4a13f8e59f020634b4f33713103ce19f0bab5125dd094fde90a87dd9bd88"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.10/reactor-cli_v1.20261209.10_linux-arm64.tar.gz"
      sha256 "89231f3af4dd4eac8446b261393609bd2bc2ab9c8537b51597449b5d4cf64e12"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261209.10/reactor-cli_v1.20261209.10_linux-amd64.tar.gz"
      sha256 "9d9e0e981720fed0c57750d2f0bcd9e60267953791677f0166575bcba9412c63"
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
