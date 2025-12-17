# cSPell:ignore importc
# cSPell:ignore cstring
# cSPell:ignore glfw

# https://www.glfw.org/docs/latest/quick.html

import std/strformat
import std/os

#original include "linmath.h"
import glm


type
  khronos_float_t_587203190 = cfloat ## Generated based on /home/hmf_x/VSCodeProjects/nim_learn/funim_glfw/src/glad/include/KHR/khrplatform.h:275:32

  GLfloat_t_587203224 = khronos_float_t_587203191 ## Generated based on /home/hmf_x/VSCodeProjects/nim_learn/funim_glfw/src/glad/include/glad/gl.h:2015:25

  khronos_float_t_587203191 = (when declared(khronos_float_t):
    when ownSizeof(khronos_float_t) != ownSizeof(khronos_float_t_587203190):
      static :
        warning("Declaration of " & "khronos_float_t" &
            " exists but with different size")
    khronos_float_t
  else:
    khronos_float_t_587203190)


  GLfloat_t_587203225 = (when declared(GLfloat_t):
    when ownSizeof(GLfloat_t) != ownSizeof(GLfloat_t_587203224):
      static :
        warning("Declaration of " & "GLfloat_t" &
            " exists but with different size")
    GLfloat_t
  else:
    GLfloat_t_587203224)

type
  GLfloat_t* = GLfloat_t_587203224

proc main() =
  let
    normal: Vec[3,GLfloat_t] = Vec[3, GLfloat_t](arr: [0.0'f32, 0.0'f32, 1.0'f32])
    angle: GLfloat_t = 100.0'f32
    c = cos(angle)

  var
    # ok
    # axis0: Vec[3,GLfloat_t] = normal * (GLfloat_t(1) / normal.length)
    axis0 = normal * (GLfloat_t(1) / normal.length)
    # fails
    # v * (T(1) / v.length)
    axis = normalize[3,GLfloat_t](normal)
    # ok 
    # temp0  = GLfloat_t(1 - c) * axis0
    # fails
    temp  = GLfloat_t(1 - c) * axis0
    # ok
    tempNo  = (1 - c) * axis0


# nimble run --verbose minimal src/minimal
main()

