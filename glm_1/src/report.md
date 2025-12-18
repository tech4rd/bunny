<!-- cSpell: ignore choosenim -->
# Issues

1. Nim compiles the `minimal.nim` source, but C compilation fails. It complains of an incompatible type used in a function call. Tested on Nim versions 2.2.4 and 2.2.6 with both the GCC and LLVM's Clang.

Error message (version 2.2.6):

<!-- cSpell: disable -->
```shell
      Info: Package cache path /home/hmf/.nimble/pkgcache
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been loaded.
     Info:  Dependency on nim@>= 0.17.2 already satisfied
     Info:  Dependency on nim@>= 2.2.4 already satisfied
     Info:  Dependency on glm@>= 1.1.1 already satisfied
    Reading official package list
    Reading official package list
   Building funim_glfw/minimal using c backend
      Info: compiling nim package using /home/hmf/.nimble/bin/nim
  Executing /home/hmf/.nimble/bin/nim c --colors:off --noNimblePath -d:NimblePkgVersion=0.1.0 --path:/home/hmf/.nimble/pkgs2/glm-1.1.1-4f488f67e5a3c45d3483e1d60a8f52acc8453a8a --colors:off -o:/home/hmf_x/VSCodeProjects/bunny/glm_1/bin/minimal /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim
 Nim Output Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/nim.cfg' [Conf]
        ... Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/config.nims' [Conf]
        ... Hint: used config file '/home/hmf_x/VSCodeProjects/bunny/glm_1/config.nims' [Conf]
        ... .................................................................................
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(26, 5) Hint: 'temp0' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(28, 5) Hint: 'temp' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(29, 5) Hint: 'temp1' is declared but not used [XDeclaredButNotUsed]
        ... CC: minimal.nim
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c: In function ‘main__minimal_u4’:
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:230:58: error: incompatible type for argument 1 of ‘normalize__minimal_u212’
        ...   230 |         nimln_(23);     axis_1 = normalize__minimal_u212(normal_1);
        ...       |                                                          ^~~~~~~~
        ...       |                                                          |
        ...       |                                                          tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:55:125: note: expected ‘tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA’ but argument is of type ‘tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw’
        ...    55 | N_LIB_PRIVATE N_NIMCALL(tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA, normalize__minimal_u212)(tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA v_p0);
        ...       |                                                                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:234:96: error: incompatible type for argument 2 of ‘star___minimal_u458’
        ...   234 |         nimln_(28);     temp_1 = star___minimal_u458(((float) (((NF32)(1.0f) - (NF32)(c_1)))), axis0_1);
        ...       |                                                                                                ^~~~~~~
        ...       |                                                                                                |
        ...       |                                                                                                tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:150:138: note: expected ‘tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA’ but argument is of type ‘tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw’
        ...   150 | static N_INLINE(tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA, star___minimal_u458)(float valX60gensym4__p0, tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA vX60gensym4__p1) {
        ...       |                                                                                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
        ... Error: execution of an external compiler program 'gcc -c  -w -fmax-errors=3 -fno-strict-aliasing -pthread   -I/home/hmf/.choosenim/toolchains/nim-2.2.6/lib -I/home/hmf_x/VSCodeProjects/bunny/glm_1/src -o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c.o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c' failed with exit code: 1
nimble.nim(419)          buildFromDir

    Error:  Build failed for the package: funim_glfw
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been saved.
```
<!-- cSpell: enable -->

# Replicating

For nim version 2.2.6

1. Clone the repo
1. Change directory to the repository root
1. go the `glm_1` project:`$ cd ./glm_1`
1. Select a Nim version: `$ choosenim 2.2.4`
1. In case you are repeating the experiment do a `$ nimble --verbose clean`
1. Execute any of the following commands:
   <!-- cSpell: disable -->
   ```shell
   $ nimble --verbose buildAll
   $ nimble run --verbose minimal src/minimal
   $ nimble --verbose runthis minimal
   ```
   <!-- cSpell: enable -->


# Diagnosis

Nim code that causes the problem:

<!-- cSpell: disable -->
```nim
    axis = normalize[3,GLfloat_t](normal)
```
<!-- cSpell: enable -->

The equivalent code of the `normalize` function does not cause compilation errors:

<!-- cSpell: disable -->
```nim
    axis0 = normal * (GLfloat_t(1) / normal.length)
```
<!-- cSpell: enable -->

The following types are *"duplicated"*: 

<!-- cSpell: disable -->
```C
typedef struct tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw;
typedef struct tyObject_Vec__AvseuUl3X8j5fOAkWdfBnw tyObject_Vec__AvseuUl3X8j5fOAkWdfBnw;
typedef NF32 tyArray__mXNbtvWKAiZn9bWV4uCjiKg[3];
struct tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw {
	tyArray__mXNbtvWKAiZn9bWV4uCjiKg arr;
};
typedef float tyArray__afB24Od9aXHKlr1GPk8V1yQ[3];
struct tyObject_Vec__AvseuUl3X8j5fOAkWdfBnw {
	tyArray__afB24Od9aXHKlr1GPk8V1yQ arr;
};
```
<!-- cSpell: enable -->

The typing errors above should occur. The creation of two C types for the same Nim type seems to point to a Nim transpiler error. 

# Experiment with Local Copy of Library

The next step in diagnosing this issue was to try and replicate the error with minimum code of the `glm` library itself. To do that the `glm`package was copied as is from the Nim cache to a folder of the saem name in this repository. 

In the [`nimble.paths`](../nimble.paths) replace the old path with (in my case):

