class FreadTools < Formula
  desc "FRead's editor tools: the ingest commands, fread-admin and fux snippets"
  homepage "https://github.com/FRead-Now/fread-tools"
  version "0.12.0"

  on_macos do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.12.0/fread-tools-0.12.0-darwin-arm64.tar.gz"
      sha256 "3a33ce3e01d5728f3a394b3259638e5431945412ab60750754a85e66abf42459"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.12.0/fread-tools-0.12.0-darwin-amd64.tar.gz"
      sha256 "5ba067c5e3cbffa8f844aa37e408c933856b541e629d83778ba4cb290585005d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.12.0/fread-tools-0.12.0-linux-arm64.tar.gz"
      sha256 "0f4f6f97a679aefc3c27ebbadd3f89fc5e2aa809b8e8cb3939973109f018addf"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.12.0/fread-tools-0.12.0-linux-amd64.tar.gz"
      sha256 "2c43eb70df0047e90928561390f7dc3e0c694c18a1e60265eec7c3a1a4c58295"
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
