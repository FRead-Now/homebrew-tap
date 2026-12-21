class FreadTools < Formula
  desc "FRead's editor tools: the ingest commands, fread-admin and fux snippets"
  homepage "https://github.com/FRead-Now/fread-tools"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.9.0/fread-tools-0.9.0-darwin-arm64.tar.gz"
      sha256 "ebceb6f4b669d48004e34cb1e91f86f6172cb07c097d79dd9a844bc0c990f44a"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.9.0/fread-tools-0.9.0-darwin-amd64.tar.gz"
      sha256 "687bc61aa4149a6f1dc0bfefc6b6857dc7db0bfdcf8ddd00c79d52f7d2e23c3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.9.0/fread-tools-0.9.0-linux-arm64.tar.gz"
      sha256 "c1bfcc3898148bc0b03c6660ced317a2dbcf82c3763eaef484789546443fe07f"
    end
    on_intel do
      url "https://github.com/FRead-Now/fread-tools/releases/download/v0.9.0/fread-tools-0.9.0-linux-amd64.tar.gz"
      sha256 "45e0d672bca8d91432a7a973f80b0efe9769fdc5db1e010c96eefee6a4fc079c"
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