<!-- cSpell: disable -->
```shell
--path:"/home/hmf/.nimble/pkgs2/glm-1.1.1-4f488f67e5a3c45d3483e1d60a8f52acc8453a8a"
```
<!-- cSpell: enable -->

with (in my case):

<!-- cSpell: disable -->
```shell
--path:"/home/hmf_x/VSCodeProjects/bunny/glm-1.1.1-4f488f67e5a3c45d3483e1d60a8f52acc8453a8a"
```
<!-- cSpell: enable -->

In the [funim_glfw.nimble](../funim_glfw.nimble) comment the following line:


<!-- cSpell: disable -->
```shell
requires "glm >= 1.1.1"
```
<!-- cSpell: enable -->


Run the `clean` and `run` commands as described above. One would expect the same error as in the first case, but the result was:

<!-- cSpell: disable -->
```shell
hmf@gandalf:/home/hmf_x/VSCodeProjects/bunny/glm_1$ nimble run --verbose minimal src/minimal
      Info: Package cache path /home/hmf/.nimble/pkgcache
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been loaded.
     Info:  Dependency on nim@>= 2.2.4 already satisfied
    Reading official package list
   Building funim_glfw/minimal using c backend
      Info: compiling nim package using /home/hmf/.nimble/bin/nim
  Executing /home/hmf/.nimble/bin/nim c --colors:on --noNimblePath -d:NimblePkgVersion=0.1.0 -o:/home/hmf_x/VSCodeProjects/bunny/glm_1/bin/minimal /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim
 Nim Output Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/nim.cfg' [Conf]
        ... Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/config.nims' [Conf]
        ... Hint: used config file '/home/hmf_x/VSCodeProjects/bunny/glm_1/config.nims' [Conf]
        ... .................................................................................
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(26, 5) Hint: 'temp0' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(28, 5) Hint: 'temp' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(29, 5) Hint: 'temp1' is declared but not used [XDeclaredButNotUsed]
        ... CC: minimal.nim
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c: In function ‘main__minimal_u4’:
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:232:97: error: incompatible type for argument 2 of ‘star___minimal_u235’
        ...   232 |         nimln_(26);     temp0_1 = star___minimal_u235(((float) (((NF32)(1.0f) - (NF32)(c_1)))), axis_1);
        ...       |                                                                                                 ^~~~~~
        ...       |                                                                                                 |
        ...       |                                                                                                 tyObject_Vec__ezEykWgg9aGpVUKcO9bQeLXA
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:150:138: note: expected ‘tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ’ but argument is of type ‘tyObject_Vec__ezEykWgg9aGpVUKcO9bQeLXA’
        ...   150 | static N_INLINE(tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ, star___minimal_u235)(float valX60gensym4__p0, tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ vX60gensym4__p1) {
        ...       |                                                                                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:234:96: error: incompatible type for argument 2 of ‘star___minimal_u235’
        ...   234 |         nimln_(28);     temp_1 = star___minimal_u235(((float) (((NF32)(1.0f) - (NF32)(c_1)))), axis0_1);
        ...       |                                                                                                ^~~~~~~
        ...       |                                                                                                |
        ...       |                                                                                                tyObject_Vec__ezEykWgg9aGpVUKcO9bQeLXA
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:150:138: note: expected ‘tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ’ but argument is of type ‘tyObject_Vec__ezEykWgg9aGpVUKcO9bQeLXA’
        ...   150 | static N_INLINE(tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ, star___minimal_u235)(float valX60gensym4__p0, tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ vX60gensym4__p1) {
        ...       |                                                                                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
        ... Error: execution of an external compiler program 'gcc -c  -w -fmax-errors=3 -fno-strict-aliasing -pthread   -I/home/hmf/.choosenim/toolchains/nim-2.2.6/lib -I/home/hmf_x/VSCodeProjects/bunny/glm_1/src -o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c.o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c' failed with exit code: 1
        ... 
nimble.nim(419)          buildFromDir

    Error:  Build failed for the package: funim_glfw
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been saved.
```
<!-- cSpell: enable -->

Now the errors occur in the following 2 lines:

<!-- cSpell: disable -->
```nim
    temp0  = GLfloat_t(1 - c) * axis
...
    temp  = GLfloat_t(1 - c) * axis0
```
<!-- cSpell: enable -->

This is unexpected, because the code is the same and so is the compilation setup. Recall that in the previous test, the `normalize` call failed to compile. What is more interesting is that the following line compiles with no error:

<!-- cSpell: disable -->
```nim
    temp1  = (GLfloat_t(1) - GLfloat_t(c)) * axis0
```
<!-- cSpell: enable -->

I would have assumed that all of the above 3 lines are equivalent. In addition to this, the following line will **not** successfully compile in Nim: 

<!-- cSpell: disable -->
```nim
   temp2  = (GLfloat_t(1) - GLfloat_t(c)) * axis
```
<!-- cSpell: enable -->

# Nim-lang forum

1. [Error during C compilation with what seem like compatible types](https://forum.nim-lang.org/t/13561)

-----------------

# Notes 

```shell
$ choosenim versions
$ choosenim versions --installed
$ choosenim stable
$ choosenim 2.2.4
$ choosenim 2.2.6
$ choosenim show
$ choosenim update stable
```

----------------

<!-- cSpell: disable -->
```shell
```
<!-- cSpell: enable -->


<!-- cSpell: disable -->
```nim
```
<!-- cSpell: enable -->


<!-- cSpell: disable -->
```shell
```
<!-- cSpell: enable -->


<!-- cSpell: disable -->
```nim
```
<!-- cSpell: enable -->

