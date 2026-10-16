"""Regression for the shipped scene constructor losing its pan state."""
import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from minify_names import pack

class RecordLiterals(unittest.TestCase):
 def test_tagged_string_is_not_a_variable(self):
  source='span=1 mass=2\nfunction create() return record("step:span|mass:4;step:span|mass:2") end\nx=first.step+mass+span'
  code,names=pack(source)
  self.assertNotEqual(names['span'],'span')
  descriptor=f'{names["step"]}:span|{names["mass"]}:4;{names["step"]}:span|{names["mass"]}:2'
  self.assertIn('"'+descriptor+'"',code)
  self.assertNotIn(':s'+names['span'],code)

 def test_axis_tag_survives_two_character_aliasing(self):
  source='sx=1 splay=2\nx=some.axis+sx+splay\nfunction create() return record("axis:sx|label:splay") end'
  code,names=pack(source)
  self.assertNotEqual(names['sx'],'sx')
  self.assertIn('"'+names['axis']+':sx|label:splay"',code)

if __name__=='__main__':unittest.main()
