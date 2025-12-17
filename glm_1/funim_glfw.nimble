# cSpell:ignore glfw, fmt, funim, splitview, cwd

# Package

import std/strformat
import std/os
# import std/paths as p

#include "./src/settings.nims"

version       = "0.1.0"
author        = "Hugo Ferreira"
description   = "Experiments with Nim Futhark."
license       = "MIT"
srcDir        = "src"
binDir        = "bin"
installExt    = @["nim"]
bin           = @["minimal",
                  # "funim_glfw", 
                  # "examples/glfw/minimal",
                  # "tutorial/minimal", 
                  # "tutorial/events", 
                  # "tutorial/triangle",
                  # "tutorial/splitview",
                  # "tutorial/query",
                  ]


# Dependencies

requires "nim >= 2.2.6"
requires "futhark"
requires "glm"
#requires "glm >= 1.1.1"

# https://nim-lang.github.io/nimble/package-types.html
# For `install`
# bin = @["main"]

# Works with build. Converts the `tgraphics` nim source file to the binary name `main` 
# The binary final name will be `main`
# namedBin["funim_glfw"] = "main"

task anotherTask, "Example Nimble script task":
  echo "New Nimble script task"

const SRC             = "src"
# const GLFW_SRC        = SRC / "glfw"
# const GLFW_BUILD      = GLFW_SRC / "build"
# 
# proc cleanGLFW() =
#   let cwd = getCurrentDir()
#   echo fmt"cwd = {cwd}"
#   let buildPath = cwd / GLFW_BUILD
#   echo fmt"command = rm {buildPath}"
#   rmDir(buildPath)
# 
# proc buildGLFW() =
#   let cwd = getCurrentDir()
#   echo fmt"cwd = {cwd}"
#   let source = "." / GLFW_SRC
#   let build = "." / GLFW_BUILD
#   let cmake = fmt"cmake -S {source} -B {build} -D GLFW_BUILD_WAYLAND=0"
#   echo fmt"command = {cmake}"
#   exec(cmake)
#   cd build
#   let make = fmt"make at {build}"
#   echo fmt"command = {make}"
#   exec "make"
#   cd cwd
# 
# proc pkg_config_glfw() : string =
#   let cwd = getCurrentDir()
#   # echo fmt"cwd = {cwd}"
#   # Must be absolute path
#   let make_dir = cwd / GLFW_BUILD / "src"
#   make_dir
# 
# proc wrapGLFW() =
#   # let cwd = getCurrentDir()
#   # echo fmt"cwd = {cwd}"
#   # # Must be absolute path
#   # let make_dir = cwd / GLFW_BUILD / "src"
#   # exec(fmt"PKG_CONFIG_PATH={make_dir} nimble run --maxLoopIterationsVM:20000000 --verbose main")
#   let path = pkg_config_glfw()
#   exec(fmt"PKG_CONFIG_PATH={path} nimble run --maxLoopIterationsVM:20000000 --verbose main")
#   
# 
# proc unwrapGLFW() =
#   let cwd = getCurrentDir()
#   echo fmt"cwd = {cwd}"
#   let wrapper = "." / SRC / apiFile
#   let del = fmt"rm {wrapper}"
#   echo fmt"command = {del}"
#   rmFile wrapper
#   if fileExists(wrapper):
#     echo fmt"The wrapper '{wrapper}' was not deleted (does not exist)."
#     return
# 
# 
# # PKG_CONFIG_PATH=/home/hmf_x/VSCodeProjects/nim_learn/funim_glfw/src/glfw/build/src nimble run --maxLoopIterationsVM:20000000 --verbose main
# # nimble --verbose glfw clean | build | wrap | unwrap
# task glfw, "Execute GLFW tasks":
#   let cwd = getCurrentDir()
#   echo fmt"cwd = {cwd}"
#   if not dirExists(GLFW_SRC):
#     echo fmt"The folder '{GLFW_SRC}' does not exist. Quitting."
#     return
# 
#   # echo paramCount()
#   # for i in countup(0, paramCount(), 1):
#   #   echo fmt"paramStr({i}) = {paramStr(i)}"
#   echo fmt"command = {paramStr(paramCount())}"
#   doAssert(paramStr(paramCount()-1)=="glfw")
#   let command = paramStr(paramCount())
#   case command:
#     of "clean":
#       echo fmt"Cleaning GLFW..."
#       cleanGLFW()
#       echo fmt"...done."
#     of "build":
#       echo fmt"Building GLFW ..."
#       buildGLFW()
#       echo fmt"...done."
#     of "wrap":
#       echo fmt"Generating a GLFW Nim wrapper ..."
#       wrapGLFW()
#       echo fmt"...done."
#     of "unwrap":
#       echo fmt"Deleting the Nim GLFW wrapper ..."
#       unwrapGLFW()
#       echo fmt"...done."
#     else:
#       echo fmt"Unrecognized command ({command})"
# 
# # nimble --verbose buildAll
# task buildAllAPI, "Build all GLFW libraries and wrappers":
#   cleanGLFW()
#   unwrapGLFW()
#   buildGLFW()
#   wrapGLFW()


