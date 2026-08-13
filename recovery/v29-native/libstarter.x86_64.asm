
/tmp/storage-isolation-native.lc6t7K/libstarter.so:     file format elf64-x86-64


Disassembly of section .text:

0000000000000e60 <.text>:
     e60:	xor    ebp,ebp
     e62:	mov    rdi,rsp
     e65:	and    rsp,0xfffffffffffffff0
     e69:	call   e70 <__libc_init@plt-0x1a60>
     e6e:	xchg   ax,ax
     e70:	sub    rsp,0x18
     e74:	lea    rax,[rip+0x2c45]        # 3ac0 <__vsnprintf_chk@plt+0x1010>
     e7b:	mov    QWORD PTR [rsp],rax
     e7f:	lea    rax,[rip+0x2c4a]        # 3ad0 <__vsnprintf_chk@plt+0x1020>
     e86:	mov    QWORD PTR [rsp+0x8],rax
     e8b:	lea    rax,[rip+0x2cf6]        # 3b88 <__vsnprintf_chk@plt+0x10d8>
     e92:	mov    QWORD PTR [rsp+0x10],rax
     e97:	lea    rdx,[rip+0x4d2]        # 1370 <__libc_init@plt-0x1560>
     e9e:	mov    rcx,rsp
     ea1:	xor    esi,esi
     ea3:	call   28d0 <__libc_init@plt>
     ea8:	nop    DWORD PTR [rax+rax*1+0x0]
     eb0:	test   rdi,rdi
     eb3:	je     eb7 <__libc_init@plt-0x1a19>
     eb5:	jmp    rdi
     eb7:	ret
     eb8:	nop    DWORD PTR [rax+rax*1+0x0]
     ec0:	mov    rsi,rdi
     ec3:	lea    rdi,[rip+0xffffffffffffffe6]        # eb0 <__libc_init@plt-0x1a20>
     eca:	lea    rdx,[rip+0x4197]        # 5068 <__vsnprintf_chk@plt+0x25b8>
     ed1:	jmp    28e0 <__cxa_atexit@plt>
     ed6:	cs nop WORD PTR [rax+rax*1+0x0]
     ee0:	lea    rcx,[rip+0x4181]        # 5068 <__vsnprintf_chk@plt+0x25b8>
     ee7:	jmp    28f0 <__register_atfork@plt>
     eec:	int3
     eed:	int3
     eee:	int3
     eef:	int3
     ef0:	movaps xmm0,XMMWORD PTR [rip+0x40f9]        # 4ff0 <__vsnprintf_chk@plt+0x2540>
     ef7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffffe82]        # d80 <__libc_init@plt-0x1b50>
     efe:	movaps XMMWORD PTR [rip+0x40eb],xmm0        # 4ff0 <__vsnprintf_chk@plt+0x2540>
     f05:	xor    BYTE PTR [rip+0x40f4],0xf1        # 5000 <__vsnprintf_chk@plt+0x2550>
     f0c:	xor    BYTE PTR [rip+0x40ee],0xf1        # 5001 <__vsnprintf_chk@plt+0x2551>
     f13:	xor    BYTE PTR [rip+0x40e8],0xf1        # 5002 <__vsnprintf_chk@plt+0x2552>
     f1a:	xor    BYTE PTR [rip+0x40e2],0xf1        # 5003 <__vsnprintf_chk@plt+0x2553>
     f21:	xor    BYTE PTR [rip+0x40dc],0xf1        # 5004 <__vsnprintf_chk@plt+0x2554>
     f28:	xor    BYTE PTR [rip+0x40d6],0xf1        # 5005 <__vsnprintf_chk@plt+0x2555>
     f2f:	xor    BYTE PTR [rip+0x40d0],0xf1        # 5006 <__vsnprintf_chk@plt+0x2556>
     f36:	ret
     f37:	int3
     f38:	int3
     f39:	int3
     f3a:	int3
     f3b:	int3
     f3c:	int3
     f3d:	int3
     f3e:	int3
     f3f:	int3
     f40:	movaps xmm0,XMMWORD PTR [rip+0x4089]        # 4fd0 <__vsnprintf_chk@plt+0x2520>
     f47:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffffdc2]        # d10 <__libc_init@plt-0x1bc0>
     f4e:	movaps XMMWORD PTR [rip+0x407b],xmm0        # 4fd0 <__vsnprintf_chk@plt+0x2520>
     f55:	xor    BYTE PTR [rip+0x4084],0x30        # 4fe0 <__vsnprintf_chk@plt+0x2530>
     f5c:	xor    BYTE PTR [rip+0x407e],0x30        # 4fe1 <__vsnprintf_chk@plt+0x2531>
     f63:	xor    BYTE PTR [rip+0x4078],0x30        # 4fe2 <__vsnprintf_chk@plt+0x2532>
     f6a:	ret
     f6b:	int3
     f6c:	int3
     f6d:	int3
     f6e:	int3
     f6f:	int3
     f70:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffffde9]        # d60 <__libc_init@plt-0x1b70>
     f77:	movaps xmm1,XMMWORD PTR [rip+0x4022]        # 4fa0 <__vsnprintf_chk@plt+0x24f0>
     f7e:	xorps  xmm1,xmm0
     f81:	movaps XMMWORD PTR [rip+0x4018],xmm1        # 4fa0 <__vsnprintf_chk@plt+0x24f0>
     f88:	xorps  xmm0,XMMWORD PTR [rip+0x4021]        # 4fb0 <__vsnprintf_chk@plt+0x2500>
     f8f:	movaps XMMWORD PTR [rip+0x401a],xmm0        # 4fb0 <__vsnprintf_chk@plt+0x2500>
     f96:	xor    BYTE PTR [rip+0x4023],0xaa        # 4fc0 <__vsnprintf_chk@plt+0x2510>
     f9d:	xor    BYTE PTR [rip+0x401d],0xaa        # 4fc1 <__vsnprintf_chk@plt+0x2511>
     fa4:	xor    BYTE PTR [rip+0x4017],0xaa        # 4fc2 <__vsnprintf_chk@plt+0x2512>
     fab:	xor    BYTE PTR [rip+0x4011],0xaa        # 4fc3 <__vsnprintf_chk@plt+0x2513>
     fb2:	xor    BYTE PTR [rip+0x400b],0xaa        # 4fc4 <__vsnprintf_chk@plt+0x2514>
     fb9:	xor    BYTE PTR [rip+0x4005],0xaa        # 4fc5 <__vsnprintf_chk@plt+0x2515>
     fc0:	ret
     fc1:	int3
     fc2:	int3
     fc3:	int3
     fc4:	int3
     fc5:	int3
     fc6:	int3
     fc7:	int3
     fc8:	int3
     fc9:	int3
     fca:	int3
     fcb:	int3
     fcc:	int3
     fcd:	int3
     fce:	int3
     fcf:	int3
     fd0:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffffdb9]        # d90 <__libc_init@plt-0x1b40>
     fd7:	movaps xmm1,XMMWORD PTR [rip+0x3f92]        # 4f70 <__vsnprintf_chk@plt+0x24c0>
     fde:	xorps  xmm1,xmm0
     fe1:	movaps XMMWORD PTR [rip+0x3f88],xmm1        # 4f70 <__vsnprintf_chk@plt+0x24c0>
     fe8:	xorps  xmm0,XMMWORD PTR [rip+0x3f91]        # 4f80 <__vsnprintf_chk@plt+0x24d0>
     fef:	movaps XMMWORD PTR [rip+0x3f8a],xmm0        # 4f80 <__vsnprintf_chk@plt+0x24d0>
     ff6:	xor    BYTE PTR [rip+0x3f93],0xb1        # 4f90 <__vsnprintf_chk@plt+0x24e0>
     ffd:	ret
     ffe:	int3
     fff:	int3
    1000:	xor    BYTE PTR [rip+0x3f5c],0x35        # 4f63 <__vsnprintf_chk@plt+0x24b3>
    1007:	xor    BYTE PTR [rip+0x3f56],0x35        # 4f64 <__vsnprintf_chk@plt+0x24b4>
    100e:	xor    BYTE PTR [rip+0x3f50],0x35        # 4f65 <__vsnprintf_chk@plt+0x24b5>
    1015:	xor    BYTE PTR [rip+0x3f4a],0x35        # 4f66 <__vsnprintf_chk@plt+0x24b6>
    101c:	xor    BYTE PTR [rip+0x3f44],0x35        # 4f67 <__vsnprintf_chk@plt+0x24b7>
    1023:	xor    BYTE PTR [rip+0x3f3e],0x35        # 4f68 <__vsnprintf_chk@plt+0x24b8>
    102a:	ret
    102b:	int3
    102c:	int3
    102d:	int3
    102e:	int3
    102f:	int3
    1030:	xor    BYTE PTR [rip+0x3f22],0xaa        # 4f59 <__vsnprintf_chk@plt+0x24a9>
    1037:	xor    BYTE PTR [rip+0x3f1c],0xaa        # 4f5a <__vsnprintf_chk@plt+0x24aa>
    103e:	xor    BYTE PTR [rip+0x3f16],0xaa        # 4f5b <__vsnprintf_chk@plt+0x24ab>
    1045:	xor    BYTE PTR [rip+0x3f10],0xaa        # 4f5c <__vsnprintf_chk@plt+0x24ac>
    104c:	xor    BYTE PTR [rip+0x3f0a],0xaa        # 4f5d <__vsnprintf_chk@plt+0x24ad>
    1053:	xor    BYTE PTR [rip+0x3f04],0xaa        # 4f5e <__vsnprintf_chk@plt+0x24ae>
    105a:	xor    BYTE PTR [rip+0x3efe],0xaa        # 4f5f <__vsnprintf_chk@plt+0x24af>
    1061:	xor    BYTE PTR [rip+0x3ef8],0xaa        # 4f60 <__vsnprintf_chk@plt+0x24b0>
    1068:	xor    BYTE PTR [rip+0x3ef2],0xaa        # 4f61 <__vsnprintf_chk@plt+0x24b1>
    106f:	xor    BYTE PTR [rip+0x3eec],0xaa        # 4f62 <__vsnprintf_chk@plt+0x24b2>
    1076:	ret
    1077:	int3
    1078:	int3
    1079:	int3
    107a:	int3
    107b:	int3
    107c:	int3
    107d:	int3
    107e:	int3
    107f:	int3
    1080:	xor    BYTE PTR [rip+0x3ec9],0x4a        # 4f50 <__vsnprintf_chk@plt+0x24a0>
    1087:	xor    BYTE PTR [rip+0x3ec3],0x4a        # 4f51 <__vsnprintf_chk@plt+0x24a1>
    108e:	xor    BYTE PTR [rip+0x3ebd],0x4a        # 4f52 <__vsnprintf_chk@plt+0x24a2>
    1095:	xor    BYTE PTR [rip+0x3eb7],0x4a        # 4f53 <__vsnprintf_chk@plt+0x24a3>
    109c:	xor    BYTE PTR [rip+0x3eb1],0x4a        # 4f54 <__vsnprintf_chk@plt+0x24a4>
    10a3:	xor    BYTE PTR [rip+0x3eab],0x4a        # 4f55 <__vsnprintf_chk@plt+0x24a5>
    10aa:	xor    BYTE PTR [rip+0x3ea5],0x4a        # 4f56 <__vsnprintf_chk@plt+0x24a6>
    10b1:	xor    BYTE PTR [rip+0x3e9f],0x4a        # 4f57 <__vsnprintf_chk@plt+0x24a7>
    10b8:	xor    BYTE PTR [rip+0x3e99],0x4a        # 4f58 <__vsnprintf_chk@plt+0x24a8>
    10bf:	ret
    10c0:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffffc59]        # d20 <__libc_init@plt-0x1bb0>
    10c7:	movaps xmm1,XMMWORD PTR [rip+0x3e62]        # 4f30 <__vsnprintf_chk@plt+0x2480>
    10ce:	xorps  xmm1,xmm0
    10d1:	movaps XMMWORD PTR [rip+0x3e58],xmm1        # 4f30 <__vsnprintf_chk@plt+0x2480>
    10d8:	xorps  xmm0,XMMWORD PTR [rip+0x3e61]        # 4f40 <__vsnprintf_chk@plt+0x2490>
    10df:	movaps XMMWORD PTR [rip+0x3e5a],xmm0        # 4f40 <__vsnprintf_chk@plt+0x2490>
    10e6:	ret
    10e7:	int3
    10e8:	int3
    10e9:	int3
    10ea:	int3
    10eb:	int3
    10ec:	int3
    10ed:	int3
    10ee:	int3
    10ef:	int3
    10f0:	movaps xmm0,XMMWORD PTR [rip+0x3e19]        # 4f10 <__vsnprintf_chk@plt+0x2460>
    10f7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffffc32]        # d30 <__libc_init@plt-0x1ba0>
    10fe:	movaps XMMWORD PTR [rip+0x3e0b],xmm0        # 4f10 <__vsnprintf_chk@plt+0x2460>
    1105:	xor    BYTE PTR [rip+0x3e14],0x2b        # 4f20 <__vsnprintf_chk@plt+0x2470>
    110c:	xor    BYTE PTR [rip+0x3e0e],0x2b        # 4f21 <__vsnprintf_chk@plt+0x2471>
    1113:	xor    BYTE PTR [rip+0x3e08],0x2b        # 4f22 <__vsnprintf_chk@plt+0x2472>
    111a:	xor    BYTE PTR [rip+0x3e02],0x2b        # 4f23 <__vsnprintf_chk@plt+0x2473>
    1121:	xor    BYTE PTR [rip+0x3dfc],0x2b        # 4f24 <__vsnprintf_chk@plt+0x2474>
    1128:	xor    BYTE PTR [rip+0x3df6],0x2b        # 4f25 <__vsnprintf_chk@plt+0x2475>
    112f:	xor    BYTE PTR [rip+0x3df0],0x2b        # 4f26 <__vsnprintf_chk@plt+0x2476>
    1136:	ret
    1137:	int3
    1138:	int3
    1139:	int3
    113a:	int3
    113b:	int3
    113c:	int3
    113d:	int3
    113e:	int3
    113f:	int3
    1140:	xor    BYTE PTR [rip+0x3db0],0x17        # 4ef7 <__vsnprintf_chk@plt+0x2447>
    1147:	xor    BYTE PTR [rip+0x3daa],0x17        # 4ef8 <__vsnprintf_chk@plt+0x2448>
    114e:	xor    BYTE PTR [rip+0x3da4],0x17        # 4ef9 <__vsnprintf_chk@plt+0x2449>
    1155:	xor    BYTE PTR [rip+0x3d9e],0x17        # 4efa <__vsnprintf_chk@plt+0x244a>
    115c:	xor    BYTE PTR [rip+0x3d98],0x17        # 4efb <__vsnprintf_chk@plt+0x244b>
    1163:	xor    BYTE PTR [rip+0x3d92],0x17        # 4efc <__vsnprintf_chk@plt+0x244c>
    116a:	xor    BYTE PTR [rip+0x3d8c],0x17        # 4efd <__vsnprintf_chk@plt+0x244d>
    1171:	xor    BYTE PTR [rip+0x3d86],0x17        # 4efe <__vsnprintf_chk@plt+0x244e>
    1178:	xor    BYTE PTR [rip+0x3d80],0x17        # 4eff <__vsnprintf_chk@plt+0x244f>
    117f:	xor    BYTE PTR [rip+0x3d7a],0x17        # 4f00 <__vsnprintf_chk@plt+0x2450>
    1186:	xor    BYTE PTR [rip+0x3d74],0x17        # 4f01 <__vsnprintf_chk@plt+0x2451>
    118d:	ret
    118e:	int3
    118f:	int3
    1190:	xor    BYTE PTR [rip+0x3d5a],0x17        # 4ef1 <__vsnprintf_chk@plt+0x2441>
    1197:	xor    BYTE PTR [rip+0x3d54],0x17        # 4ef2 <__vsnprintf_chk@plt+0x2442>
    119e:	xor    BYTE PTR [rip+0x3d4e],0x17        # 4ef3 <__vsnprintf_chk@plt+0x2443>
    11a5:	xor    BYTE PTR [rip+0x3d48],0x17        # 4ef4 <__vsnprintf_chk@plt+0x2444>
    11ac:	xor    BYTE PTR [rip+0x3d42],0x17        # 4ef5 <__vsnprintf_chk@plt+0x2445>
    11b3:	xor    BYTE PTR [rip+0x3d3c],0x17        # 4ef6 <__vsnprintf_chk@plt+0x2446>
    11ba:	ret
    11bb:	int3
    11bc:	int3
    11bd:	int3
    11be:	int3
    11bf:	int3
    11c0:	xor    BYTE PTR [rip+0x3d21],0x4c        # 4ee8 <__vsnprintf_chk@plt+0x2438>
    11c7:	xor    BYTE PTR [rip+0x3d1b],0x4c        # 4ee9 <__vsnprintf_chk@plt+0x2439>
    11ce:	xor    BYTE PTR [rip+0x3d15],0x4c        # 4eea <__vsnprintf_chk@plt+0x243a>
    11d5:	xor    BYTE PTR [rip+0x3d0f],0x4c        # 4eeb <__vsnprintf_chk@plt+0x243b>
    11dc:	xor    BYTE PTR [rip+0x3d09],0x4c        # 4eec <__vsnprintf_chk@plt+0x243c>
    11e3:	xor    BYTE PTR [rip+0x3d03],0x4c        # 4eed <__vsnprintf_chk@plt+0x243d>
    11ea:	xor    BYTE PTR [rip+0x3cfd],0x4c        # 4eee <__vsnprintf_chk@plt+0x243e>
    11f1:	xor    BYTE PTR [rip+0x3cf7],0x4c        # 4eef <__vsnprintf_chk@plt+0x243f>
    11f8:	xor    BYTE PTR [rip+0x3cf1],0x4c        # 4ef0 <__vsnprintf_chk@plt+0x2440>
    11ff:	ret
    1200:	xor    BYTE PTR [rip+0x3cd3],0xb5        # 4eda <__vsnprintf_chk@plt+0x242a>
    1207:	xor    BYTE PTR [rip+0x3ccd],0xb5        # 4edb <__vsnprintf_chk@plt+0x242b>
    120e:	xor    BYTE PTR [rip+0x3cc7],0xb5        # 4edc <__vsnprintf_chk@plt+0x242c>
    1215:	xor    BYTE PTR [rip+0x3cc1],0xb5        # 4edd <__vsnprintf_chk@plt+0x242d>
    121c:	xor    BYTE PTR [rip+0x3cbb],0xb5        # 4ede <__vsnprintf_chk@plt+0x242e>
    1223:	xor    BYTE PTR [rip+0x3cb5],0xb5        # 4edf <__vsnprintf_chk@plt+0x242f>
    122a:	xor    BYTE PTR [rip+0x3caf],0xb5        # 4ee0 <__vsnprintf_chk@plt+0x2430>
    1231:	xor    BYTE PTR [rip+0x3ca9],0xb5        # 4ee1 <__vsnprintf_chk@plt+0x2431>
    1238:	xor    BYTE PTR [rip+0x3ca3],0xb5        # 4ee2 <__vsnprintf_chk@plt+0x2432>
    123f:	xor    BYTE PTR [rip+0x3c9d],0xb5        # 4ee3 <__vsnprintf_chk@plt+0x2433>
    1246:	xor    BYTE PTR [rip+0x3c97],0xb5        # 4ee4 <__vsnprintf_chk@plt+0x2434>
    124d:	xor    BYTE PTR [rip+0x3c91],0xb5        # 4ee5 <__vsnprintf_chk@plt+0x2435>
    1254:	xor    BYTE PTR [rip+0x3c8b],0xb5        # 4ee6 <__vsnprintf_chk@plt+0x2436>
    125b:	xor    BYTE PTR [rip+0x3c85],0xb5        # 4ee7 <__vsnprintf_chk@plt+0x2437>
    1262:	ret
    1263:	int3
    1264:	int3
    1265:	int3
    1266:	int3
    1267:	int3
    1268:	int3
    1269:	int3
    126a:	int3
    126b:	int3
    126c:	int3
    126d:	int3
    126e:	int3
    126f:	int3
    1270:	xor    BYTE PTR [rip+0x3c55],0x1e        # 4ecc <__vsnprintf_chk@plt+0x241c>
    1277:	xor    BYTE PTR [rip+0x3c4f],0x1e        # 4ecd <__vsnprintf_chk@plt+0x241d>
    127e:	xor    BYTE PTR [rip+0x3c49],0x1e        # 4ece <__vsnprintf_chk@plt+0x241e>
    1285:	xor    BYTE PTR [rip+0x3c43],0x1e        # 4ecf <__vsnprintf_chk@plt+0x241f>
    128c:	xor    BYTE PTR [rip+0x3c3d],0x1e        # 4ed0 <__vsnprintf_chk@plt+0x2420>
    1293:	xor    BYTE PTR [rip+0x3c37],0x1e        # 4ed1 <__vsnprintf_chk@plt+0x2421>
    129a:	xor    BYTE PTR [rip+0x3c31],0x1e        # 4ed2 <__vsnprintf_chk@plt+0x2422>
    12a1:	xor    BYTE PTR [rip+0x3c2b],0x1e        # 4ed3 <__vsnprintf_chk@plt+0x2423>
    12a8:	xor    BYTE PTR [rip+0x3c25],0x1e        # 4ed4 <__vsnprintf_chk@plt+0x2424>
    12af:	xor    BYTE PTR [rip+0x3c1f],0x1e        # 4ed5 <__vsnprintf_chk@plt+0x2425>
    12b6:	xor    BYTE PTR [rip+0x3c19],0x1e        # 4ed6 <__vsnprintf_chk@plt+0x2426>
    12bd:	xor    BYTE PTR [rip+0x3c13],0x1e        # 4ed7 <__vsnprintf_chk@plt+0x2427>
    12c4:	xor    BYTE PTR [rip+0x3c0d],0x1e        # 4ed8 <__vsnprintf_chk@plt+0x2428>
    12cb:	xor    BYTE PTR [rip+0x3c07],0x1e        # 4ed9 <__vsnprintf_chk@plt+0x2429>
    12d2:	ret
    12d3:	int3
    12d4:	int3
    12d5:	int3
    12d6:	int3
    12d7:	int3
    12d8:	int3
    12d9:	int3
    12da:	int3
    12db:	int3
    12dc:	int3
    12dd:	int3
    12de:	int3
    12df:	int3
    12e0:	movaps xmm0,XMMWORD PTR [rip+0x3bc9]        # 4eb0 <__vsnprintf_chk@plt+0x2400>
    12e7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffffa82]        # d70 <__libc_init@plt-0x1b60>
    12ee:	movaps XMMWORD PTR [rip+0x3bbb],xmm0        # 4eb0 <__vsnprintf_chk@plt+0x2400>
    12f5:	xor    BYTE PTR [rip+0x3bc4],0xfa        # 4ec0 <__vsnprintf_chk@plt+0x2410>
    12fc:	xor    BYTE PTR [rip+0x3bbe],0xfa        # 4ec1 <__vsnprintf_chk@plt+0x2411>
    1303:	xor    BYTE PTR [rip+0x3bb8],0xfa        # 4ec2 <__vsnprintf_chk@plt+0x2412>
    130a:	xor    BYTE PTR [rip+0x3bb2],0xfa        # 4ec3 <__vsnprintf_chk@plt+0x2413>
    1311:	xor    BYTE PTR [rip+0x3bac],0xfa        # 4ec4 <__vsnprintf_chk@plt+0x2414>
    1318:	xor    BYTE PTR [rip+0x3ba6],0xfa        # 4ec5 <__vsnprintf_chk@plt+0x2415>
    131f:	xor    BYTE PTR [rip+0x3ba0],0xfa        # 4ec6 <__vsnprintf_chk@plt+0x2416>
    1326:	xor    BYTE PTR [rip+0x3b9a],0xfa        # 4ec7 <__vsnprintf_chk@plt+0x2417>
    132d:	xor    BYTE PTR [rip+0x3b94],0xfa        # 4ec8 <__vsnprintf_chk@plt+0x2418>
    1334:	xor    BYTE PTR [rip+0x3b8e],0xfa        # 4ec9 <__vsnprintf_chk@plt+0x2419>
    133b:	xor    BYTE PTR [rip+0x3b88],0xfa        # 4eca <__vsnprintf_chk@plt+0x241a>
    1342:	xor    BYTE PTR [rip+0x3b82],0xfa        # 4ecb <__vsnprintf_chk@plt+0x241b>
    1349:	ret
    134a:	int3
    134b:	int3
    134c:	int3
    134d:	int3
    134e:	int3
    134f:	int3
    1350:	movaps xmm0,XMMWORD PTR [rip+0x3b39]        # 4e90 <__vsnprintf_chk@plt+0x23e0>
    1357:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffff9e2]        # d40 <__libc_init@plt-0x1b90>
    135e:	movaps XMMWORD PTR [rip+0x3b2b],xmm0        # 4e90 <__vsnprintf_chk@plt+0x23e0>
    1365:	xor    BYTE PTR [rip+0x3b34],0xd6        # 4ea0 <__vsnprintf_chk@plt+0x23f0>
    136c:	ret
    136d:	int3
    136e:	int3
    136f:	int3
    1370:	push   rbp
    1371:	push   r15
    1373:	push   r14
    1375:	push   r13
    1377:	push   r12
    1379:	push   rbx
    137a:	sub    rsp,0x20e8
    1381:	xor    edi,edi
    1383:	xor    esi,esi
    1385:	call   2900 <daemon@plt>
    138a:	cmp    DWORD PTR [rip+0x3cdf],0x0        # 5070 <__vsnprintf_chk@plt+0x25c0>
    1391:	sete   BYTE PTR [rsp+0x9]
    1396:	mov    eax,0x463ae3d7
    139b:	jmp    13b5 <__libc_init@plt-0x151b>
    139d:	nop    DWORD PTR [rax]
    13a0:	mov    rax,QWORD PTR [rsp+0x90]
    13a8:	mov    eax,0xaba368e5
    13ad:	mov    DWORD PTR [rsp+0x64],0x0
    13b5:	cs nop WORD PTR [rax+rax*1+0x0]
    13bf:	nop
    13c0:	cmp    eax,0x24bcb826
    13c5:	jle    14c0 <__libc_init@plt-0x1410>
    13cb:	cmp    eax,0x463ae3d6
    13d0:	jg     1500 <__libc_init@plt-0x13d0>
    13d6:	cmp    eax,0x2ebd73cc
    13db:	je     13a0 <__libc_init@plt-0x1530>
    13dd:	cmp    eax,0x3d07e089
    13e2:	jne    1b24 <__libc_init@plt-0xdac>
    13e8:	lea    rcx,[rsp+0xe0]
    13f0:	mov    QWORD PTR [rsp+0xd0],rcx
    13f8:	mov    rax,QWORD PTR [rsp+0xd0]
    1400:	mov    DWORD PTR [rip+0x3c66],0x1        # 5070 <__vsnprintf_chk@plt+0x25c0>
    140a:	mov    QWORD PTR [rsp+0x80],rcx
    1412:	mov    rbx,QWORD PTR [rsp+0x80]
    141a:	mov    BYTE PTR [rsp+0x18],0x0
    141f:	mov    ecx,0x2ed5b786
    1424:	cs nop WORD PTR [rax+rax*1+0x0]
    142e:	xchg   ax,ax
    1430:	cmp    ecx,0x266ff29c
    1436:	jg     1460 <__libc_init@plt-0x1470>
    1438:	cmp    ecx,0xfe9a69c4
    143e:	je     1490 <__libc_init@plt-0x1440>
    1440:	cmp    ecx,0x75cfb6f
    1446:	je     1497 <__libc_init@plt-0x1439>
    1448:	cmp    ecx,0x1c671e20
    144e:	jne    1430 <__libc_init@plt-0x14a0>
    1450:	mov    ecx,0x2e79a88c
    1455:	jmp    1430 <__libc_init@plt-0x14a0>
    1457:	nop    WORD PTR [rax+rax*1+0x0]
    1460:	cmp    ecx,0x266ff29d
    1466:	je     155a <__libc_init@plt-0x1376>
    146c:	cmp    ecx,0x2e79a88c
    1472:	je     149e <__libc_init@plt-0x1432>
    1474:	cmp    ecx,0x2ed5b786
    147a:	jne    1430 <__libc_init@plt-0x14a0>
    147c:	cmp    BYTE PTR [rsp+0x18],0x0
    1481:	mov    ecx,0x75cfb6f
    1486:	mov    edx,0x1c671e20
    148b:	cmovne ecx,edx
    148e:	jmp    1430 <__libc_init@plt-0x14a0>
    1490:	mov    ecx,0x1c671e20
    1495:	jmp    1430 <__libc_init@plt-0x14a0>
    1497:	mov    ecx,0xfe9a69c4
    149c:	jmp    1430 <__libc_init@plt-0x14a0>
    149e:	mov    edx,0x1000
    14a3:	lea    rdi,[rip+0x3bac]        # 5056 <__vsnprintf_chk@plt+0x25a6>
    14aa:	mov    rsi,rbx
    14ad:	call   2910 <readlink@plt>
    14b2:	mov    ecx,0x266ff29d
    14b7:	jmp    1430 <__libc_init@plt-0x14a0>
    14bc:	nop    DWORD PTR [rax+0x0]
    14c0:	cmp    eax,0xc4c14093
    14c5:	jg     1530 <__libc_init@plt-0x13a0>
    14c7:	cmp    eax,0xaba368e5
    14cc:	je     157d <__libc_init@plt-0x1353>
    14d2:	cmp    eax,0xbcedf2b5
    14d7:	jne    13c0 <__libc_init@plt-0x1510>
    14dd:	mov    DWORD PTR [rip+0x3b89],0x2        # 5070 <__vsnprintf_chk@plt+0x25c0>
    14e7:	mov    eax,0x2ebd73cc
    14ec:	jmp    13c0 <__libc_init@plt-0x1510>
    14f1:	cs nop WORD PTR [rax+rax*1+0x0]
    14fb:	nop    DWORD PTR [rax+rax*1+0x0]
    1500:	cmp    eax,0x7ae00089
    1505:	je     15a7 <__libc_init@plt-0x1329>
    150b:	cmp    eax,0x463ae3d7
    1510:	jne    13c0 <__libc_init@plt-0x1510>
    1516:	cmp    BYTE PTR [rsp+0x9],0x0
    151b:	mov    eax,0xde82d02b
    1520:	mov    ecx,0x3d07e089
    1525:	cmovne eax,ecx
    1528:	jmp    13c0 <__libc_init@plt-0x1510>
    152d:	nop    DWORD PTR [rax]
    1530:	cmp    eax,0xc4c14094
    1535:	je     15f3 <__libc_init@plt-0x12dd>
    153b:	cmp    eax,0xde82d02b
    1540:	jne    13c0 <__libc_init@plt-0x1510>
    1546:	mov    eax,0x24bcb827
    154b:	mov    ecx,DWORD PTR [rip+0x3b1f]        # 5070 <__vsnprintf_chk@plt+0x25c0>
    1551:	mov    DWORD PTR [rsp+0x60],ecx
    1555:	jmp    13c0 <__libc_init@plt-0x1510>
    155a:	mov    QWORD PTR [rsp+0x88],rax
    1562:	cmp    QWORD PTR [rsp+0x88],0x0
    156b:	mov    eax,0xc4c14094
    1570:	mov    ecx,0x7ae00089
    1575:	cmovs  eax,ecx
    1578:	jmp    13c0 <__libc_init@plt-0x1510>
    157d:	mov    rax,QWORD PTR [rsp+0xd0]
    1585:	cmp    DWORD PTR [rsp+0x64],0x0
    158a:	mov    eax,0x24bcb827
    158f:	mov    ecx,0xde82d02b
    1594:	cmove  eax,ecx
    1597:	mov    ecx,DWORD PTR [rsp+0xb8]
    159e:	mov    DWORD PTR [rsp+0x60],ecx
    15a2:	jmp    13c0 <__libc_init@plt-0x1510>
    15a7:	call   2920 <__errno@plt>
    15ac:	mov    ebx,DWORD PTR [rax]
    15ae:	mov    edi,ebx
    15b0:	call   2930 <strerror@plt>
    15b5:	mov    edi,0x6
    15ba:	lea    rsi,[rip+0x3a7f]        # 5040 <__vsnprintf_chk@plt+0x2590>
    15c1:	lea    rdx,[rip+0x3a58]        # 5020 <__vsnprintf_chk@plt+0x2570>
    15c8:	mov    ecx,ebx
    15ca:	mov    r8,rax
    15cd:	xor    eax,eax
    15cf:	call   2940 <__android_log_print@plt>
    15d4:	mov    eax,0xaba368e5
    15d9:	mov    DWORD PTR [rsp+0x64],0x1
    15e1:	mov    ecx,DWORD PTR [rip+0x3a89]        # 5070 <__vsnprintf_chk@plt+0x25c0>
    15e7:	mov    DWORD PTR [rsp+0xb8],ecx
    15ee:	jmp    13c0 <__libc_init@plt-0x1510>
    15f3:	mov    rax,QWORD PTR [rsp+0x88]
    15fb:	mov    BYTE PTR [rsp+rax*1+0xe0],0x0
    1603:	lea    rax,[rsp+0x48]
    1608:	mov    QWORD PTR [rsp+0x90],rax
    1610:	mov    rax,QWORD PTR [rsp+0x90]
    1618:	mov    r12,QWORD PTR [rsp+0x80]
    1620:	mov    QWORD PTR [rsp+0x48],r12
    1625:	mov    rdi,r12
    1628:	call   2950 <strlen@plt>
    162d:	mov    rbx,rax
    1630:	mov    QWORD PTR [rsp+0x50],rax
    1635:	lea    rdi,[rip+0x39d6]        # 5012 <__vsnprintf_chk@plt+0x2562>
    163c:	call   2950 <strlen@plt>
    1641:	mov    BYTE PTR [rsp+0xa],0x0
    1646:	add    rbx,r12
    1649:	mov    QWORD PTR [rsp+0xd8],rax
    1651:	test   rax,rax
    1654:	mov    ecx,0x1996730
    1659:	mov    eax,0x72f13405
    165e:	cmove  ecx,eax
    1661:	mov    DWORD PTR [rsp+0x24],ecx
    1665:	mov    eax,0x8aba62fa
    166a:	mov    cl,BYTE PTR [rip+0x39a2]        # 5012 <__vsnprintf_chk@plt+0x2562>
    1670:	mov    BYTE PTR [rsp+0xc],cl
    1674:	mov    QWORD PTR [rsp+0x28],rbx
    1679:	jmp    1690 <__libc_init@plt-0x1240>
    167b:	mov    eax,0xb4660567
    1680:	mov    rsi,rdx
    1683:	cs nop WORD PTR [rax+rax*1+0x0]
    168d:	nop    DWORD PTR [rax]
    1690:	mov    ecx,eax
    1692:	cmp    eax,0x199672f
    1697:	jg     16d0 <__libc_init@plt-0x1200>
    1699:	cmp    ecx,0x996e2b5a
    169f:	jle    1700 <__libc_init@plt-0x11d0>
    16a1:	cmp    ecx,0x996e2b5b
    16a7:	je     1756 <__libc_init@plt-0x117a>
    16ad:	mov    eax,DWORD PTR [rsp+0x24]
    16b1:	cmp    ecx,0xfbef7ac0
    16b7:	je     1690 <__libc_init@plt-0x1240>
    16b9:	mov    eax,ecx
    16bb:	cmp    ecx,0xb4660567
    16c1:	jne    1690 <__libc_init@plt-0x1240>
    16c3:	jmp    1b0e <__libc_init@plt-0xdc2>
    16c8:	nop    DWORD PTR [rax+rax*1+0x0]
    16d0:	cmp    ecx,0x6fa75764
    16d6:	jg     1730 <__libc_init@plt-0x11a0>
    16d8:	cmp    ecx,0x1996730
    16de:	je     1768 <__libc_init@plt-0x1168>
    16e4:	mov    eax,ecx
    16e6:	cmp    ecx,0x3966ae89
    16ec:	jne    1690 <__libc_init@plt-0x1240>
    16ee:	mov    eax,0xb4660567
    16f3:	mov    rsi,0xffffffffffffffff
    16fa:	jmp    1690 <__libc_init@plt-0x1240>
    16fc:	nop    DWORD PTR [rax+0x0]
    1700:	cmp    ecx,0x8aba62fa
    1706:	je     1af7 <__libc_init@plt-0xdd9>
    170c:	mov    eax,ecx
    170e:	cmp    ecx,0x953ed477
    1714:	jne    1690 <__libc_init@plt-0x1240>
    171a:	mov    eax,0x6fa75765
    171f:	mov    rdx,0xffffffffffffffff
    1726:	jmp    1690 <__libc_init@plt-0x1240>
    172b:	nop    DWORD PTR [rax+rax*1+0x0]
    1730:	cmp    ecx,0x6fa75765
    1736:	je     167b <__libc_init@plt-0x1255>
    173c:	mov    eax,ecx
    173e:	cmp    ecx,0x72f13405
    1744:	jne    1690 <__libc_init@plt-0x1240>
    174a:	mov    eax,0xb4660567
    174f:	xor    esi,esi
    1751:	jmp    1690 <__libc_init@plt-0x1240>
    1756:	mov    rdx,QWORD PTR [rsp+0x30]
    175b:	sub    rdx,r12
    175e:	mov    eax,0x6fa75765
    1763:	jmp    1690 <__libc_init@plt-0x1240>
    1768:	mov    QWORD PTR [rsp+0x70],rsi
    176d:	mov    QWORD PTR [rsp+0x40],rdx
    1772:	mov    rax,QWORD PTR [rsp+0xd8]
    177a:	mov    QWORD PTR [rsp+0x10],rax
    177f:	cmp    QWORD PTR [rsp+0x10],0x0
    1785:	sete   BYTE PTR [rsp+0xb]
    178a:	mov    eax,0xdb99e6b0
    178f:	jmp    17b0 <__libc_init@plt-0x1120>
    1791:	cmp    eax,0x7c4a87d5
    1796:	je     1a26 <__libc_init@plt-0xeaa>
    179c:	cmp    eax,0x7ee4ca1a
    17a1:	jne    17b0 <__libc_init@plt-0x1120>
    17a3:	mov    eax,0xa88f3e48
    17a8:	mov    r13,rbx
    17ab:	nop    DWORD PTR [rax+rax*1+0x0]
    17b0:	cmp    eax,0xe4c5a502
    17b5:	jg     1880 <__libc_init@plt-0x1050>
    17bb:	cmp    eax,0xbed593bf
    17c0:	jle    18e0 <__libc_init@plt-0xff0>
    17c6:	cmp    eax,0xce4b46ea
    17cb:	jg     19e1 <__libc_init@plt-0xeef>
    17d1:	cmp    eax,0xbed593c0
    17d6:	je     1a33 <__libc_init@plt-0xe9d>
    17dc:	cmp    eax,0xca7755e7
    17e1:	jne    17b0 <__libc_init@plt-0x1120>
    17e3:	mov    rbp,r12
    17e6:	mov    rax,QWORD PTR [rsp+0x10]
    17eb:	mov    r12,QWORD PTR [rsp+0x58]
    17f0:	sub    r12,rax
    17f3:	inc    r12
    17f6:	sete   BYTE PTR [rsp+0x7]
    17fb:	movzx  ebx,BYTE PTR [rsp+0xc]
    1800:	mov    ecx,0xf2b01bf7
    1805:	cs nop WORD PTR [rax+rax*1+0x0]
    180f:	nop
    1810:	cmp    ecx,0xf2b01bf6
    1816:	jg     1840 <__libc_init@plt-0x1090>
    1818:	cmp    ecx,0x92488a03
    181e:	je     1a46 <__libc_init@plt-0xe8a>
    1824:	cmp    ecx,0x9bf3740f
    182a:	jne    1810 <__libc_init@plt-0x10c0>
    182c:	mov    ecx,0x92488a03
    1831:	xor    eax,eax
    1833:	jmp    1810 <__libc_init@plt-0x10c0>
    1835:	cs nop WORD PTR [rax+rax*1+0x0]
    183f:	nop
    1840:	cmp    ecx,0x606f050e
    1846:	je     1864 <__libc_init@plt-0x106c>
    1848:	cmp    ecx,0xf2b01bf7
    184e:	jne    1810 <__libc_init@plt-0x10c0>
    1850:	cmp    BYTE PTR [rsp+0x7],0x0
    1855:	mov    ecx,0x606f050e
    185a:	mov    edx,0x9bf3740f
    185f:	cmovne ecx,edx
    1862:	jmp    1810 <__libc_init@plt-0x10c0>
    1864:	mov    rdi,r15
    1867:	mov    esi,ebx
    1869:	mov    rdx,r12
    186c:	call   2960 <memchr@plt>
    1871:	mov    ecx,0x92488a03
    1876:	jmp    1810 <__libc_init@plt-0x10c0>
    1878:	nop    DWORD PTR [rax+rax*1+0x0]
    1880:	cmp    eax,0x615d4699
    1885:	jle    1930 <__libc_init@plt-0xfa0>
    188b:	cmp    eax,0x7c4a87d4
    1890:	jg     1791 <__libc_init@plt-0x113f>
    1896:	cmp    eax,0x615d469a
    189b:	je     1a6b <__libc_init@plt-0xe65>
    18a1:	cmp    eax,0x770bc03d
    18a6:	jne    17b0 <__libc_init@plt-0x1120>
    18ac:	mov    rax,QWORD PTR [rsp+0x38]
    18b1:	sub    rax,r15
    18b4:	mov    QWORD PTR [rsp+0x58],rax
    18b9:	mov    rax,QWORD PTR [rsp+0x10]
    18be:	mov    rcx,QWORD PTR [rsp+0x58]
    18c3:	cmp    rcx,rax
    18c6:	mov    eax,0xca7755e7
    18cb:	mov    ecx,0xe4c5a503
    18d0:	cmovl  eax,ecx
    18d3:	jmp    17b0 <__libc_init@plt-0x1120>
    18d8:	nop    DWORD PTR [rax+rax*1+0x0]
    18e0:	cmp    eax,0xa88f3e47
    18e5:	jg     1a0e <__libc_init@plt-0xec2>
    18eb:	cmp    eax,0x84b066d0
    18f0:	je     1a7a <__libc_init@plt-0xe56>
    18f6:	cmp    eax,0x8f3053b3
    18fb:	jne    17b0 <__libc_init@plt-0x1120>
    1901:	mov    QWORD PTR [rsp+0x38],rbx
    1906:	mov    rax,QWORD PTR [rsp+0x38]
    190b:	sub    rax,r12
    190e:	cmp    rax,QWORD PTR [rsp+0x10]
    1913:	mov    eax,0xce4b46eb
    1918:	mov    ecx,0x7c4a87d5
    191d:	cmovl  eax,ecx
    1920:	jmp    17b0 <__libc_init@plt-0x1120>
    1925:	cs nop WORD PTR [rax+rax*1+0x0]
    192f:	nop
    1930:	cmp    eax,0xe4c5a503
    1935:	je     17a3 <__libc_init@plt-0x112d>
    193b:	cmp    eax,0x21e38360
    1940:	je     1a89 <__libc_init@plt-0xe47>
    1946:	cmp    eax,0x4fef1067
    194b:	jne    17b0 <__libc_init@plt-0x1120>
    1951:	mov    rbx,QWORD PTR [rsp+0x10]
    1956:	mov    rbp,QWORD PTR [rsp+0x18]
    195b:	test   rbx,rbx
    195e:	sete   BYTE PTR [rsp+0x7]
    1963:	mov    ecx,0xb97b21e7
    1968:	nop    DWORD PTR [rax+rax*1+0x0]
    1970:	cmp    ecx,0x2c7be016
    1976:	jg     19a0 <__libc_init@plt-0xf30>
    1978:	cmp    ecx,0xb97b21e7
    197e:	je     19cd <__libc_init@plt-0xf03>
    1980:	cmp    ecx,0xeea4cd3d
    1986:	jne    1970 <__libc_init@plt-0xf60>
    1988:	mov    ecx,0x2c7be017
    198d:	xor    eax,eax
    198f:	jmp    1970 <__libc_init@plt-0xf60>
    1991:	cs nop WORD PTR [rax+rax*1+0x0]
    199b:	nop    DWORD PTR [rax+rax*1+0x0]
    19a0:	cmp    ecx,0x2c7be017
    19a6:	je     1a98 <__libc_init@plt-0xe38>
    19ac:	cmp    ecx,0x409a3e35
    19b2:	jne    1970 <__libc_init@plt-0xf60>
    19b4:	mov    rdi,rbp
    19b7:	lea    rsi,[rip+0x3654]        # 5012 <__vsnprintf_chk@plt+0x2562>
    19be:	mov    rdx,rbx
    19c1:	call   2970 <memcmp@plt>
    19c6:	mov    ecx,0x2c7be017
    19cb:	jmp    1970 <__libc_init@plt-0xf60>
    19cd:	cmp    BYTE PTR [rsp+0x7],0x0
    19d2:	mov    ecx,0x409a3e35
    19d7:	mov    edx,0xeea4cd3d
    19dc:	cmovne ecx,edx
    19df:	jmp    1970 <__libc_init@plt-0xf60>
    19e1:	cmp    eax,0xce4b46eb
    19e6:	je     1ab1 <__libc_init@plt-0xe1f>
    19ec:	cmp    eax,0xdb99e6b0
    19f1:	jne    17b0 <__libc_init@plt-0x1120>
    19f7:	cmp    BYTE PTR [rsp+0xb],0x0
    19fc:	mov    eax,0x8f3053b3
    1a01:	mov    ecx,0x615d469a
    1a06:	cmovne eax,ecx
    1a09:	jmp    17b0 <__libc_init@plt-0x1120>
    1a0e:	cmp    eax,0xa88f3e48
    1a13:	jne    1abe <__libc_init@plt-0xe12>
    1a19:	mov    eax,0x84b066d0
    1a1e:	mov    r14,r13
    1a21:	jmp    17b0 <__libc_init@plt-0x1120>
    1a26:	mov    eax,0x84b066d0
    1a2b:	mov    r14,rbx
    1a2e:	jmp    17b0 <__libc_init@plt-0x1120>
    1a33:	mov    r15,QWORD PTR [rsp+0x18]
    1a38:	add    r15,0x1
    1a3c:	mov    eax,0x770bc03d
    1a41:	jmp    17b0 <__libc_init@plt-0x1120>
    1a46:	mov    QWORD PTR [rsp+0x18],rax
    1a4b:	cmp    QWORD PTR [rsp+0x18],0x0
    1a51:	mov    eax,0x4fef1067
    1a56:	mov    ecx,0x7ee4ca1a
    1a5b:	cmove  eax,ecx
    1a5e:	mov    r12,rbp
    1a61:	mov    rbx,QWORD PTR [rsp+0x28]
    1a66:	jmp    17b0 <__libc_init@plt-0x1120>
    1a6b:	mov    eax,0xad292f28
    1a70:	mov    QWORD PTR [rsp+0x78],r12
    1a75:	jmp    17b0 <__libc_init@plt-0x1120>
    1a7a:	mov    eax,0xad292f28
    1a7f:	mov    QWORD PTR [rsp+0x78],r14
    1a84:	jmp    17b0 <__libc_init@plt-0x1120>
    1a89:	mov    eax,0xa88f3e48
    1a8e:	mov    r13,QWORD PTR [rsp+0x18]
    1a93:	jmp    17b0 <__libc_init@plt-0x1120>
    1a98:	test   eax,eax
    1a9a:	mov    eax,0xbed593c0
    1a9f:	mov    ecx,0x21e38360
    1aa4:	cmove  eax,ecx
    1aa7:	mov    rbx,QWORD PTR [rsp+0x28]
    1aac:	jmp    17b0 <__libc_init@plt-0x1120>
    1ab1:	mov    eax,0x770bc03d
    1ab6:	mov    r15,r12
    1ab9:	jmp    17b0 <__libc_init@plt-0x1120>
    1abe:	cmp    eax,0xad292f28
    1ac3:	jne    17b0 <__libc_init@plt-0x1120>
    1ac9:	mov    rax,QWORD PTR [rsp+0x78]
    1ace:	mov    QWORD PTR [rsp+0x30],rax
    1ad3:	mov    rax,QWORD PTR [rsp+0x30]
    1ad8:	cmp    rax,rbx
    1adb:	mov    eax,0x996e2b5b
    1ae0:	mov    ecx,0x953ed477
    1ae5:	cmove  eax,ecx
    1ae8:	mov    rdx,QWORD PTR [rsp+0x40]
    1aed:	mov    rsi,QWORD PTR [rsp+0x70]
    1af2:	jmp    1690 <__libc_init@plt-0x1240>
    1af7:	cmp    BYTE PTR [rsp+0xa],0x0
    1afc:	mov    eax,0xfbef7ac0
    1b01:	mov    ecx,0x3966ae89
    1b06:	cmovne eax,ecx
    1b09:	jmp    1690 <__libc_init@plt-0x1240>
    1b0e:	cmp    rsi,0xffffffffffffffff
    1b12:	mov    eax,0xbcedf2b5
    1b17:	mov    ecx,0x2ebd73cc
    1b1c:	cmove  eax,ecx
    1b1f:	jmp    13c0 <__libc_init@plt-0x1510>
    1b24:	cmp    eax,0x24bcb827
    1b29:	jne    13c0 <__libc_init@plt-0x1510>
    1b2f:	cmp    DWORD PTR [rsp+0x60],0x2
    1b34:	sete   BYTE PTR [rsp+0x8]
    1b39:	mov    eax,0x7c469d51
    1b3e:	mov    r14d,0x7cd57c1
    1b44:	mov    r12d,0x17bb0702
    1b4a:	mov    ebp,0x4e8d1d8e
    1b4f:	mov    r15d,0x746b1131
    1b55:	jmp    1b70 <__libc_init@plt-0xd60>
    1b57:	mov    rax,QWORD PTR [rsp+0x98]
    1b5f:	mov    eax,0x26196b95
    1b64:	mov    ecx,DWORD PTR [rsp+0x24]
    1b68:	mov    DWORD PTR [rsp+0x40],ecx
    1b6c:	nop    DWORD PTR [rax+0x0]
    1b70:	cmp    eax,0xf036727
    1b75:	jg     1c10 <__libc_init@plt-0xcc0>
    1b7b:	cmp    eax,0xe60be0a9
    1b80:	jg     1c60 <__libc_init@plt-0xc70>
    1b86:	cmp    eax,0xc035a752
    1b8b:	jg     1d1a <__libc_init@plt-0xbb6>
    1b91:	cmp    eax,0x9a7700a7
    1b96:	je     1e48 <__libc_init@plt-0xa88>
    1b9c:	cmp    eax,0xae63489f
    1ba1:	je     1e62 <__libc_init@plt-0xa6e>
    1ba7:	cmp    eax,0xb6ef1c9b
    1bac:	jne    1b70 <__libc_init@plt-0xd60>
    1bae:	mov    r9,QWORD PTR [rsp+0xc8]
    1bb6:	mov    esi,0x1000
    1bbb:	mov    edx,0x1000
    1bc0:	lea    rbx,[rsp+0x10e0]
    1bc8:	mov    rdi,rbx
    1bcb:	lea    rcx,[rip+0x331f]        # 4ef1 <__vsnprintf_chk@plt+0x2441>
    1bd2:	lea    r8,[rip+0x3357]        # 4f30 <__vsnprintf_chk@plt+0x2480>
    1bd9:	xor    eax,eax
    1bdb:	call   26a0 <__libc_init@plt-0x230>
    1be0:	mov    edi,0x4
    1be5:	lea    rsi,[rip+0x3404]        # 4ff0 <__vsnprintf_chk@plt+0x2540>
    1bec:	lea    rdx,[rip+0x32f5]        # 4ee8 <__vsnprintf_chk@plt+0x2438>
    1bf3:	mov    rcx,rbx
    1bf6:	xor    eax,eax
    1bf8:	call   2940 <__android_log_print@plt>
    1bfd:	mov    eax,0x9a7700a7
    1c02:	mov    ecx,DWORD PTR [rsp+0x6c]
    1c06:	mov    DWORD PTR [rsp+0xc],ecx
    1c0a:	jmp    1b70 <__libc_init@plt-0xd60>
    1c0f:	nop
    1c10:	cmp    eax,0x333c241a
    1c15:	jle    1cd0 <__libc_init@plt-0xc00>
    1c1b:	cmp    eax,0x5cff9fd0
    1c20:	jg     1d9c <__libc_init@plt-0xb34>
    1c26:	cmp    eax,0x333c241b
    1c2b:	je     1eaa <__libc_init@plt-0xa26>
    1c31:	cmp    eax,0x43ff597f
    1c36:	je     1ec2 <__libc_init@plt-0xa0e>
    1c3c:	cmp    eax,0x4ee7efc0
    1c41:	jne    1b70 <__libc_init@plt-0xd60>
    1c47:	cmp    DWORD PTR [rsp+0x68],0x0
    1c4c:	mov    eax,0xc035a753
    1c51:	mov    ecx,0x43ff597f
    1c56:	cmovs  eax,ecx
    1c59:	jmp    1b70 <__libc_init@plt-0xd60>
    1c5e:	xchg   ax,ax
    1c60:	cmp    eax,0xf8f74794
    1c65:	jg     1dd4 <__libc_init@plt-0xafc>
    1c6b:	cmp    eax,0xe60be0aa
    1c70:	je     1ed4 <__libc_init@plt-0x9fc>
    1c76:	cmp    eax,0xea861f78
    1c7b:	je     1efd <__libc_init@plt-0x9d3>
    1c81:	cmp    eax,0xeef49f3c
    1c86:	jne    1b70 <__libc_init@plt-0xd60>
    1c8c:	lea    rax,[rsp+0x10e0]
    1c94:	mov    QWORD PTR [rsp+0x98],rax
    1c9c:	mov    rax,QWORD PTR [rsp+0x98]
    1ca4:	mov    rdi,QWORD PTR [rsp+0x98]
    1cac:	mov    DWORD PTR [rsp+0x70],0x0
    1cb4:	mov    edx,0x1000
    1cb9:	xor    esi,esi
    1cbb:	call   2980 <memset@plt>
    1cc0:	mov    eax,0x267fbd32
    1cc5:	jmp    1b70 <__libc_init@plt-0xd60>
    1cca:	nop    WORD PTR [rax+rax*1+0x0]
    1cd0:	cmp    eax,0x26196b94
    1cd5:	jg     1e07 <__libc_init@plt-0xac9>
    1cdb:	cmp    eax,0xf036728
    1ce0:	je     1f0f <__libc_init@plt-0x9c1>
    1ce6:	cmp    eax,0x1cd4f096
    1ceb:	je     1f6e <__libc_init@plt-0x962>
    1cf1:	cmp    eax,0x23080370
    1cf6:	jne    1b70 <__libc_init@plt-0xd60>
    1cfc:	mov    rax,QWORD PTR [rsp+0xa8]
    1d04:	cmp    BYTE PTR [rax+0x12],0x8
    1d08:	mov    eax,0x5cff9fd1
    1d0d:	mov    ecx,0xf036728
    1d12:	cmove  eax,ecx
    1d15:	jmp    1b70 <__libc_init@plt-0xd60>
    1d1a:	cmp    eax,0xc035a753
    1d1f:	je     1f82 <__libc_init@plt-0x94e>
    1d25:	cmp    eax,0xc0c596ac
    1d2a:	je     2558 <__libc_init@plt-0x378>
    1d30:	cmp    eax,0xcea18835
    1d35:	jne    1b70 <__libc_init@plt-0xd60>
    1d3b:	lea    rax,[rsp+0x10e0]
    1d43:	mov    QWORD PTR [rsp+0xb0],rax
    1d4b:	mov    rcx,QWORD PTR [rsp+0xb0]
    1d53:	mov    edi,0x4
    1d58:	lea    rsi,[rip+0x3291]        # 4ff0 <__vsnprintf_chk@plt+0x2540>
    1d5f:	lea    rdx,[rip+0x3174]        # 4eda <__vsnprintf_chk@plt+0x242a>
    1d66:	xor    eax,eax
    1d68:	call   2940 <__android_log_print@plt>
    1d6d:	mov    rdi,QWORD PTR [rsp+0xb0]
    1d75:	mov    rsi,rdi
    1d78:	lea    rdx,[rip+0x314d]        # 4ecc <__vsnprintf_chk@plt+0x241c>
    1d7f:	xor    ecx,ecx
    1d81:	xor    eax,eax
    1d83:	call   2990 <execl@plt>
    1d88:	test   eax,eax
    1d8a:	mov    eax,0xae63489f
    1d8f:	mov    ecx,0xea861f78
    1d94:	cmove  eax,ecx
    1d97:	jmp    1b70 <__libc_init@plt-0xd60>
    1d9c:	cmp    eax,0x5cff9fd1
    1da1:	je     258d <__libc_init@plt-0x343>
    1da7:	cmp    eax,0x776f91ff
    1dac:	je     1b57 <__libc_init@plt-0xd79>
    1db2:	cmp    eax,0x7c469d51
    1db7:	jne    1b70 <__libc_init@plt-0xd60>
    1dbd:	cmp    BYTE PTR [rsp+0x8],0x0
    1dc2:	mov    eax,0xfb394080
    1dc7:	mov    ecx,0x333c241b
    1dcc:	cmovne eax,ecx
    1dcf:	jmp    1b70 <__libc_init@plt-0xd60>
    1dd4:	cmp    eax,0xf8f74795
    1dd9:	je     25bd <__libc_init@plt-0x313>
    1ddf:	cmp    eax,0xfb394080
    1de4:	je     261c <__libc_init@plt-0x2b4>
    1dea:	cmp    eax,0x86a4ed2
    1def:	jne    1b70 <__libc_init@plt-0xd60>
    1df5:	mov    eax,0x26196b95
    1dfa:	mov    DWORD PTR [rsp+0x40],0x0
    1e02:	jmp    1b70 <__libc_init@plt-0xd60>
    1e07:	cmp    eax,0x267fbd32
    1e0c:	je     2640 <__libc_init@plt-0x290>
    1e12:	cmp    eax,0x2aa13bc2
    1e17:	jne    2677 <__libc_init@plt-0x259>
    1e1d:	mov    eax,DWORD PTR [rsp+0xbc]
    1e24:	mov    DWORD PTR [rsp+0x6c],eax
    1e28:	mov    eax,DWORD PTR [rsp+0x6c]
    1e2c:	mov    edx,DWORD PTR [rsp+0x28]
    1e30:	cmp    eax,edx
    1e32:	mov    eax,0x9a7700a7
    1e37:	mov    ecx,0xb6ef1c9b
    1e3c:	cmovg  eax,ecx
    1e3f:	mov    DWORD PTR [rsp+0xc],edx
    1e43:	jmp    1b70 <__libc_init@plt-0xd60>
    1e48:	mov    rax,QWORD PTR [rsp+0xc0]
    1e50:	mov    eax,0x5cff9fd1
    1e55:	mov    ecx,DWORD PTR [rsp+0xc]
    1e59:	mov    DWORD PTR [rsp+0x28],ecx
    1e5d:	jmp    1b70 <__libc_init@plt-0xd60>
    1e62:	call   2920 <__errno@plt>
    1e67:	mov    ebx,DWORD PTR [rax]
    1e69:	mov    edi,ebx
    1e6b:	call   2930 <strerror@plt>
    1e70:	mov    rcx,QWORD PTR [rsp+0xb0]
    1e78:	mov    edi,0x6
    1e7d:	lea    rsi,[rip+0x316c]        # 4ff0 <__vsnprintf_chk@plt+0x2540>
    1e84:	lea    rdx,[rip+0x3025]        # 4eb0 <__vsnprintf_chk@plt+0x2400>
    1e8b:	mov    r8d,ebx
    1e8e:	mov    r9,rax
    1e91:	xor    eax,eax
    1e93:	call   2940 <__android_log_print@plt>
    1e98:	mov    eax,0x776f91ff
    1e9d:	mov    DWORD PTR [rsp+0x24],0x1
    1ea5:	jmp    1b70 <__libc_init@plt-0xd60>
    1eaa:	mov    edi,0x4
    1eaf:	lea    rsi,[rip+0x313a]        # 4ff0 <__vsnprintf_chk@plt+0x2540>
    1eb6:	lea    rdx,[rip+0x3113]        # 4fd0 <__vsnprintf_chk@plt+0x2520>
    1ebd:	jmp    262f <__libc_init@plt-0x2a1>
    1ec2:	mov    eax,0x26196b95
    1ec7:	mov    DWORD PTR [rsp+0x40],0x1
    1ecf:	jmp    1b70 <__libc_init@plt-0xd60>
    1ed4:	mov    rdi,QWORD PTR [rsp+0xa0]
    1edc:	call   29a0 <closedir@plt>
    1ee1:	mov    edx,DWORD PTR [rsp+0x28]
    1ee5:	test   edx,edx
    1ee7:	mov    eax,0xcea18835
    1eec:	mov    ecx,0x267fbd32
    1ef1:	cmove  eax,ecx
    1ef4:	mov    DWORD PTR [rsp+0x70],edx
    1ef8:	jmp    1b70 <__libc_init@plt-0xd60>
    1efd:	mov    eax,0x776f91ff
    1f02:	mov    DWORD PTR [rsp+0x24],0x0
    1f0a:	jmp    1b70 <__libc_init@plt-0xd60>
    1f0f:	lea    rdx,[rsp+0xbc]
    1f17:	mov    QWORD PTR [rsp+0xc0],rdx
    1f1f:	mov    rax,QWORD PTR [rsp+0xc0]
    1f27:	mov    rax,QWORD PTR [rsp+0xa8]
    1f2f:	add    rax,0x13
    1f33:	mov    QWORD PTR [rsp+0xc8],rax
    1f3b:	mov    rdi,QWORD PTR [rsp+0xc8]
    1f43:	lea    rsi,[rip+0x2fad]        # 4ef7 <__vsnprintf_chk@plt+0x2447>
    1f4a:	xor    eax,eax
    1f4c:	call   29b0 <sscanf@plt>
    1f51:	cmp    eax,0x1
    1f54:	mov    eax,0x9a7700a7
    1f59:	mov    ecx,0x2aa13bc2
    1f5e:	cmove  eax,ecx
    1f61:	mov    ecx,DWORD PTR [rsp+0x28]
    1f65:	mov    DWORD PTR [rsp+0xc],ecx
    1f69:	jmp    1b70 <__libc_init@plt-0xd60>
    1f6e:	mov    edi,0x1
    1f73:	call   29c0 <sleep@plt>
    1f78:	mov    eax,0xc035a753
    1f7d:	jmp    1b70 <__libc_init@plt-0xd60>
    1f82:	lea    rdi,[rip+0x3083]        # 500c <__vsnprintf_chk@plt+0x255c>
    1f89:	call   29d0 <opendir@plt>
    1f8e:	mov    QWORD PTR [rsp+0x10],rax
    1f93:	cmp    QWORD PTR [rsp+0x10],0x0
    1f99:	setne  BYTE PTR [rsp+0x80]
    1fa1:	mov    eax,0x58cdb191
    1fa6:	jmp    1fc0 <__libc_init@plt-0x910>
    1fa8:	mov    rdi,QWORD PTR [rsp+0x10]
    1fad:	call   29a0 <closedir@plt>
    1fb2:	mov    eax,0xd84d15b1
    1fb7:	nop    WORD PTR [rax+rax*1+0x0]
    1fc0:	cmp    eax,0x29997a18
    1fc5:	jg     2160 <__libc_init@plt-0x770>
    1fcb:	cmp    eax,0x1004649
    1fd0:	jle    21a0 <__libc_init@plt-0x730>
    1fd6:	cmp    eax,0x100464a
    1fdb:	je     21ec <__libc_init@plt-0x6e4>
    1fe1:	cmp    eax,0x7cd57c1
    1fe6:	je     21fd <__libc_init@plt-0x6d3>
    1fec:	cmp    eax,0x1ce0581f
    1ff1:	jne    1fc0 <__libc_init@plt-0x910>
    1ff3:	mov    rax,QWORD PTR [rsp+0x38]
    1ff8:	add    rax,0x13
    1ffc:	mov    QWORD PTR [rsp+0x58],rax
    2001:	mov    rbx,QWORD PTR [rsp+0x58]
    2006:	mov    rdi,rbx
    2009:	call   2950 <strlen@plt>
    200e:	mov    QWORD PTR [rsp+0xe0],rax
    2016:	mov    esi,0xb44b5026
    201b:	xor    eax,eax
    201d:	jmp    2030 <__libc_init@plt-0x8a0>
    201f:	mov    esi,0xdf641c45
    2024:	mov    edx,0x1
    2029:	nop    DWORD PTR [rax+0x0]
    2030:	cmp    esi,0x17bb0701
    2036:	jle    2070 <__libc_init@plt-0x860>
    2038:	cmp    esi,0x66da3907
    203e:	jle    20a0 <__libc_init@plt-0x830>
    2040:	cmp    esi,0x66da3908
    2046:	je     2107 <__libc_init@plt-0x7c9>
    204c:	cmp    esi,0x746b1131
    2052:	jne    2140 <__libc_init@plt-0x790>
    2058:	mov    esi,0x6ba9c11b
    205d:	mov    ecx,0x1
    2062:	jmp    2030 <__libc_init@plt-0x8a0>
    2064:	cs nop WORD PTR [rax+rax*1+0x0]
    206e:	xchg   ax,ax
    2070:	cmp    esi,0xb44b5025
    2076:	jg     20e0 <__libc_init@plt-0x7f0>
    2078:	cmp    esi,0x810d3309
    207e:	je     2116 <__libc_init@plt-0x7ba>
    2084:	cmp    esi,0xadbfa9da
    208a:	jne    2030 <__libc_init@plt-0x8a0>
    208c:	add    rax,0x1
    2090:	mov    esi,0xb44b5026
    2095:	jmp    2030 <__libc_init@plt-0x8a0>
    2097:	nop    WORD PTR [rax+rax*1+0x0]
    20a0:	cmp    esi,0x17bb0702
    20a6:	je     201f <__libc_init@plt-0x8b1>
    20ac:	cmp    esi,0x4e8d1d8e
    20b2:	jne    2030 <__libc_init@plt-0x8a0>
    20b8:	movsx  esi,BYTE PTR [rbx+rax*1]
    20bc:	mov    DWORD PTR [rsp+0x48],esi
    20c0:	mov    esi,DWORD PTR [rsp+0x48]
    20c4:	cmp    esi,0x30
    20c7:	mov    esi,0x810d3309
    20cc:	cmovl  esi,r12d
    20d0:	jmp    2030 <__libc_init@plt-0x8a0>
    20d5:	cs nop WORD PTR [rax+rax*1+0x0]
    20df:	nop
    20e0:	cmp    esi,0xb44b5026
    20e6:	je     212b <__libc_init@plt-0x7a5>
    20e8:	cmp    esi,0xdf641c45
    20ee:	jne    2030 <__libc_init@plt-0x8a0>
    20f4:	cmp    edx,0x2
    20f7:	mov    esi,0x6ba9c11b
    20fc:	cmove  esi,r15d
    2100:	xor    ecx,ecx
    2102:	jmp    2030 <__libc_init@plt-0x8a0>
    2107:	mov    esi,0xdf641c45
    210c:	mov    edx,0x2
    2111:	jmp    2030 <__libc_init@plt-0x8a0>
    2116:	mov    esi,DWORD PTR [rsp+0x48]
    211a:	cmp    esi,0x39
    211d:	mov    esi,0xadbfa9da
    2122:	cmovg  esi,r12d
    2126:	jmp    2030 <__libc_init@plt-0x8a0>
    212b:	cmp    rax,QWORD PTR [rsp+0xe0]
    2133:	mov    esi,0x66da3908
    2138:	cmovb  esi,ebp
    213b:	jmp    2030 <__libc_init@plt-0x8a0>
    2140:	cmp    esi,0x6ba9c11b
    2146:	jne    2030 <__libc_init@plt-0x8a0>
    214c:	test   ecx,ecx
    214e:	mov    eax,0xb5d3a59f
    2153:	cmove  eax,r14d
    2157:	jmp    1fc0 <__libc_init@plt-0x910>
    215c:	nop    DWORD PTR [rax+0x0]
    2160:	cmp    eax,0x66ec2f48
    2165:	jle    21c0 <__libc_init@plt-0x710>
    2167:	cmp    eax,0x66ec2f49
    216c:	je     1fa8 <__libc_init@plt-0x928>
    2172:	cmp    eax,0x6759e288
    2177:	je     2224 <__libc_init@plt-0x6ac>
    217d:	cmp    eax,0x6aa74ab4
    2182:	jne    1fc0 <__libc_init@plt-0x910>
    2188:	mov    eax,0x100464a
    218d:	xor    r13d,r13d
    2190:	jmp    1fc0 <__libc_init@plt-0x910>
    2195:	cs nop WORD PTR [rax+rax*1+0x0]
    219f:	nop
    21a0:	cmp    eax,0xb5d3a59f
    21a5:	je     223f <__libc_init@plt-0x691>
    21ab:	cmp    eax,0xe2884c87
    21b0:	jne    2534 <__libc_init@plt-0x39c>
    21b6:	mov    eax,0xd84d15b1
    21bb:	jmp    1fc0 <__libc_init@plt-0x910>
    21c0:	cmp    eax,0x29997a19
    21c5:	je     2524 <__libc_init@plt-0x3ac>
    21cb:	cmp    eax,0x58cdb191
    21d0:	jne    1fc0 <__libc_init@plt-0x910>
    21d6:	cmp    BYTE PTR [rsp+0x80],0x0
    21de:	mov    eax,0xe2884c87
    21e3:	cmovne eax,r14d
    21e7:	jmp    1fc0 <__libc_init@plt-0x910>
    21ec:	test   r13d,r13d
    21ef:	mov    eax,0x66ec2f49
    21f4:	cmove  eax,r14d
    21f8:	jmp    1fc0 <__libc_init@plt-0x910>
    21fd:	mov    rdi,QWORD PTR [rsp+0x10]
    2202:	call   29e0 <readdir@plt>
    2207:	mov    QWORD PTR [rsp+0x38],rax
    220c:	cmp    QWORD PTR [rsp+0x38],0x0
    2212:	mov    eax,0x6759e288
    2217:	mov    ecx,0x66ec2f49
    221c:	cmove  eax,ecx
    221f:	jmp    1fc0 <__libc_init@plt-0x910>
    2224:	mov    rax,QWORD PTR [rsp+0x38]
    2229:	cmp    BYTE PTR [rax+0x12],0x4
    222d:	mov    eax,0x7cd57c1
    2232:	mov    ecx,0x1ce0581f
    2237:	cmove  eax,ecx
    223a:	jmp    1fc0 <__libc_init@plt-0x910>
    223f:	mov    DWORD PTR [rsp+0x78],r13d
    2244:	mov    rdi,QWORD PTR [rsp+0x58]
    2249:	call   29f0 <atoi@plt>
    224e:	mov    r13d,eax
    2251:	call   2a00 <getpid@plt>
    2256:	cmp    eax,r13d
    2259:	sete   BYTE PTR [rsp+0x88]
    2261:	mov    eax,0xaac0bf33
    2266:	jmp    2280 <__libc_init@plt-0x650>
    2268:	cmp    DWORD PTR [rip+0x2d99],0xffffffff        # 5008 <__vsnprintf_chk@plt+0x2558>
    226f:	setne  bpl
    2273:	mov    rax,QWORD PTR [rsp+0x18]
    2278:	mov    eax,0x1fdf37b3
    227d:	nop    DWORD PTR [rax]
    2280:	cmp    eax,0xe71ccb22
    2285:	jle    22c0 <__libc_init@plt-0x610>
    2287:	cmp    eax,0x1fdf37b2
    228c:	jle    2340 <__libc_init@plt-0x590>
    2292:	cmp    eax,0x5c1f0a74
    2297:	je     248c <__libc_init@plt-0x444>
    229d:	cmp    eax,0x621c8322
    22a2:	jne    24f3 <__libc_init@plt-0x3dd>
    22a8:	mov    DWORD PTR [rip+0x2d59],r13d        # 5008 <__vsnprintf_chk@plt+0x2558>
    22af:	mov    eax,0x5c1f0a74
    22b4:	jmp    2280 <__libc_init@plt-0x650>
    22b6:	cs nop WORD PTR [rax+rax*1+0x0]
    22c0:	cmp    eax,0xd9832fab
    22c5:	jg     2370 <__libc_init@plt-0x560>
    22cb:	cmp    eax,0xaac0bf33
    22d0:	je     249f <__libc_init@plt-0x431>
    22d6:	cmp    eax,0xc905b733
    22db:	jne    2280 <__libc_init@plt-0x650>
    22dd:	lea    rcx,[rsp+0xe0]
    22e5:	mov    QWORD PTR [rsp+0x18],rcx
    22ea:	mov    rax,QWORD PTR [rsp+0x18]
    22ef:	mov    QWORD PTR [rsp+0x48],rcx
    22f4:	mov    rdi,QWORD PTR [rsp+0x48]
    22f9:	mov    esi,0x40
    22fe:	mov    edx,0x40
    2303:	lea    rcx,[rip+0x2b86]        # 4e90 <__vsnprintf_chk@plt+0x23e0>
    230a:	mov    r8d,r13d
    230d:	xor    eax,eax
    230f:	call   26a0 <__libc_init@plt-0x230>
    2314:	mov    rdi,QWORD PTR [rsp+0x48]
    2319:	xor    esi,esi
    231b:	call   2a10 <__open_2@plt>
    2320:	mov    DWORD PTR [rsp+0x30],eax
    2324:	cmp    DWORD PTR [rsp+0x30],0x0
    2329:	mov    eax,0xd9832fac
    232e:	mov    ecx,0xdc670bc8
    2333:	cmovg  eax,ecx
    2336:	jmp    2280 <__libc_init@plt-0x650>
    233b:	nop    DWORD PTR [rax+rax*1+0x0]
    2340:	cmp    eax,0xe71ccb23
    2345:	je     24b9 <__libc_init@plt-0x417>
    234b:	cmp    eax,0x119ed4fd
    2350:	jne    2280 <__libc_init@plt-0x650>
    2356:	mov    eax,0x1fdf37b3
    235b:	xor    ebp,ebp
    235d:	jmp    2280 <__libc_init@plt-0x650>
    2362:	cs nop WORD PTR [rax+rax*1+0x0]
    236c:	nop    DWORD PTR [rax+0x0]
    2370:	cmp    eax,0xd9832fac
    2375:	je     2268 <__libc_init@plt-0x668>
    237b:	cmp    eax,0xdc670bc8
    2380:	jne    2280 <__libc_init@plt-0x650>
    2386:	mov    rax,QWORD PTR [rsp+0x48]
    238b:	xorps  xmm0,xmm0
    238e:	movups XMMWORD PTR [rax+0x30],xmm0
    2392:	movups XMMWORD PTR [rax+0x20],xmm0
    2396:	movups XMMWORD PTR [rax+0x10],xmm0
    239a:	movups XMMWORD PTR [rax],xmm0
    239d:	mov    rbx,QWORD PTR [rsp+0x48]
    23a2:	mov    r14d,DWORD PTR [rsp+0x30]
    23a7:	mov    BYTE PTR [rsp+0x90],0x0
    23af:	mov    ecx,0x34a0414f
    23b4:	cs nop WORD PTR [rax+rax*1+0x0]
    23be:	xchg   ax,ax
    23c0:	cmp    ecx,0x44d575f7
    23c6:	jle    2400 <__libc_init@plt-0x4d0>
    23c8:	cmp    ecx,0x700f9bbb
    23ce:	jg     2440 <__libc_init@plt-0x490>
    23d0:	cmp    ecx,0x44d575f8
    23d6:	je     246e <__libc_init@plt-0x462>
    23dc:	cmp    ecx,0x67df4004
    23e2:	jne    23c0 <__libc_init@plt-0x510>
    23e4:	mov    edx,0x40
    23e9:	mov    ecx,0x40
    23ee:	mov    edi,r14d
    23f1:	mov    rsi,rbx
    23f4:	call   2a20 <__read_chk@plt>
    23f9:	mov    ecx,0xc50cd24
    23fe:	jmp    23c0 <__libc_init@plt-0x510>
    2400:	cmp    ecx,0xe5124480
    2406:	je     2478 <__libc_init@plt-0x458>
    2408:	cmp    ecx,0xc50cd24
    240e:	je     24de <__libc_init@plt-0x3f2>
    2414:	cmp    ecx,0x34a0414f
    241a:	jne    23c0 <__libc_init@plt-0x510>
    241c:	cmp    BYTE PTR [rsp+0x90],0x0
    2424:	mov    ecx,0x44d575f8
    2429:	mov    edx,0xe5124480
    242e:	cmovne ecx,edx
    2431:	jmp    23c0 <__libc_init@plt-0x510>
    2433:	cs nop WORD PTR [rax+rax*1+0x0]
    243d:	nop    DWORD PTR [rax]
    2440:	cmp    ecx,0x700f9bbc
    2446:	je     2482 <__libc_init@plt-0x44e>
    2448:	cmp    ecx,0x73183e7b
    244e:	jne    23c0 <__libc_init@plt-0x510>
    2454:	mov    edx,0x40
    2459:	mov    edi,r14d
    245c:	mov    rsi,rbx
    245f:	call   2a30 <read@plt>
    2464:	mov    ecx,0xc50cd24
    2469:	jmp    23c0 <__libc_init@plt-0x510>
    246e:	mov    ecx,0x700f9bbc
    2473:	jmp    23c0 <__libc_init@plt-0x510>
    2478:	mov    ecx,0x73183e7b
    247d:	jmp    23c0 <__libc_init@plt-0x510>
    2482:	mov    ecx,0xe5124480
    2487:	jmp    23c0 <__libc_init@plt-0x510>
    248c:	mov    edi,DWORD PTR [rsp+0x30]
    2490:	call   2a40 <close@plt>
    2495:	mov    eax,0xd9832fac
    249a:	jmp    2280 <__libc_init@plt-0x650>
    249f:	cmp    BYTE PTR [rsp+0x88],0x0
    24a7:	mov    eax,0xc905b733
    24ac:	mov    ecx,0x119ed4fd
    24b1:	cmovne eax,ecx
    24b4:	jmp    2280 <__libc_init@plt-0x650>
    24b9:	mov    rsi,QWORD PTR [rsp+0x48]
    24be:	lea    rdi,[rip+0x2a8b]        # 4f50 <__vsnprintf_chk@plt+0x24a0>
    24c5:	call   2a50 <strcmp@plt>
    24ca:	test   eax,eax
    24cc:	mov    eax,0x5c1f0a74
    24d1:	mov    ecx,0x621c8322
    24d6:	cmove  eax,ecx
    24d9:	jmp    2280 <__libc_init@plt-0x650>
    24de:	test   rax,rax
    24e1:	mov    eax,0x5c1f0a74
    24e6:	mov    ecx,0xe71ccb23
    24eb:	cmovg  eax,ecx
    24ee:	jmp    2280 <__libc_init@plt-0x650>
    24f3:	cmp    eax,0x1fdf37b3
    24f8:	jne    2280 <__libc_init@plt-0x650>
    24fe:	test   bpl,0x1
    2502:	mov    eax,0x6aa74ab4
    2507:	mov    ecx,0x29997a19
    250c:	cmovne eax,ecx
    250f:	mov    r14d,0x7cd57c1
    2515:	mov    ebp,0x4e8d1d8e
    251a:	mov    r13d,DWORD PTR [rsp+0x78]
    251f:	jmp    1fc0 <__libc_init@plt-0x910>
    2524:	mov    eax,0x100464a
    2529:	mov    r13d,0x3
    252f:	jmp    1fc0 <__libc_init@plt-0x910>
    2534:	cmp    eax,0xd84d15b1
    2539:	jne    1fc0 <__libc_init@plt-0x910>
    253f:	cmp    DWORD PTR [rip+0x2ac2],0xffffffff        # 5008 <__vsnprintf_chk@plt+0x2558>
    2546:	mov    eax,0xeef49f3c
    254b:	mov    ecx,0x1cd4f096
    2550:	cmove  eax,ecx
    2553:	jmp    1b70 <__libc_init@plt-0xd60>
    2558:	mov    edi,0x5
    255d:	lea    rsi,[rip+0x2a8c]        # 4ff0 <__vsnprintf_chk@plt+0x2540>
    2564:	lea    rdx,[rip+0x29a5]        # 4f10 <__vsnprintf_chk@plt+0x2460>
    256b:	lea    rcx,[rip+0x29be]        # 4f30 <__vsnprintf_chk@plt+0x2480>
    2572:	xor    eax,eax
    2574:	call   2940 <__android_log_print@plt>
    2579:	mov    edi,0x1
    257e:	call   29c0 <sleep@plt>
    2583:	mov    eax,0x267fbd32
    2588:	jmp    1b70 <__libc_init@plt-0xd60>
    258d:	mov    rdi,QWORD PTR [rsp+0xa0]
    2595:	call   29e0 <readdir@plt>
    259a:	mov    QWORD PTR [rsp+0xa8],rax
    25a2:	cmp    QWORD PTR [rsp+0xa8],0x0
    25ab:	mov    eax,0x23080370
    25b0:	mov    ecx,0xe60be0aa
    25b5:	cmove  eax,ecx
    25b8:	jmp    1b70 <__libc_init@plt-0xd60>
    25bd:	lea    rbx,[rip+0x29ac]        # 4f70 <__vsnprintf_chk@plt+0x24c0>
    25c4:	mov    rdi,rbx
    25c7:	call   2a60 <umount@plt>
    25cc:	mov    rdi,rbx
    25cf:	call   2a70 <unlink@plt>
    25d4:	mov    rdi,rbx
    25d7:	mov    esi,0x1ed
    25dc:	call   2a80 <mkdir@plt>
    25e1:	lea    rdi,[rip+0x297b]        # 4f63 <__vsnprintf_chk@plt+0x24b3>
    25e8:	mov    rsi,rbx
    25eb:	mov    rdx,rdi
    25ee:	xor    ecx,ecx
    25f0:	lea    r8,[rip+0x2962]        # 4f59 <__vsnprintf_chk@plt+0x24a9>
    25f7:	call   2a90 <mount@plt>
    25fc:	call   2aa0 <fork@plt>
    2601:	mov    DWORD PTR [rsp+0x68],eax
    2605:	cmp    DWORD PTR [rsp+0x68],0x0
    260a:	mov    eax,0x4ee7efc0
    260f:	mov    ecx,0x86a4ed2
    2614:	cmovg  eax,ecx
    2617:	jmp    1b70 <__libc_init@plt-0xd60>
    261c:	mov    edi,0x4
    2621:	lea    rsi,[rip+0x29c8]        # 4ff0 <__vsnprintf_chk@plt+0x2540>
    2628:	lea    rdx,[rip+0x2971]        # 4fa0 <__vsnprintf_chk@plt+0x24f0>
    262f:	xor    eax,eax
    2631:	call   2940 <__android_log_print@plt>
    2636:	mov    eax,0xf8f74795
    263b:	jmp    1b70 <__libc_init@plt-0xd60>
    2640:	lea    rdi,[rip+0x28e9]        # 4f30 <__vsnprintf_chk@plt+0x2480>
    2647:	call   29d0 <opendir@plt>
    264c:	mov    QWORD PTR [rsp+0xa0],rax
    2654:	cmp    QWORD PTR [rsp+0xa0],0x0
    265d:	mov    eax,0x5cff9fd1
    2662:	mov    ecx,0xc0c596ac
    2667:	cmove  eax,ecx
    266a:	mov    ecx,DWORD PTR [rsp+0x70]
    266e:	mov    DWORD PTR [rsp+0x28],ecx
    2672:	jmp    1b70 <__libc_init@plt-0xd60>
    2677:	cmp    eax,0x26196b95
    267c:	jne    1b70 <__libc_init@plt-0xd60>
    2682:	mov    eax,DWORD PTR [rsp+0x40]
    2686:	add    rsp,0x20e8
    268d:	pop    rbx
    268e:	pop    r12
    2690:	pop    r13
    2692:	pop    r14
    2694:	pop    r15
    2696:	pop    rbp
    2697:	ret
    2698:	int3
    2699:	int3
    269a:	int3
    269b:	int3
    269c:	int3
    269d:	int3
    269e:	int3
    269f:	int3
    26a0:	sub    rsp,0xd8
    26a7:	mov    r10,rcx
    26aa:	mov    rcx,rsi
    26ad:	test   al,al
    26af:	je     26e8 <__libc_init@plt-0x1e8>
    26b1:	movaps XMMWORD PTR [rsp+0x50],xmm0
    26b6:	movaps XMMWORD PTR [rsp+0x60],xmm1
    26bb:	movaps XMMWORD PTR [rsp+0x70],xmm2
    26c0:	movaps XMMWORD PTR [rsp+0x80],xmm3
    26c8:	movaps XMMWORD PTR [rsp+0x90],xmm4
    26d0:	movaps XMMWORD PTR [rsp+0xa0],xmm5
    26d8:	movaps XMMWORD PTR [rsp+0xb0],xmm6
    26e0:	movaps XMMWORD PTR [rsp+0xc0],xmm7
    26e8:	mov    QWORD PTR [rsp+0x40],r8
    26ed:	mov    QWORD PTR [rsp+0x48],r9
    26f2:	lea    rax,[rsp+0x20]
    26f7:	mov    QWORD PTR [rsp+0x10],rax
    26fc:	lea    rax,[rsp+0xe0]
    2704:	mov    QWORD PTR [rsp+0x8],rax
    2709:	movabs rax,0x3000000020
    2713:	mov    QWORD PTR [rsp],rax
    2717:	mov    r9,rsp
    271a:	mov    rsi,rdx
    271d:	xor    edx,edx
    271f:	mov    r8,r10
    2722:	call   2ab0 <__vsnprintf_chk@plt>
    2727:	add    rsp,0xd8
    272e:	ret
    272f:	int3
    2730:	xor    BYTE PTR [rip+0x28d5],0xdc        # 500c <__vsnprintf_chk@plt+0x255c>
    2737:	xor    BYTE PTR [rip+0x28cf],0xdc        # 500d <__vsnprintf_chk@plt+0x255d>
    273e:	xor    BYTE PTR [rip+0x28c9],0xdc        # 500e <__vsnprintf_chk@plt+0x255e>
    2745:	xor    BYTE PTR [rip+0x28c3],0xdc        # 500f <__vsnprintf_chk@plt+0x255f>
    274c:	xor    BYTE PTR [rip+0x28bd],0xdc        # 5010 <__vsnprintf_chk@plt+0x2560>
    2753:	xor    BYTE PTR [rip+0x28b7],0xdc        # 5011 <__vsnprintf_chk@plt+0x2561>
    275a:	ret
    275b:	int3
    275c:	int3
    275d:	int3
    275e:	int3
    275f:	int3
    2760:	xor    BYTE PTR [rip+0x28ef],0x66        # 5056 <__vsnprintf_chk@plt+0x25a6>
    2767:	xor    BYTE PTR [rip+0x28e9],0x66        # 5057 <__vsnprintf_chk@plt+0x25a7>
    276e:	xor    BYTE PTR [rip+0x28e3],0x66        # 5058 <__vsnprintf_chk@plt+0x25a8>
    2775:	xor    BYTE PTR [rip+0x28dd],0x66        # 5059 <__vsnprintf_chk@plt+0x25a9>
    277c:	xor    BYTE PTR [rip+0x28d7],0x66        # 505a <__vsnprintf_chk@plt+0x25aa>
    2783:	xor    BYTE PTR [rip+0x28d1],0x66        # 505b <__vsnprintf_chk@plt+0x25ab>
    278a:	xor    BYTE PTR [rip+0x28cb],0x66        # 505c <__vsnprintf_chk@plt+0x25ac>
    2791:	xor    BYTE PTR [rip+0x28c5],0x66        # 505d <__vsnprintf_chk@plt+0x25ad>
    2798:	xor    BYTE PTR [rip+0x28bf],0x66        # 505e <__vsnprintf_chk@plt+0x25ae>
    279f:	xor    BYTE PTR [rip+0x28b9],0x66        # 505f <__vsnprintf_chk@plt+0x25af>
    27a6:	xor    BYTE PTR [rip+0x28b3],0x66        # 5060 <__vsnprintf_chk@plt+0x25b0>
    27ad:	xor    BYTE PTR [rip+0x28ad],0x66        # 5061 <__vsnprintf_chk@plt+0x25b1>
    27b4:	xor    BYTE PTR [rip+0x28a7],0x66        # 5062 <__vsnprintf_chk@plt+0x25b2>
    27bb:	xor    BYTE PTR [rip+0x28a1],0x66        # 5063 <__vsnprintf_chk@plt+0x25b3>
    27c2:	xor    BYTE PTR [rip+0x289b],0x66        # 5064 <__vsnprintf_chk@plt+0x25b4>
    27c9:	ret
    27ca:	int3
    27cb:	int3
    27cc:	int3
    27cd:	int3
    27ce:	int3
    27cf:	int3
    27d0:	movaps xmm0,XMMWORD PTR [rip+0x2869]        # 5040 <__vsnprintf_chk@plt+0x2590>
    27d7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffe5c2]        # da0 <__libc_init@plt-0x1b30>
    27de:	movaps XMMWORD PTR [rip+0x285b],xmm0        # 5040 <__vsnprintf_chk@plt+0x2590>
    27e5:	xor    BYTE PTR [rip+0x2864],0xab        # 5050 <__vsnprintf_chk@plt+0x25a0>
    27ec:	xor    BYTE PTR [rip+0x285e],0xab        # 5051 <__vsnprintf_chk@plt+0x25a1>
    27f3:	xor    BYTE PTR [rip+0x2858],0xab        # 5052 <__vsnprintf_chk@plt+0x25a2>
    27fa:	xor    BYTE PTR [rip+0x2852],0xab        # 5053 <__vsnprintf_chk@plt+0x25a3>
    2801:	xor    BYTE PTR [rip+0x284c],0xab        # 5054 <__vsnprintf_chk@plt+0x25a4>
    2808:	xor    BYTE PTR [rip+0x2846],0xab        # 5055 <__vsnprintf_chk@plt+0x25a5>
    280f:	ret
    2810:	movaps xmm0,XMMWORD PTR [rip+0x2809]        # 5020 <__vsnprintf_chk@plt+0x2570>
    2817:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffe532]        # d50 <__libc_init@plt-0x1b80>
    281e:	movaps XMMWORD PTR [rip+0x27fb],xmm0        # 5020 <__vsnprintf_chk@plt+0x2570>
    2825:	xor    BYTE PTR [rip+0x2804],0xbb        # 5030 <__vsnprintf_chk@plt+0x2580>
    282c:	xor    BYTE PTR [rip+0x27fe],0xbb        # 5031 <__vsnprintf_chk@plt+0x2581>
    2833:	xor    BYTE PTR [rip+0x27f8],0xbb        # 5032 <__vsnprintf_chk@plt+0x2582>
    283a:	xor    BYTE PTR [rip+0x27f2],0xbb        # 5033 <__vsnprintf_chk@plt+0x2583>
    2841:	xor    BYTE PTR [rip+0x27ec],0xbb        # 5034 <__vsnprintf_chk@plt+0x2584>
    2848:	xor    BYTE PTR [rip+0x27e6],0xbb        # 5035 <__vsnprintf_chk@plt+0x2585>
    284f:	xor    BYTE PTR [rip+0x27e0],0xbb        # 5036 <__vsnprintf_chk@plt+0x2586>
    2856:	xor    BYTE PTR [rip+0x27da],0xbb        # 5037 <__vsnprintf_chk@plt+0x2587>
    285d:	xor    BYTE PTR [rip+0x27d4],0xbb        # 5038 <__vsnprintf_chk@plt+0x2588>
    2864:	xor    BYTE PTR [rip+0x27ce],0xbb        # 5039 <__vsnprintf_chk@plt+0x2589>
    286b:	xor    BYTE PTR [rip+0x27c8],0xbb        # 503a <__vsnprintf_chk@plt+0x258a>
    2872:	xor    BYTE PTR [rip+0x27c2],0xbb        # 503b <__vsnprintf_chk@plt+0x258b>
    2879:	ret
    287a:	int3
    287b:	int3
    287c:	int3
    287d:	int3
    287e:	int3
    287f:	int3
    2880:	xor    BYTE PTR [rip+0x278b],0xd8        # 5012 <__vsnprintf_chk@plt+0x2562>
    2887:	xor    BYTE PTR [rip+0x2785],0xd8        # 5013 <__vsnprintf_chk@plt+0x2563>
    288e:	xor    BYTE PTR [rip+0x277f],0xd8        # 5014 <__vsnprintf_chk@plt+0x2564>
    2895:	xor    BYTE PTR [rip+0x2779],0xd8        # 5015 <__vsnprintf_chk@plt+0x2565>
    289c:	xor    BYTE PTR [rip+0x2773],0xd8        # 5016 <__vsnprintf_chk@plt+0x2566>
    28a3:	xor    BYTE PTR [rip+0x276d],0xd8        # 5017 <__vsnprintf_chk@plt+0x2567>
    28aa:	xor    BYTE PTR [rip+0x2767],0xd8        # 5018 <__vsnprintf_chk@plt+0x2568>
    28b1:	xor    BYTE PTR [rip+0x2761],0xd8        # 5019 <__vsnprintf_chk@plt+0x2569>
    28b8:	xor    BYTE PTR [rip+0x275b],0xd8        # 501a <__vsnprintf_chk@plt+0x256a>
    28bf:	ret

