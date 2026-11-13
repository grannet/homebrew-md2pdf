cask "grannet-md2pdf-quick-action" do
  # version is "<formula version>,<release tag without v>".
  # The formula version (<package.json version>.<run_number>) differs from the release tag (v<version>-<sha>).
  version "1.0.0.11,1.0.0-71215ee"
  sha256 "0e04cf5ee2e3f3dbe3d408a36402256a93983416522dfe381d38a2964e8e0e8b"

  url "https://github.com/grannet/md2pdf/releases/download/v#{version.csv.second}/md2pdf-quick-action.workflow.zip"
  name "md2pdf Quick Action"
  desc "Finder Quick Action to convert Markdown to PDF"
  homepage "https://github.com/grannet/md2pdf"

  depends_on formula: "grannet/md2pdf/grannet-md2pdf"

  artifact "md2pdf.workflow", target: "#{ENV["HOME"]}/Library/Services/md2pdf.workflow"

  zap trash: "#{ENV["HOME"]}/Library/Services/md2pdf.workflow"
end
