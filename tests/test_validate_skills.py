from pathlib import Path
import tempfile
import unittest
from scripts.validate_skills import validate_skill

class ValidationTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.folder = Path(self.tmp.name) / "demo-skill"
        self.folder.mkdir()
        self.file = self.folder / "SKILL.md"
    def write(self, metadata="name: demo-skill\ndescription: Audit test code when requested.", body="# Workflow\nReview the file."):
        self.file.write_text(f"---\n{metadata}\n---\n{body}\n", encoding="utf-8")
        return validate_skill(self.file)
    def test_valid(self): self.assertEqual(self.write(), [])
    def test_wrong_name(self): self.assertIn("name must match parent directory", self.write("name: other\ndescription: task"))
    def test_duplicate(self): self.assertTrue(any("invalid frontmatter" in e for e in self.write("name: demo-skill\nname: other\ndescription: task")))
    def test_missing_description(self): self.assertTrue(any("description" in e for e in self.write("name: demo-skill")))
    def test_invalid_name(self): self.assertTrue(any("name must be" in e for e in self.write("name: bad--name\ndescription: task")))
    def test_missing_reference(self): self.assertIn("missing reference: references/a.md", self.write(body="[a](references/a.md)"))
    def test_outside_reference(self): self.assertIn("reference leaves skill directory: ../private.md", self.write(body="[a](../private.md)"))
    def test_existing_reference(self):
        (self.folder / "references").mkdir()
        (self.folder / "references" / "a.md").write_text("reference", encoding="utf-8")
        self.assertEqual(self.write(body="[a](references/a.md)"), [])
    def test_placeholder_inside_code(self):
        self.assertEqual(self.write(body="```text\n[a](example.md)\n```"), [])
    def test_empty_instructions(self): self.assertIn("missing skill instructions", self.write(body=""))
    def test_unknown_field(self): self.assertTrue(any("unknown frontmatter" in e for e in self.write("name: demo-skill\ndescription: task\nmagic: true")))
    def test_blank_description(self): self.assertTrue(any("description" in e for e in self.write("name: demo-skill\ndescription: '  '")))
    def test_unclosed_fence(self): self.assertIn("unclosed fenced code block", self.write(body="```dart\ntext"))

if __name__ == "__main__":
    unittest.main()
