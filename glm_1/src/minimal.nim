# cSPell:ignore importc
# cSPell:ignore cstring
# cSPell:ignore glfw

# https://www.glfw.org/docs/latest/quick.html

import std/strformat
import std/os

#original include "linmath.h"
import glm

# # #include <GLFW/glfw3.h>
# import ../../glfw3_api

# # https://forum.nim-lang.org/t/5098
# # https://nim-lang.github.io/Nim/manual.html#implementation-specific-pragmas
# # https://nim-lang.github.io/Nim/manual.html#implementation-specific-pragmas-compile-pragma
# # https://nim-lang.github.io/Nim/manual.html#implementation-specific-pragmas-emit-pragma
# # https://nim-lang.github.io/Nim/manual.html#pragmas
# # TODO: https://forum.nim-lang.org/t/1260
# # https://peterme.net/wrapping-c-libraries-in-nim.html
# {.passC: "-Isrc/glad/include".}
# # Still compiles, but nimsuggest reports an erro that the path is not found
# # {.compile: "src/glad/src/gl.c".}
# {.compile: "../../glad/src/gl.c".}
# 
# # Pass flags to linker
# {.passL: "`pkg-config --static --libs glfw3` -L./src/glfw/build/src/".}
# 
# const EXIT_SUCCESS = 0
# const EXIT_FAILURE = 1
# 
# # TODO: remove
# const GlFALSE: GLboolean_t = 0
# const GlTRUE: GLBoolean_t = 0
# 
# proc error_callback(error: cint, description: cstring) {.cdecl.} =
#   echo fmt"Callback error: {error}: {$(description)}"
#   quit(EXIT_FAILURE)
# 
# proc key_callback(window: ptr GLFWwindow, key: cint, scancode: cint, action: cint, mods: cint) {.cdecl.} =
#   if (key == GLFW_KEY_ESCAPE and action == GLFW_PRESS):
#       glfwSetWindowShouldClose(window, GLFW_TRUE)
# 
# type
#   Vertex = object
#     x, y: GLfloat_t
#     r, g, b: GLfloat_t
# 
# var vertices: array[0..2, Vertex] =
#   [ Vertex(x: -0.6, y: -0.4, r: 1.0, g: 0.0, b: 0.0),
#     Vertex(x:  0.6, y: -0.4, r: 0.0, g: 1.0, b: 0.0),
#     Vertex(x:  0.0, y:  0.6, r: 0.0, g: 0.0, b: 1.0) ]
# 
# let vertexShaderText = """
# #version 330
# uniform mat4 MVP;
# in vec3 vCol;
# in vec2 vPos;
# out vec3 color;
# 
# void main()
# {
#   gl_Position = MVP * vec4(vPos, 0.0, 1.0);
#   color = vCol;
# }
# """
# 
# let fragmentShaderText = """
# #version 330
# in vec3 color;
# out vec4 fragment;
# 
# void main()
# {
#   fragment = vec4(color, 1.0);
# }
# """

