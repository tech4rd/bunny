import glm

type
  GLfloat_t_587203224 = cfloat

type
  GLfloat_t* = GLfloat_t_587203224

proc main() =
  let
    # normal: Vec[3,GLfloat_t] = Vec[3, GLfloat_t](arr: [0.0'f32, 0.0'f32, 1.0'f32])
    # normal = Vec[3, GLfloat_t](arr: [0.0, 0.0, 1.0])
    normal = vec3[GLfloat_t](0.0, 0.0, 1.0)
    angle: GLfloat_t = 100.0
    c: GLfloat_t = cos(angle)

  var
    # ok
    # axis0: Vec[3,GLfloat_t] = normal * (GLfloat_t(1) / normal.length)
    axis0 = normal * (GLfloat_t(1) / normal.length)
    # fails 
    # v * (T(1) / v.length)
    axis = normalize[3,GLfloat_t](normal)
    # axis = normalize(normal)
    # ok 
    temp0  = GLfloat_t(1 - c) * axis
    # fails
    temp  = GLfloat_t(1 - c) * axis0
    temp1  = (GLfloat_t(1) - GLfloat_t(c)) * axis0
    # fails in Nim
    # temp2  = (GLfloat_t(1) - GLfloat_t(c)) * axis
    # ok
    # tempNo  = (1 - c) * axis0


# nimble run --verbose minimal src/minimal
main()

