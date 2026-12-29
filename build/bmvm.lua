project "bmvm"
   kind "StaticLib"
   language "C"
   targetdir "../out/%{cfg.buildcfg}"

   files {
      "../bmvm/vm/*.c", "../bmvm/vm/*.h",
      "../bmvm/asm/*.c", "../bmvm/asm/*.h",
   }
   removefiles {
      "../bmvm/vm/*-main.c", "../bmvm/vm/main.c",
      "../bmvm/asm/*-main.c", "../bmvm/asm/main.c",
   }
   includedirs {
      "../bmvm/vm", "../bmvm/asm",
   }
   defines { "_CRT_SECURE_NO_WARNINGS" }

project "bmasm"
   kind "ConsoleApp"
   language "C"
   targetdir "../out/%{cfg.buildcfg}"

   dependson { "bmvm" }
   links { "bmvm" }

   files {
      "../bmvm/asm/asm-main.c",
   }
   includedirs {
      "../bmvm/vm",
   }
   defines { "_CRT_SECURE_NO_WARNINGS" }
