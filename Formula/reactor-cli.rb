# Copyright (c) 2026 Reactor Technologies, Inc. All rights reserved.
# Created by M. Massenzio (marco@reactor.inc)
#
# This file is a template — do NOT edit it directly.
# It is rendered and pushed to homebrew-tools by scripts/publish.sh.

class ReactorCli < Formula
  desc "Reactor partner CLI for uploading images and model weights"
  homepage "https://github.com/reactor-team/reactor-cli"
  version "v1.20261231.8"
  license "Proprietary"

  on_macos do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.8/reactor-cli_v1.20261231.8_darwin-arm64.tar.gz"
      sha256 "c77af9bd947f7cee63748f1af95d10ee89766ba71838a60dc728554035747ec4"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.8/reactor-cli_v1.20261231.8_darwin-amd64.tar.gz"
      sha256 "baa8f1d89b9759b8795fcd187ce3267b421d48b80fcfa8a6ce1be8298e128f32"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.8/reactor-cli_v1.20261231.8_linux-arm64.tar.gz"
      sha256 "0bb0e5e1dcfcb070beaab14948ebb19a13513dd2fc462369bd72ae9e24090a43"
    end
    on_intel do
      url "https://releases.reactor.inc/reactor-cli/v1.20261231.8/reactor-cli_v1.20261231.8_linux-amd64.tar.gz"
      sha256 "bbc7ca682afcecde230f7dde86a90059e0ebef85fd304f44e98ae639aaef129b"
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
