class FreadTools < Formula
  desc "FRead's editor tools: the ingest commands, fread-admin and fux snippets"
  homepage "https://github.com/FRead-Now/fread-tools"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.10.0/fread-tools-0.10.0-darwin-arm64.tar.gz"
      sha256 "515d0498d77894f2f58d03f9cf284ed6ad49c08f676b6eea1a6d91fe8d477db7"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.10.0/fread-tools-0.10.0-darwin-amd64.tar.gz"
      sha256 "ecfe9a54b62434497fc96b366c729229a7322e4354b0cd25eba80f084c17b165"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.10.0/fread-tools-0.10.0-linux-arm64.tar.gz"
      sha256 "b245a18caa5022c7cc6e60fe6c3a3db042175e4db68b5e1f98fb21d4efbc911a"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.10.0/fread-tools-0.10.0-linux-amd64.tar.gz"
      sha256 "00c3bc5d2a90e9e79b32a3070e9c167e6d06536570e4f1ba15d22d115e1386a3"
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
