mode = ScriptMode.Verbose

# --cc:clang
--threads:on
--out:"./bin/"

# https://forum.nim-lang.org/t/13351
# --NimblePath:PATHadd a path for Nimble support
# --noNimblePathdeactivate the Nimble path
# --clearNimblePathempty the list of Nimble package search paths
# # begin Nimble config (version 2)
when withDir(thisDir(), system.fileExists("nimble.paths")):
  include "nimble.paths"
# end Nimble config

# echo "Executing config.nims"

task newTask, "Does a nim dump":
  echo "You called help."
  echo "Line 2"
  echo "Line 3"
  setCommand "dump"

task build, "Builds the project with output in bin/":
  setCommand "c"
  switch("out", "./bin/")   
  switch("threads", "on")

# echo "Finished config.nims"