Disassembly of section .plt:

00000000000028c0 <__libc_init@plt-0x10>:
    28c0:	push   QWORD PTR [rip+0x14ba]        # 3d80 <__vsnprintf_chk@plt+0x12d0>
    28c6:	jmp    QWORD PTR [rip+0x14bc]        # 3d88 <__vsnprintf_chk@plt+0x12d8>
    28cc:	nop    DWORD PTR [rax+0x0]

00000000000028d0 <__libc_init@plt>:
    28d0:	jmp    QWORD PTR [rip+0x14ba]        # 3d90 <__vsnprintf_chk@plt+0x12e0>
    28d6:	push   0x0
    28db:	jmp    28c0 <__libc_init@plt-0x10>

00000000000028e0 <__cxa_atexit@plt>:
    28e0:	jmp    QWORD PTR [rip+0x14b2]        # 3d98 <__vsnprintf_chk@plt+0x12e8>
    28e6:	push   0x1
    28eb:	jmp    28c0 <__libc_init@plt-0x10>

00000000000028f0 <__register_atfork@plt>:
    28f0:	jmp    QWORD PTR [rip+0x14aa]        # 3da0 <__vsnprintf_chk@plt+0x12f0>
    28f6:	push   0x2
    28fb:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002900 <daemon@plt>:
    2900:	jmp    QWORD PTR [rip+0x14a2]        # 3da8 <__vsnprintf_chk@plt+0x12f8>
    2906:	push   0x3
    290b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002910 <readlink@plt>:
    2910:	jmp    QWORD PTR [rip+0x149a]        # 3db0 <__vsnprintf_chk@plt+0x1300>
    2916:	push   0x4
    291b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002920 <__errno@plt>:
    2920:	jmp    QWORD PTR [rip+0x1492]        # 3db8 <__vsnprintf_chk@plt+0x1308>
    2926:	push   0x5
    292b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002930 <strerror@plt>:
    2930:	jmp    QWORD PTR [rip+0x148a]        # 3dc0 <__vsnprintf_chk@plt+0x1310>
    2936:	push   0x6
    293b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002940 <__android_log_print@plt>:
    2940:	jmp    QWORD PTR [rip+0x1482]        # 3dc8 <__vsnprintf_chk@plt+0x1318>
    2946:	push   0x7
    294b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002950 <strlen@plt>:
    2950:	jmp    QWORD PTR [rip+0x147a]        # 3dd0 <__vsnprintf_chk@plt+0x1320>
    2956:	push   0x8
    295b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002960 <memchr@plt>:
    2960:	jmp    QWORD PTR [rip+0x1472]        # 3dd8 <__vsnprintf_chk@plt+0x1328>
    2966:	push   0x9
    296b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002970 <memcmp@plt>:
    2970:	jmp    QWORD PTR [rip+0x146a]        # 3de0 <__vsnprintf_chk@plt+0x1330>
    2976:	push   0xa
    297b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002980 <memset@plt>:
    2980:	jmp    QWORD PTR [rip+0x1462]        # 3de8 <__vsnprintf_chk@plt+0x1338>
    2986:	push   0xb
    298b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002990 <execl@plt>:
    2990:	jmp    QWORD PTR [rip+0x145a]        # 3df0 <__vsnprintf_chk@plt+0x1340>
    2996:	push   0xc
    299b:	jmp    28c0 <__libc_init@plt-0x10>

