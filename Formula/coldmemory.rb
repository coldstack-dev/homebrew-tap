class Coldmemory < Formula
  include Language::Python::Virtualenv

  desc "Local-first AI agent memory with live file:line grounding and MCP"
  homepage "https://coldstack.dev"
  url "https://files.pythonhosted.org/packages/8d/a7/68011bc3003dabd180ee052d2e4e64a81729e73b89c99ef0c8cae9dcad7e/coldmemory-0.3.9.tar.gz"
  sha256 "b88ab16a4ba330259b76ab7b7096a452ae14239eb1da4f6dacc51e6ee52368aa"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    demo_out = shell_output("#{bin}/coldmemory demo --json")
    assert_match '"passed": true', demo_out

    notes = testpath/"notes"
    store = testpath/"store"
    notes.mkpath
    (notes/"deploy-policy.md").write <<~MARKDOWN
      # Deploy Policy

      Production deploys run Friday at 15:00 UTC.
    MARKDOWN

    init_out = shell_output("#{bin}/coldmemory init #{notes} --store #{store}")
    assert_match "ColdMemory ready", init_out

    doctor_out = shell_output("#{bin}/coldmemory doctor --store #{store} --local-unsigned")
    assert_match "[OK] live_query:", doctor_out
  end
end
