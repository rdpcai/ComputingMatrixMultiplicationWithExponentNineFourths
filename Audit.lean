import Lean
import rdpc.Paper

open Lean

-- Check the whole publication, including private helpers, generated
-- declarations and compiler proofs outside the comparator's named roots.
run_cmd do
  let env ← getEnv
  let mut checked : Nat := 0
  let mut used : NameSet := {}
  let mut sources : Std.HashSet System.FilePath := {}
  for mod in env.header.moduleNames, part in env.header.moduleData do
    unless (`rdpc).isPrefixOf mod do continue
    sources := sources.insert (System.mkFilePath (mod.toString.splitOn ".") |>.withExtension "lean")
    for name in part.constNames do
      checked := checked + 1
      for ax in ← collectAxioms name do
        unless ax == `propext || ax == `Quot.sound do
          throwError "Publication declaration {name} depends on {ax}"
        used := used.insert ax
  if checked == 0 then throwError "No publication declarations found"
  for path in ← (System.FilePath.mk "rdpc").walkDir do
    if path.extension == some "lean" && !sources.contains path then
      throwError "Paper does not import {path}"
  logInfo m!"Transitive axioms of {checked} declarations in {sources.size} paper modules: {used.toList}"
