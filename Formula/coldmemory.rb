class Coldmemory < Formula
  include Language::Python::Virtualenv

  desc "Local-first AI agent memory with live file:line grounding and MCP"
  homepage "https://coldstack.dev"
  url "https://files.pythonhosted.org/packages/88/29/625ba6e0d842c61a15dcadf820d98b10285da97c2ba993cb128b7f3ac3db/coldmemory-0.4.4.tar.gz"
  sha256 "79ed4fbb4ac74dbb1ef1a010726d53e7390663851e4d4bd370bc114d67a8eed8"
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
