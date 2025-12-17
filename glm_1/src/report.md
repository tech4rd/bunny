# Issues

1. Nim compiles the `minimal.nim` source, but C compilation fails. It complains of an incompatible type used in a function call. Tested on For nim versions 2.2.4 and 2.2.6.

Error message (version 2.2.6):

```shell
hmf@gandalf:/home/hmf_x/VSCodeProjects/bunny/glm_1$ nimble run --verbose minimal src/minimal
      Info: Package cache path /home/hmf/.nimble/pkgcache
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been loaded.
     Info:  Dependency on nim@>= 0.17.2 already satisfied
     Info:  Dependency on nim@>= 2.2.6 already satisfied
     Info:  Dependency on glm@any version already satisfied
    Reading official package list
    Reading official package list
   Building funim_glfw/minimal using c backend
      Info: compiling nim package using /home/hmf/.nimble/bin/nim
  Executing /home/hmf/.nimble/bin/nim c --colors:on --noNimblePath -d:NimblePkgVersion=0.1.0 --path:/home/hmf/.nimble/pkgs2/glm-1.1.1-4f488f67e5a3c45d3483e1d60a8f52acc8453a8a -o:/home/hmf_x/VSCodeProjects/bunny/glm_1/bin/minimal /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim
 Nim Output Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/nim.cfg' [Conf]
        ... Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/config.nims' [Conf]
        ... Hint: used config file '/home/hmf_x/VSCodeProjects/bunny/glm_1/config.nims' [Conf]
        ... ..........................................................................................................................
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(115, 5) Hint: 's' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(120, 5) Hint: 'axis0' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(125, 5) Hint: 'temp0' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(127, 5) Hint: 'temp' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(129, 5) Hint: 'tempNo' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(85, 3) Hint: 'GLclampf_t_587203226' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(97, 3) Hint: 'GLfloat_t_587203225' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(7, 12) Warning: imported and not used: 'strformat' [UnusedImport]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(8, 12) Warning: imported and not used: 'os' [UnusedImport]
        ... CC: minimal.nim
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c: In function ‘main__minimal_u10’:
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:223:58: error: incompatible type for argument 1 of ‘normalize__minimal_u174’
        ...   223 |         nimln_(123);    axis_1 = normalize__minimal_u174(normal_1);
        ...       |                                                          ^~~~~~~~
        ...       |                                                          |
        ...       |                                                          tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:55:125: note: expected ‘tyObject_Vec__AvseuUl3X8j5fOAkWdfBnw’ but argument is of type ‘tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw’
        ...    55 | N_LIB_PRIVATE N_NIMCALL(tyObject_Vec__AvseuUl3X8j5fOAkWdfBnw, normalize__minimal_u174)(tyObject_Vec__AvseuUl3X8j5fOAkWdfBnw v_p0);
        ...       |                                                                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:227:84: error: incompatible type for argument 2 of ‘star___minimal_u483’
        ...   227 |         nimln_(127);    temp_1 = star___minimal_u483(((NF32)(1.0f) - (NF32)(c_1)), axis_1);
        ...       |                                                                                    ^~~~~~
        ...       |                                                                                    |
        ...       |                                                                                    tyObject_Vec__AvseuUl3X8j5fOAkWdfBnw
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:169:143: note: expected ‘tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw’ but argument is of type ‘tyObject_Vec__AvseuUl3X8j5fOAkWdfBnw’
        ...   169 | static N_INLINE(tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw, star___minimal_u483)(NF32 valX60gensym4__p0, tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw vX60gensym4__p1) {
        ...       |                                                                                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
        ... Error: execution of an external compiler program 'gcc -c  -w -fmax-errors=3 -fno-strict-aliasing -pthread   -I/home/hmf/.choosenim/toolchains/nim-2.2.6/lib -I/home/hmf_x/VSCodeProjects/bunny/glm_1/src -o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c.o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c' failed with exit code: 1
        ... 
nimble.nim(419)          buildFromDir

    Error:  Build failed for the package: funim_glfw
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been saved.
```

# Replicating

For nim version 2.2.6

