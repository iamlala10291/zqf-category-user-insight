import json
import unittest
from pathlib import Path
from scripts.build_brief import render


class BriefTests(unittest.TestCase):
    def setUp(self):
        self.data = json.loads((Path(__file__).parents[1]/'assets/brief.example.json').read_text(encoding='utf-8'))

    def test_only_approved_text(self):
        self.data['findings'][0]['internal'] = 'private-marker'
        self.data['findings'].append({'finding':'private-marker'})
        self.data['findings'][0]['basis'] = '<em>内容</em>'
        page = render(self.data)
        self.assertNotIn('private-marker', page)
        self.assertNotIn('仅供内部', page)
        self.assertNotIn('<script', page)
        self.assertIn('&lt;em&gt;', page)
        self.assertEqual(page.count('<article>'), 2)

    def test_check_counts_and_review(self):
        with self.assertRaises(ValueError):
            render(dict(self.data, approved='false'))
        with self.assertRaises(ValueError):
            render(dict(self.data, findings=[]))
        self.data['sample']['valid'] = 9
        with self.assertRaises(ValueError):
            render(self.data)
