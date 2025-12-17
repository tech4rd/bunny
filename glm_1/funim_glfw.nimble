# cSpell:ignore strformat, cwd

# Package

import std/strformat

version       = "0.1.0"
author        = "Hugo Ferreira"
description   = "Experiments with Nim glm."
license       = "MIT"
srcDir        = "src"
binDir        = "bin"
installExt    = @["nim"]
bin           = @["minimal",
                  ]


# Dependencies

requires "nim >= 2.2.4"
# requires "glm >= 1.1.1"

task anotherTask, "Example Nimble script task":
  echo "New Nimble script task"

const SRC             = "src"

# nimble --verbose buildAll
task buildAll, "Build all binaries":
  exec(fmt"nimble build --verbose src/minimal.nim minimal") 

# nimble run --verbose minimal src/minimal
# nimble --verbose runthis minimal
task runThis, "Run GLFW example":
  let cwd = getCurrentDir()
  echo fmt"cwd = {cwd}"

  echo fmt"command = {paramStr(paramCount())}"
  doAssert(paramStr(paramCount()-1)=="runthis")
  let command = paramStr(paramCount())
  case command:
    of "minimal":
      exec(fmt"nimble run --verbose {command} {SRC}/{command}") 
    else:
      echo fmt"Unrecognized command ({command})"

