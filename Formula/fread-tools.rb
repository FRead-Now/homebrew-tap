class FreadTools < Formula
  desc "FRead's editor tools: the ingest commands, fread-admin and fux snippets"
  homepage "https://github.com/FRead-Now/fread-tools"
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.11.0/fread-tools-0.11.0-darwin-arm64.tar.gz"
      sha256 "764eb59bdeed9f4a06fd1c4fd6eb9e457eceb293d48890ec73e7912a70f244bd"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.11.0/fread-tools-0.11.0-darwin-amd64.tar.gz"
      sha256 "b325f0962d2026a185e4cda1ba2b9f19b5a4c562f61ba5401d677800c1c3c729"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.11.0/fread-tools-0.11.0-linux-arm64.tar.gz"
      sha256 "44134f691593c478d0ec0dae81adc3829cd4466aaa78f7c14e3a00a25caf6289"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.11.0/fread-tools-0.11.0-linux-amd64.tar.gz"
      sha256 "120111674b9ca27af96a0a1a607cc2af244c9ad494ab8b00cd0512598382430c"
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
