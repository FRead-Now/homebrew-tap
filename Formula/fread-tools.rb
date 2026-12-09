class FreadTools < Formula
  desc "FRead's editor tools: the ingest commands, fread-admin and fux snippets"
  homepage "https://github.com/FRead-Now/fread-tools"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.7.0/fread-tools-0.7.0-darwin-arm64.tar.gz"
      sha256 "c74ec115dffd1edb738b1b7f51062fe1ce075b7ecd22990cca4a20ebd7c242b3"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.7.0/fread-tools-0.7.0-darwin-amd64.tar.gz"
      sha256 "463b2ce438d5d7cc54dc674f52e65aad08ef1389af25bc2dcf18175d2400c88b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.7.0/fread-tools-0.7.0-linux-arm64.tar.gz"
      sha256 "970427c6ec8a2be511bfbe1038efa2c8408b18d96f48624b5901f28d67e4382a"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.7.0/fread-tools-0.7.0-linux-amd64.tar.gz"
      sha256 "5a60abaefe10c1f7f4bc7575a4dff0e9c0b71c2aa2d8aab489e83633376d7555"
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
      These tools serve the working catalog at schema 58 and need fux 0.7.0
      or later for FRead's snippet library. They reach the catalog only with the
      database credentials and network access the operator gives you.
    EOS
  end

  # The binaries stamp the tag, with its leading v; the formula version is the
  # bare X.Y.Z Homebrew compares, hence the explicit "v".
  test do
    %w[ingest-gutenberg-html ingest-override ingest-work ingest-notes ingest-audiobook fread-admin].each do |tool|
      assert_equal "#{tool} v#{version} (schema 58)", shell_output("#{bin}/#{tool} --version").strip
    end
    assert_path_exists share/"fux/snippets.d/fread.xml"
    # fux 0.7 lists every library it loaded, and exits 1 on any file's problem:
    # FRead's must be among them, found where Homebrew linked it.
    snippets = shell_output("#{Formula["marcelinto/tap/fux"].opt_bin}/fux --snippets")
    assert_match %r{share/fux/snippets\.d/fread\.xml: \d+ snippets}, snippets
  end
end
