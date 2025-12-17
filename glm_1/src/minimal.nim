import glm


type
  khronos_float_t_587203190 = cfloat

  GLfloat_t_587203224 = khronos_float_t_587203190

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

