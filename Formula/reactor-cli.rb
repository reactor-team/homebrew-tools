# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261211.32"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.32/reactor-cli_v1.20261211.32_darwin-arm64.tar.gz"
      sha256 "92711eb747e7c47b39e65039e224a5d08c7248121723cb199df077753474634e"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.32/reactor-cli_v1.20261211.32_darwin-amd64.tar.gz"
      sha256 "29e3df492a9bc82ef9bcfaf58dd8b45868ec44dbe14d150156da9b453eb28e6a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.32/reactor-cli_v1.20261211.32_linux-arm64.tar.gz"
      sha256 "adc7c61097cfd0057760ed4165fb179639ff18103a92e0e19109a72c60a4adef"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261211.32/reactor-cli_v1.20261211.32_linux-amd64.tar.gz"
      sha256 "c656f700e7da0d02bb50368955038f160943e07e703a8a8ea6a010d176aba138"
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
