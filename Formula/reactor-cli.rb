# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261204.21"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.21/reactor-cli_v1.20261204.21_darwin-arm64.tar.gz"
      sha256 "15d09b916e307479fd3ec8c80cb0363f7f328277eab4d96f0832cf459454c83f"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.21/reactor-cli_v1.20261204.21_darwin-amd64.tar.gz"
      sha256 "665213120b4164b4b7584d4f80aaf910bbbe654e805b73266209190d5ff6fda7"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.21/reactor-cli_v1.20261204.21_linux-arm64.tar.gz"
      sha256 "47b1c727ca582919602ba07adedbc466e8b24b1d000c7da6b85e1fce62483f60"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261204.21/reactor-cli_v1.20261204.21_linux-amd64.tar.gz"
      sha256 "7cf40d1f2caa53a257efbfc92f075710bfe86a41377069da9d1ba44ca405a5cf"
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
