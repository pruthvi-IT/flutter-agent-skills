"""Check local links in workflow guides, which coordinate standalone skills."""

from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[1]
LINK = re.compile(r"\[[^\]\n]+\]\(([^)\s]+)\)")


class WorkflowLinksTests(unittest.TestCase):
    def test_workflow_links_resolve_within_repository(self):
        guides = sorted((ROOT / "workflows").glob("*.md"))
        self.assertTrue(guides, "Expected at least one workflow guide")
        for guide in guides:
            in_fence = False
            for line in guide.read_text(encoding="utf-8").splitlines():
                if line.lstrip().startswith(("```", "~~~")):
                    in_fence = not in_fence
                    continue
                if in_fence:
                    continue
                for target in LINK.findall(line):
                    if target.startswith(("https://", "http://", "mailto:", "#")):
                        continue
                    with self.subTest(guide=guide.name, link=target):
                        local = (guide.parent / target.split("#", 1)[0]).resolve()
                        self.assertTrue(local.is_relative_to(ROOT))
                        self.assertTrue(local.exists(), f"Missing workflow link: {target}")
            self.assertFalse(in_fence, f"Unclosed code fence: {guide.name}")


if __name__ == "__main__":
    unittest.main()
