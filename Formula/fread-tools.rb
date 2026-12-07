class FreadTools < Formula
  desc "FRead's editor tools: the ingest commands, fread-admin and fux snippets"
  homepage "https://github.com/FRead-Now/fread-tools"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.6.0/fread-tools-0.6.0-darwin-arm64.tar.gz"
      sha256 "33bb33dfeb3c859d7538d223faa75c4355edc4bab80b39402e5a01207fe3cb4d"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.6.0/fread-tools-0.6.0-darwin-amd64.tar.gz"
      sha256 "6e909e27936f4de44a26503c8f1d58dde6755f5c14b1394cfa500cd531924937"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.6.0/fread-tools-0.6.0-linux-arm64.tar.gz"
      sha256 "ec6b66de61f3e0187c15e61c95a623a0e5482188240c132a0a1dc61a0db6d133"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.6.0/fread-tools-0.6.0-linux-amd64.tar.gz"
      sha256 "f027802dfaa83ac97ccd5a0c362a526e5e703dd0a931f6a9053a039aa81c548d"
    end
  end

  depends_on "marcelinto/tap/fux"

  def install
    bin.install Dir["bin/*"]
    (share/"fux/snippets.d").install "share/fux/snippets.d/fread.xml"
    doc.install "README.md", "THIRD-PARTY-NOTICES.md"
  end

  def caveats
    <<~EOS
      These tools serve the working catalog at schema 57 and need fux 0.7.0
      or later for FRead's snippet library. They reach the catalog only with the
      database credentials and network access the operator gives you.
    EOS
  end

  # The binaries stamp the tag, with its leading v; the formula version is the
  # bare X.Y.Z Homebrew compares, hence the explicit "v".
  test do
    %w[ingest-gutenberg-html ingest-override ingest-work ingest-notes ingest-audiobook fread-admin].each do |tool|
      assert_equal "#{tool} v#{version} (schema 57)", shell_output("#{bin}/#{tool} --version").strip
    end
    assert_path_exists share/"fux/snippets.d/fread.xml"
    # fux 0.7 lists every library it loaded, and exits 1 on any file's problem:
    # FRead's must be among them, found where Homebrew linked it.
    snippets = shell_output("#{Formula["marcelinto/tap/fux"].opt_bin}/fux --snippets")
    assert_match %r{share/fux/snippets\.d/fread\.xml: \d+ snippets}, snippets
  end
end
