# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261224.11"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.11/reactor-cli_v1.20261224.11_darwin-arm64.tar.gz"
      sha256 "324ae306be953ff54ddbfb95690c1dafaaefc4d9f809f98555961c9d4af6e120"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.11/reactor-cli_v1.20261224.11_darwin-amd64.tar.gz"
      sha256 "63cffb5900395c152d1feb204fe837d251ba7477efdf50b23129a72d46dd4d9d"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.11/reactor-cli_v1.20261224.11_linux-arm64.tar.gz"
      sha256 "71d0532cf9746d1de1cbe5aa1746f06e20c7425f282cd1b9781d84e73f3c01ad"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261224.11/reactor-cli_v1.20261224.11_linux-amd64.tar.gz"
      sha256 "df864bda3af74b30e9e04a06eff719d73f91a4d102d3085371c761476bb6e12a"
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