type
  khronos_float_t_587203190 = cfloat ## Generated based on /home/hmf_x/VSCodeProjects/nim_learn/funim_glfw/src/glad/include/KHR/khrplatform.h:275:32

  GLfloat_t_587203224 = khronos_float_t_587203191 ## Generated based on /home/hmf_x/VSCodeProjects/nim_learn/funim_glfw/src/glad/include/glad/gl.h:2015:25
  GLclampf_t_587203226 = khronos_float_t_587203191 ## Generated based on /home/hmf_x/VSCodeProjects/nim_learn/funim_glfw/src/glad/include/glad/gl.h:2016:25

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
  let normal: Vec[3,GLfloat_t] = Vec[3, GLfloat_t](arr: [0.0'f32, 0.0'f32, 1.0'f32])
  let angle: GLfloat_t = 100.0'f32
  let
    a = angle
    c = cos(a)
    s = sin(a)

  var
    # ok
    # axis0: Vec[3,GLfloat_t] = normal * (GLfloat_t(1) / normal.length)
    axis0 = normal * (GLfloat_t(1) / normal.length)
    # fails
    # v * (T(1) / v.length)
    axis = normalize[3,GLfloat_t](normal)
    # ok 
    temp0  = GLfloat_t(1 - c) * axis
    # fails
    temp  = (1 - c) * axis
    # ok
    tempNo  = GLfloat_t(1 - c) * axis

#   echo "GLFW example: minimal"
# 
#   discard glfwSetErrorCallback(error_callback)
# 
#   if (glfwInit() != GLFW_TRUE ) :
#     raiseAssert("GLFW init failed.")
# 
#   glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 4)
#   glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 6)
#   glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE)
# 
#   let window = glfwCreateWindow(640, 480, "GLFW Minimal", nil, nil)
#   if (window == nil):
#     echo "Failed to create window. Quitting."
#     glfwTerminate()
#     quit(EXIT_FAILURE)
# 
#   discard glfwSetKeyCallback(window, key_callback)
# 
#   glfwMakeContextCurrent(window)
#   discard gladLoadGL(glfwGetProcAddress)
#   # TODO: how to use GLAD option with multiple contexts (MX)
#   # gladLoadGLContext(window, glfwGetProcAddress)
#   # gladLoadGLLoader((GLADloadproc)glfwGetProcAddress) 
#   glfwSwapInterval(1)
# 
#   # NOTE: OpenGL error checks have been omitted for brevity
#   var vertexBuffer: GLuint_t
#   glGenBuffers(1, vertexBuffer.addr)
#   glBindBuffer(GL_ARRAY_BUFFER, vertexBuffer)
#   glBufferData(GL_ARRAY_BUFFER, GLsizeiptr_t(sizeof(vertices)), vertices.addr,
#                GL_STATIC_DRAW)
# 
#   # TODO: currently Futhark does not map char** to a cstringArray, one way to cast
#   # cstringArray* {.importc: "char**", nodecl.} = ptr UncheckedArray[cstring]
#   #   ## This is binary compatible to the type `char**` in *C*. The array's
#   #   ## high value is large enough to disable bounds checking in practice.
#   #   ## Use `cstringArrayToSeq proc <#cstringArrayToSeq,cstringArray,Natural>`_
#   #   ## to convert it into a `seq[string]`.
#   # https://github.com/PMunch/futhark/issues/163
#   # https://forum.nim-lang.org/t/4648 (nimble refresh)
#   var vertexShader = glCreateShader(GL_VERTEX_SHADER)
#   var vertexShaderTextArr = cstring(vertexShaderText)
#   glShaderSource(vertexShader, GLsizei_t(1), vertexShaderTextArr.addr, nil)
#   glCompileShader(vertexShader)
# 
#   # TODO: currently Futhark does not map char** to a cstringArray, another way to cast
#   # See above https://github.com/PMunch/futhark/issues/163
#   var fragmentShaderTextArr = [cstring(fragmentShaderText)]
#   var fragmentShader = glCreateShader(GL_FRAGMENT_SHADER)
#   glShaderSource(fragmentShader, 1, cast[ptr cstring](fragmentShaderTextArr.addr), nil)
#   glCompileShader(fragmentShader)
# 
#   var
#     program: GLuint_t
#     mvpLocation: GLuint_t
#     vertexArray: GLuint_t
# 
#   program = glCreateProgram()
#   glAttachShader(program, vertexShader)
#   glAttachShader(program, fragmentShader)
#   glLinkProgram(program)
# 
#   mvpLocation = cast[GLuint_t](glGetUniformLocation(program, "MVP"))
#   var vPosLocation = cast[GLuint_t](glGetAttribLocation(program, "vPos"))
#   var vColLocation = cast[GLuint_t](glGetAttribLocation(program, "vCol"))
# 
#   glGenVertexArrays(1, vertexArray.addr)
#   glBindVertexArray(vertexArray)
#   glEnableVertexAttribArray(vPosLocation)
# 
#   glVertexAttribPointer(vPosLocation, 2, GL_FLOAT, GL_FALSE,
#                         GLsizei_t(sizeof(Vertex)), cast[pointer](0))
# 
#   glEnableVertexAttribArray(vcolLocation)
#   glVertexAttribPointer(vColLocation, 3, GL_FLOAT, GL_FALSE,
#                         GLsizei_t(sizeof(Vertex)),
#                         cast[pointer](sizeof(GL_FLOAT) * 2));
# 
#   while (glfwWindowShouldClose(window) == 0):
#     # let normal: Vec3[system.float32] = vec3[GLfloat_t](0.0'f32, 0.0'f32, 1.0'f32)
#     # let normal: Vec3[GLfloat_t] = vec3[GLfloat_t](0.0'f32, 0.0'f32, 1.0'f32)
#     # let normal: Vec[3,GLfloat_t] = vec3[GLfloat_t](0.0'f32, 0.0'f32, 1.0'f32)
#     let normal: Vec[3,GLfloat_t] = Vec[3, GLfloat_t](arr: [0.0'f32, 0.0'f32, 1.0'f32])
#     # let normal = vec3[GLfloat_t](0.0'f32, 0.0'f32, 1.0'f32)
# 
#     var width, height: cint 
#     glfwGetFramebufferSize(window, width.addr, height.addr)
#     let ratio = width / height
# 
#     glViewport(0, 0, width, height)
#     glClear(GL_COLOR_BUFFER_BIT)
# 
#     # glm does not seem to have identity?
#     # /home/hmf_x/VSCodeProjects/nim_learn/funim_glfw/src/glfw/deps/linmath.h
#     # var m: Mat4x4[GLfloat_t] = mat4x4[GLfloat_t](vec4(1'f32, 0'f32, 0'f32, 0'f32),
#     var m = mat4x4[GLfloat_t](vec4(1'f32, 0'f32, 0'f32, 0'f32),
#                               vec4(0'f32, 1'f32, 0'f32, 0'f32),
#                               vec4(0'f32, 0'f32, 1'f32, 0'f32),
#                               vec4(0'f32, 0'f32, 0'f32, 1'f32))
#     # glfwGetTime(); - returns the number of seconds since initialization.
#     # TODO: compilation error
# # proc getTime*: float64 =
# #   wrapper.getTime()
# #     proc getTime*(): cdouble
# # cdouble* {.importc: "double", nodecl.} = float64
#   
# # template mathPerComponent(op: untyped): untyped =
# #   # TODO this is a good place for simd optimization
# # 
# #   proc op*[N,T](v,u: Vec[N,T]): Vec[N,T] {.inline.} =
# #     for ii in 0 ..< N:
# #       result.arr[ii] = op(v.arr[ii], u.arr[ii])
# # 
# #   proc op*[N,T](v: Vec[N,T]; val: T): Vec[N,T] {.inline.} =
# #     for ii in 0 ..< N:
# #       result.arr[ii] = op(v.arr[ii], val)
# # 
# #   proc op*[N,T](val: T; v: Vec[N,T]): Vec[N,T] {.inline.} =
# #     for ii in 0 ..< N:
# #       result.arr[ii] = op(val, v.arr[ii])
# # 
# # mathPerComponent(`+`)
# # mathPerComponent(`-`)
# # mathPerComponent(`/`)
# # mathPerComponent(`*`)
# # mathPerComponent(`div`)
# # mathPerComponent(`mod`)
# 
#     # let angle: GLfloat_t = glfwGetTime()
#     let angle: GLfloat_t = glfwGetTime()
#     # let angle: GLfloat_t = 100.0'f32
#     let
#       # khronos_float_t_587203190 = cfloat
#       # khronos_float_t_587203191 =? khronos_float_t
#       # GLfloat_t_587203224 = khronos_float_t_587203191
#       # GLfloat_t* = GLfloat_t_587203224
#       a = angle
#       c = cos(a)
#       s = sin(a)
#     var
#       # ok
#       # axis0: Vec[3,GLfloat_t] = normal * (GLfloat_t(1) / normal.length)
#       axis0 = normal * (GLfloat_t(1) / normal.length)
#       # fails
#       # v * (T(1) / v.length)
#       axis = normalize[3,GLfloat_t](normal)
#       # ok 
#       temp0  = GLfloat_t(1 - c) * axis
#       # fails
#       temp  = (1 - c) * axis
#       # ok
#       tempNo  = GLfloat_t(1 - c) * axis
#       Rotate = mat4[GLfloat_t](0)
#     # let t = m.rotate(angle, normal)
#     # m = m.rotate(angle, normal)
#     var p = ortho[GLfloat_t](-ratio, ratio, -1.0, 1.0, 1.0, -1.0)
#     # var mvp = p * m
# # 
# #     glUseProgram(program)
# #     glUniformMatrix4fv(GLint_t(mvpLocation), 1, GlFALSE, cast[ptr GLfloat_t](mvp.caddr));
# #     glBindVertexArray(vertexArray)
# #     glDrawArrays(GL_TRIANGLES, 0, 3)
# 
#     glfwSwapBuffers(window)
#     glfwPollEvents()
# 
#   echo "Destroying window"
#   glfwDestroyWindow(window)
#  
#   echo "Terminating application"
#   glfwTerminate()
#   quit(EXIT_SUCCESS)

# nimble run --verbose tutorial_glfw3/minimal
main()

