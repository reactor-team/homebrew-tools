# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261208.32"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.32/reactor-cli_v1.20261208.32_darwin-arm64.tar.gz"
      sha256 "a0540543f7425822810441c2bc0df76ccc4b432465c5a52c4c7a2107c89d4ce6"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.32/reactor-cli_v1.20261208.32_darwin-amd64.tar.gz"
      sha256 "8de012c3caca33e020d2608d4a6214de80564ad13fcfffde6a49c1e613402250"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.32/reactor-cli_v1.20261208.32_linux-arm64.tar.gz"
      sha256 "5c478343e5c1839792dd92a9e8e381496c8c316043c0795d32906c96d974ca0d"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261208.32/reactor-cli_v1.20261208.32_linux-amd64.tar.gz"
      sha256 "735429fae4f76ef63987bd844570ef91c0b5b9509cf317d480030982d2f149c8"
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