00000000000029a0 <closedir@plt>:
    29a0:	jmp    QWORD PTR [rip+0x1452]        # 3df8 <__vsnprintf_chk@plt+0x1348>
    29a6:	push   0xd
    29ab:	jmp    28c0 <__libc_init@plt-0x10>

00000000000029b0 <sscanf@plt>:
    29b0:	jmp    QWORD PTR [rip+0x144a]        # 3e00 <__vsnprintf_chk@plt+0x1350>
    29b6:	push   0xe
    29bb:	jmp    28c0 <__libc_init@plt-0x10>

00000000000029c0 <sleep@plt>:
    29c0:	jmp    QWORD PTR [rip+0x1442]        # 3e08 <__vsnprintf_chk@plt+0x1358>
    29c6:	push   0xf
    29cb:	jmp    28c0 <__libc_init@plt-0x10>

00000000000029d0 <opendir@plt>:
    29d0:	jmp    QWORD PTR [rip+0x143a]        # 3e10 <__vsnprintf_chk@plt+0x1360>
    29d6:	push   0x10
    29db:	jmp    28c0 <__libc_init@plt-0x10>

00000000000029e0 <readdir@plt>:
    29e0:	jmp    QWORD PTR [rip+0x1432]        # 3e18 <__vsnprintf_chk@plt+0x1368>
    29e6:	push   0x11
    29eb:	jmp    28c0 <__libc_init@plt-0x10>

