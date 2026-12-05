class FreadTools < Formula
  desc "FRead's editor tools: the ingest commands, fread-admin and fux snippets"
  homepage "https://github.com/FRead-Now/fread-tools"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.5.0/fread-tools-0.5.0-darwin-arm64.tar.gz"
      sha256 "c6401701567a253696f102617572785c81fb450d35588ec5fcfcd79d6190164b"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.5.0/fread-tools-0.5.0-darwin-amd64.tar.gz"
      sha256 "6d1e866c0c4b396c065f7913705f73763e8611abee609794b148f36757fe520c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.5.0/fread-tools-0.5.0-linux-arm64.tar.gz"
      sha256 "24bc3310e9dc6e51876d95f0bbdd9ae655eaf365cff253ac308f942f1048a9d7"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.5.0/fread-tools-0.5.0-linux-amd64.tar.gz"
      sha256 "7032ef168858318b76c51fcc17cc2ea2c36a3b62c053495951ced525e9e88938"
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
      These tools serve the working catalog at schema 56 and need fux 0.7.0
      or later for FRead's snippet library. They reach the catalog only with the
      database credentials and network access the operator gives you.
    EOS
  end

  # The binaries stamp the tag, with its leading v; the formula version is the
  # bare X.Y.Z Homebrew compares, hence the explicit "v".
  test do
    %w[ingest-gutenberg-html ingest-override ingest-work ingest-notes ingest-audiobook fread-admin].each do |tool|
      assert_equal "#{tool} v#{version} (schema 56)", shell_output("#{bin}/#{tool} --version").strip
    end
    assert_path_exists share/"fux/snippets.d/fread.xml"
    # fux 0.7 lists every library it loaded, and exits 1 on any file's problem:
    # FRead's must be among them, found where Homebrew linked it.
    snippets = shell_output("#{Formula["marcelinto/tap/fux"].opt_bin}/fux --snippets")
    assert_match %r{share/fux/snippets\.d/fread\.xml: \d+ snippets}, snippets
  end
end
