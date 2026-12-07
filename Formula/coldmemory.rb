class Coldmemory < Formula
  include Language::Python::Virtualenv

  desc "Local-first AI agent memory with live file:line grounding and MCP"
  homepage "https://coldstack.dev"
  url "https://files.pythonhosted.org/packages/b6/d6/e4b1723857c34e2713835c01079bdac88a393ebfd85733abbda1a7c6bdcc/coldmemory-0.5.0.tar.gz"
  sha256 "e9175f072a727f7a2d226cbab3cc4c8f4c772fde0eb5ba677d4a9f99ee3e348c"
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
