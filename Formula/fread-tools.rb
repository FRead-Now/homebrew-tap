class FreadTools < Formula
  desc "FRead's editor tools: the ingest commands, fread-admin and fux snippets"
  homepage "https://github.com/FRead-Now/fread-tools"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.8.0/fread-tools-0.8.0-darwin-arm64.tar.gz"
      sha256 "8952d1c54eeb6f5d5b4c2e4f21bb90634be7c9023d05dbad64f7cee9d2669e4d"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.8.0/fread-tools-0.8.0-darwin-amd64.tar.gz"
      sha256 "568fcf1285f57041612baf189e709ddc5b00b035667c7c8180450f525b675e5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.8.0/fread-tools-0.8.0-linux-arm64.tar.gz"
      sha256 "aae9f06f128fa78ace8dd58e7177ba5244b69716adca16c5fe172d8eaaf44aff"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.8.0/fread-tools-0.8.0-linux-amd64.tar.gz"
      sha256 "73a75112b2e1a6641e022f88a83114781529a0de1270a6193e937984b8cda99b"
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