# nimble --verbose buildAll
task buildAll, "Build all binaries":
  exec(fmt"nimble build --verbose src/minimal.nim minimal") 
  # let path = pkg_config_glfw()
  # # exec("nimble build --verbose src/examples/glfw/minimal.nim examples/glfw/minimal")
  # exec(fmt"(export PKG_CONFIG_PATH={path} ; nimble build --verbose src/examples/glfw/minimal.nim examples/glfw/minimal)") 
  # # exec(fmt"PKG_CONFIG_PATH={path} eval 'nimble build --verbose src/examples/glfw/minimal.nim examples/glfw/minimal'") 

#   exec("nimble build --verbose src/funim_glfw.nim main")
#   exec("nimble build --verbose -d:glfwStaticLib src/tutorial_glfw3/minimal.nim tutorial_glfw3/minimal")
#   exec("nimble build --verbose -d:glfwStaticLib src/tutorial_glfw3/minimal.nim tutorial_glfw3/events")
#   exec("nimble build --verbose -d:glfwStaticLib src/tutorial_glfw3/minimal.nim tutorial_glfw3/triangle")
#   exec("nimble build --verbose -d:glfwStaticLib src/tutorial_glfw3/minimal.nim tutorial_glfw3/splitview")
#   exec("nimble build --verbose -d:glfwStaticLib src/tutorial_glfw3/minimal.nim tutorial_glfw3/query")
# 
#   exec("nimble build --verbose -d:glfwStaticLib src/tutorial_anton/triangle_0.nim tutorial_anton/triangle_0")
#   exec("nimble build --verbose -d:glfwStaticLib src/tutorial_anton/triangle_0.nim tutorial_anton/triangle_0b")
#   exec("nimble build --verbose -d:glfwStaticLib src/tutorial_anton/triangle_0.nim tutorial_anton/extended_init_1")

# nimble run --verbose examples/glfw/minimal
# nimble --verbose runthis minimal
task runThis, "Run GLFW example":
  let cwd = getCurrentDir()
  echo fmt"cwd = {cwd}"
#   if not dirExists(GLFW_SRC):
#     echo fmt"The folder '{GLFW_SRC}' does not exist. Quitting."
#     return
# 
#   let path = pkg_config_glfw()

  # echo paramCount()
  # for i in countup(0, paramCount(), 1):
  #   echo fmt"paramStr({i}) = {paramStr(i)}"
  echo fmt"command = {paramStr(paramCount())}"
  doAssert(paramStr(paramCount()-1)=="runthis")
  let command = paramStr(paramCount())
  case command:
    of "minimal":
      exec(fmt"nimble run --verbose src/{command})") 
    #   exec(fmt"(export PKG_CONFIG_PATH={path} ; nimble run --verbose examples/glfw/{command})") 
    # of "events":
    #   exec(fmt"(export PKG_CONFIG_PATH={path} ; nimble run --verbose examples/glfw/{command})") 
    # of "triangle":
    #   exec(fmt"(export PKG_CONFIG_PATH={path} ; nimble run --verbose examples/glfw/{command})") 
    # of "splitview":
    #   exec(fmt"(export PKG_CONFIG_PATH={path} ; nimble run --verbose examples/glfw/{command})") 
    # of "query":
    #   exec(fmt"(export PKG_CONFIG_PATH={path} ; nimble run --verbose examples/glfw/{command})") 
    else:
      echo fmt"Unrecognized command ({command})"

# nimble run --verbose tutorial_glfw3/minimal
# nimble run --verbose -d:glfwStaticLib tutorial_glfw3/minimal
# nimble run --verbose -d:glfwStaticLib tutorial_glfw3/events
# nimble run --verbose -d:glfwStaticLib tutorial_glfw3/triangle
# nimble run --verbose -d:glfwStaticLib tutorial_glfw3/splitview
# nimble run --verbose -d:glfwStaticLib tutorial_glfw3/query
# nimble run --verbose -d:glfwStaticLib tutorial_anton/triangle_0
# nimble run --verbose -d:glfwStaticLib tutorial_anton/triangle_0b
# nimble run --verbose -d:glfwStaticLib tutorial_anton/triangle_0
