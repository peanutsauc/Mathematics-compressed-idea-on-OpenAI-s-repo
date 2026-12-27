"""Run from any directory with python textbook/test_practice.py."""
from contextlib import redirect_stdout
from copy import deepcopy
from io import StringIO
import json
from pathlib import Path
import unittest

from practice import grade, items


class PracticeTests(unittest.TestCase):
    def setUp(self):
        self.questions, self.key = items(17)
        self.records = list(self.key.values())

    def score(self, records):
        with redirect_stdout(StringIO()):
            return grade(map(json.dumps, records), self.key)

    def test_published_set_and_answers(self):
        data = Path(__file__).with_name("questions.jsonl").read_text(encoding="utf8")
        self.assertEqual([json.loads(s) for s in data.splitlines()], self.questions)
        # Reference values for the eight worked examples in the instructor guide.
        self.assertEqual([r["answer"] for r in self.records], [
            [126, 252], [625, 13], [48, 1], [17, 13],
            [252, 260, 0], [23, 552, 24], [72, 749], [0, 3, 2]])
        self.assertEqual(self.score(reversed(self.records)), 0)

    def test_separation_and_round_trip(self):
        for seed in range(100):
            questions, keys = items(seed)
            self.assertEqual(len(keys), 8)
            self.assertEqual([p["id"] for p in questions], list(keys))
            self.assertTrue(all(set(p) == {"id", "lesson", "prompt"} for p in questions))
            with redirect_stdout(StringIO()):
                self.assertEqual(grade(map(json.dumps, keys.values()), keys), 0)

    def test_exactness(self):
        for i in range(8):
            changed = deepcopy(self.records)
            changed[i]["answer"][0] += 1
            self.assertEqual(self.score(changed), 1)

    def test_invalid_submission(self):
        for bad in [self.records[:-1], self.records + self.records[:1]]:
            with self.assertRaises(ValueError):
                self.score(bad)
        for fields in [dict(justification=" "), dict(answer=[True]), dict(answer=[0.5]),
                       dict(id="18/1.2"), dict(score=1)]:
            with self.subTest(fields=fields), self.assertRaises(ValueError):
                self.score([self.records[0] | fields] + self.records[1:])
        with self.assertRaises(ValueError):
            grade(['{"id":"a","id":"b"}'], self.key)


if __name__ == "__main__":
    unittest.main()