00000000000029f0 <atoi@plt>:
    29f0:	jmp    QWORD PTR [rip+0x142a]        # 3e20 <__vsnprintf_chk@plt+0x1370>
    29f6:	push   0x12
    29fb:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a00 <getpid@plt>:
    2a00:	jmp    QWORD PTR [rip+0x1422]        # 3e28 <__vsnprintf_chk@plt+0x1378>
    2a06:	push   0x13
    2a0b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a10 <__open_2@plt>:
    2a10:	jmp    QWORD PTR [rip+0x141a]        # 3e30 <__vsnprintf_chk@plt+0x1380>
    2a16:	push   0x14
    2a1b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a20 <__read_chk@plt>:
    2a20:	jmp    QWORD PTR [rip+0x1412]        # 3e38 <__vsnprintf_chk@plt+0x1388>
    2a26:	push   0x15
    2a2b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a30 <read@plt>:
    2a30:	jmp    QWORD PTR [rip+0x140a]        # 3e40 <__vsnprintf_chk@plt+0x1390>
    2a36:	push   0x16
    2a3b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a40 <close@plt>:
    2a40:	jmp    QWORD PTR [rip+0x1402]        # 3e48 <__vsnprintf_chk@plt+0x1398>
    2a46:	push   0x17
    2a4b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a50 <strcmp@plt>:
    2a50:	jmp    QWORD PTR [rip+0x13fa]        # 3e50 <__vsnprintf_chk@plt+0x13a0>
    2a56:	push   0x18
    2a5b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a60 <umount@plt>:
    2a60:	jmp    QWORD PTR [rip+0x13f2]        # 3e58 <__vsnprintf_chk@plt+0x13a8>
    2a66:	push   0x19
    2a6b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a70 <unlink@plt>:
    2a70:	jmp    QWORD PTR [rip+0x13ea]        # 3e60 <__vsnprintf_chk@plt+0x13b0>
    2a76:	push   0x1a
    2a7b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a80 <mkdir@plt>:
    2a80:	jmp    QWORD PTR [rip+0x13e2]        # 3e68 <__vsnprintf_chk@plt+0x13b8>
    2a86:	push   0x1b
    2a8b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002a90 <mount@plt>:
    2a90:	jmp    QWORD PTR [rip+0x13da]        # 3e70 <__vsnprintf_chk@plt+0x13c0>
    2a96:	push   0x1c
    2a9b:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002aa0 <fork@plt>:
    2aa0:	jmp    QWORD PTR [rip+0x13d2]        # 3e78 <__vsnprintf_chk@plt+0x13c8>
    2aa6:	push   0x1d
    2aab:	jmp    28c0 <__libc_init@plt-0x10>

0000000000002ab0 <__vsnprintf_chk@plt>:
    2ab0:	jmp    QWORD PTR [rip+0x13ca]        # 3e80 <__vsnprintf_chk@plt+0x13d0>
    2ab6:	push   0x1e
    2abb:	jmp    28c0 <__libc_init@plt-0x10>
