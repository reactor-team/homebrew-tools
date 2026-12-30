# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261230.21"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.21/reactor-cli_v1.20261230.21_darwin-arm64.tar.gz"
      sha256 "3e50bdf3dedf2e82e3bf358f4c02614e3f98541542b0f0dd43e95fc228d20eed"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.21/reactor-cli_v1.20261230.21_darwin-amd64.tar.gz"
      sha256 "18d421bc06f2ae002066ce6eaa20d11d18ddbaba63f5bff34bdc8915b3cde123"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.21/reactor-cli_v1.20261230.21_linux-arm64.tar.gz"
      sha256 "4c8eb2bdad77830bf8b4f34f4e78179cab261c434d9b7219b6aa8de25fc6997d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261230.21/reactor-cli_v1.20261230.21_linux-amd64.tar.gz"
      sha256 "847a4845053e8f71ae1f497bde2ca76909a3282ec69708f503d45523753fbf4c"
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
