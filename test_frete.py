import unittest
from frete import calcular_frete

class TestFrete(unittest.TestCase):
    def test_calcula_frete(self):
        self.assertEqual(calcular_frete(10), 25.0)

unittest.main()
