class BabelwrapMcp < Formula
  include Language::Python::Virtualenv

  desc "MCP server that gives AI agents web browsing superpowers"
  homepage "https://babelwrap.com"
  url "https://files.pythonhosted.org/packages/source/b/babelwrap-mcp/babelwrap_mcp-0.1.0.tar.gz"
  sha256 ""
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "BabelWrap", shell_output("#{bin}/babelwrap-mcp --help 2>&1", 1)
  end
end
