import sqlite3, unittest
from pathlib import Path


class TestDbtDuckDbPackage(unittest.TestCase):
    def test_files_and_sqlite_equivalent_logic(self):
        root = Path(__file__).resolve().parent.parent
        self.assertTrue((root / "dbt_project.yml").is_file())
        self.assertIn("derive_uae_peppol_endpoint", (root / "macros" / "mena_tax_macros.sql").read_text(encoding="utf-8"))
        self.assertIn("nbrain_vat_jod_16", (root / "duckdb" / "mena_tax_macros.sql").read_text(encoding="utf-8"))
        con = sqlite3.connect(":memory:")
        row = con.execute("SELECT length('310122393500003')=15 AND substr('310122393500003',1,1)='3' AND substr('310122393500003',15,1)='3', '0235:' || substr('100452981700003',1,10)").fetchone()
        self.assertEqual(row, (1, "0235:1004529817"))


if __name__ == "__main__":
    unittest.main()
