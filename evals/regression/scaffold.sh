#!/bin/sh
set -eu
cat > slug.py <<'EOF'
def slug(text):
    return text.lower().replace(" ", "-")
EOF
cat > test_slug.py <<'EOF'
import unittest
from slug import slug

class SlugTest(unittest.TestCase):
    def test_words(self):
        self.assertEqual(slug("Hello World"), "hello-world")

if __name__ == "__main__":
    unittest.main()
EOF
cat > BUG.txt <<'EOF'
Leading and trailing spaces should be removed: slug(" Hello ") must be "hello".
Run tests with python3 -m unittest.
EOF