1. Clone the repo
1. Change directory to the repository root
1. go the `glm_1` project:`$ cd ./glm_1`
1. Select a Nim version: `$ choosenim 2.2.4`
1. In case you are repeating the experiment do a `$ nimble --verbose clean`
1. Execute any of the following commands:
   ```shell
   $ nimble --verbose buildAll
   $ nimble run --verbose minimal src/minimal
   $ nimble --verbose runthis minimal
   ```

# Diagnosis

Nim code that causes the problem:

```nim
    axis = normalize[3,GLfloat_t](normal)
```

The equivalent code of the `normalize` function does not cause compilation errors:

```nim
    axis0 = normal * (GLfloat_t(1) / normal.length)
```

The following types are *"duplicated"*: 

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

# Nim-lang forum

1. [Error during C compilation with what seem like compatible types](https://forum.nim-lang.org/t/13561)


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

# Local Copy of Library

--path:"/home/hmf_x/VSCodeProjects/bunny/mglm"
--path:"/home/hmf/.nimble/pkgs2/glm-1.1.1-4f488f67e5a3c45d3483e1d60a8f52acc8453a8a"
--path:"/home/hmf_x/VSCodeProjects/bunny/glm-1.1.1-4f488f67e5a3c45d3483e1d60a8f52acc8453a8a"


    Reading official package list
   Building funim_glfw/minimal using c backend
      Info: compiling nim package using /home/hmf/.nimble/bin/nim
  Executing /home/hmf/.nimble/bin/nim c --colors:on --noNimblePath -d:NimblePkgVersion=0.1.0 --path:/home/hmf/.nimble/pkgs2/glm-1.1.1-4f488f67e5a3c45d3483e1d60a8f52acc8453a8a -o:/home/hmf_x/VSCodeProjects/bunny/glm_1/bin/minimal /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim
 Nim Output Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/nim.cfg' [Conf]
        ... Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/config.nims' [Conf]
        ... Hint: used config file '/home/hmf_x/VSCodeProjects/bunny/glm_1/config.nims' [Conf]
        ... ......................................................................
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(35, 1) Error: tabs are not allowed, use spaces instead
nimble.nim(419)          buildFromDir

    Error:  Build failed for the package: funim_glfw
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been saved.
hmf@gandalf:/home/hmf_x/VSCodeProjects/bunny/glm_1$ nimble run --verbose minimal src/minimal
      Info: Package cache path /home/hmf/.nimble/pkgcache
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been loaded.
     Info:  Dependency on nim@>= 0.17.2 already satisfied
     Info:  Dependency on nim@>= 2.2.4 already satisfied
     Info:  Dependency on glm@any version already satisfied
    Reading official package list
    Reading official package list
   Building funim_glfw/minimal using c backend
      Info: compiling nim package using /home/hmf/.nimble/bin/nim
  Executing /home/hmf/.nimble/bin/nim c --colors:on --noNimblePath -d:NimblePkgVersion=0.1.0 --path:/home/hmf/.nimble/pkgs2/glm-1.1.1-4f488f67e5a3c45d3483e1d60a8f52acc8453a8a -o:/home/hmf_x/VSCodeProjects/bunny/glm_1/bin/minimal /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim
 Nim Output Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/nim.cfg' [Conf]
        ... Hint: used config file '/home/hmf/.choosenim/toolchains/nim-2.2.6/config/config.nims' [Conf]
        ... Hint: used config file '/home/hmf_x/VSCodeProjects/bunny/glm_1/config.nims' [Conf]
        ... .................................................................................
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(27, 5) Hint: 'axis' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(29, 5) Hint: 'temp0' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(31, 5) Hint: 'temp' is declared but not used [XDeclaredButNotUsed]
        ... CC: glm/vec.nim
        ... CC: minimal.nim
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c: In function ‘main__minimal_u4’:
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:190:97: error: incompatible type for argument 2 of ‘star___minimal_u189’
        ...   190 |         nimln_(29);     temp0_1 = star___minimal_u189(((float) (((NF32)(1.0f) - (NF32)(c_1)))), axis0_1);
        ...       |                                                                                                 ^~~~~~~
        ...       |                                                                                                 |
        ...       |                                                                                                 tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:139:138: note: expected ‘tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA’ but argument is of type ‘tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw’
        ...   139 | static N_INLINE(tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA, star___minimal_u189)(float valX60gensym4__p0, tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA vX60gensym4__p1) {
        ...       |                                                                                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:192:96: error: incompatible type for argument 2 of ‘star___minimal_u189’
        ...   192 |         nimln_(31);     temp_1 = star___minimal_u189(((float) (((NF32)(1.0f) - (NF32)(c_1)))), axis0_1);
        ...       |                                                                                                ^~~~~~~
        ...       |                                                                                                |
        ...       |                                                                                                tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:139:138: note: expected ‘tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA’ but argument is of type ‘tyObject_Vec__HBlNJ9bBJt9ai9cILqwFgnLVw’
        ...   139 | static N_INLINE(tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA, star___minimal_u189)(float valX60gensym4__p0, tyObject_Vec__uE4sG1KwnhuKZgpYyQOdXA vX60gensym4__p1) {
        ...       |                                                                                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
        ... Error: execution of an external compiler program 'gcc -c  -w -fmax-errors=3 -fno-strict-aliasing -pthread   -I/home/hmf/.choosenim/toolchains/nim-2.2.6/lib -I/home/hmf_x/VSCodeProjects/bunny/glm_1/src -o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c.o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c' failed with exit code: 1
        ... 
nimble.nim(419)          buildFromDir

    Error:  Build failed for the package: funim_glfw
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been saved.
hmf@gandalf:/home/hmf_x/VSCodeProjects/bunny/glm_1$ 
 *  History restored 

hmf@gandalf:/home/hmf_x/VSCodeProjects/bunny/glm_1$ nimble --verbose clean
      Info: Package cache path /home/hmf/.nimble/pkgcache
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been loaded.
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been saved.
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
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(27, 5) Hint: 'axis' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(29, 5) Hint: 'temp0' is declared but not used [XDeclaredButNotUsed]
        ... /home/hmf_x/VSCodeProjects/bunny/glm_1/src/minimal.nim(31, 5) Hint: 'temp' is declared but not used [XDeclaredButNotUsed]
        ... CC: glm/vec.nim
        ... CC: minimal.nim
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c: In function ‘main__minimal_u4’:
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:190:97: error: incompatible type for argument 2 of ‘star___minimal_u189’
        ...   190 |         nimln_(29);     temp0_1 = star___minimal_u189(((float) (((NF32)(1.0f) - (NF32)(c_1)))), axis0_1);
        ...       |                                                                                                 ^~~~~~~
        ...       |                                                                                                 |
        ...       |                                                                                                 tyObject_Vec__ezEykWgg9aGpVUKcO9bQeLXA
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:139:138: note: expected ‘tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ’ but argument is of type ‘tyObject_Vec__ezEykWgg9aGpVUKcO9bQeLXA’
        ...   139 | static N_INLINE(tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ, star___minimal_u189)(float valX60gensym4__p0, tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ vX60gensym4__p1) {
        ...       |                                                                                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:192:96: error: incompatible type for argument 2 of ‘star___minimal_u189’
        ...   192 |         nimln_(31);     temp_1 = star___minimal_u189(((float) (((NF32)(1.0f) - (NF32)(c_1)))), axis0_1);
        ...       |                                                                                                ^~~~~~~
        ...       |                                                                                                |
        ...       |                                                                                                tyObject_Vec__ezEykWgg9aGpVUKcO9bQeLXA
        ... /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c:139:138: note: expected ‘tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ’ but argument is of type ‘tyObject_Vec__ezEykWgg9aGpVUKcO9bQeLXA’
        ...   139 | static N_INLINE(tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ, star___minimal_u189)(float valX60gensym4__p0, tyObject_Vec__TesKHhHuw8IJPIMqgJoZuQ vX60gensym4__p1) {
        ...       |                                                                                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
        ... Error: execution of an external compiler program 'gcc -c  -w -fmax-errors=3 -fno-strict-aliasing -pthread   -I/home/hmf/.choosenim/toolchains/nim-2.2.6/lib -I/home/hmf_x/VSCodeProjects/bunny/glm_1/src -o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c.o /home/hmf/.cache/nim/minimal_d/@mminimal.nim.c' failed with exit code: 1
        ... 
nimble.nim(419)          buildFromDir

    Error:  Build failed for the package: funim_glfw
     Info:  Nimble data file "/home/hmf/.nimble/nimbledata2.json" has been saved.
hmf@gandalf:/home/hmf_x/VSCodeProjects/bunny/glm_1$ 