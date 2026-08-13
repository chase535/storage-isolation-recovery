
/tmp/storage-isolation-native.lc6t7K/libstorage-isolation.so:     file format elf64-x86-64


Disassembly of section .text:

0000000000007ae0 <decrypt.cb877afcdd0c01fb@@Base-0x2df0>:
    7ae0:	lea    rdi,[rip+0x15b39]        # 1d620 <dlopen@plt+0x1010>
    7ae7:	jmp    1c150 <__cxa_finalize@plt>
    7aec:	nop    DWORD PTR [rax+0x0]
    7af0:	ret
    7af1:	cs nop WORD PTR [rax+rax*1+0x0]
    7afb:	nop    DWORD PTR [rax+rax*1+0x0]
    7b00:	jmp    7af0 <decrypt.cb877afcdd0c01fb@@Base-0x2de0>
    7b05:	cs nop WORD PTR [rax+rax*1+0x0]
    7b0f:	nop
    7b10:	test   rdi,rdi
    7b13:	je     7b17 <decrypt.cb877afcdd0c01fb@@Base-0x2db9>
    7b15:	jmp    rdi
    7b17:	ret
    7b18:	nop    DWORD PTR [rax+rax*1+0x0]
    7b20:	mov    rsi,rdi
    7b23:	lea    rdi,[rip+0xffffffffffffffe6]        # 7b10 <decrypt.cb877afcdd0c01fb@@Base-0x2dc0>
    7b2a:	lea    rdx,[rip+0x15aef]        # 1d620 <dlopen@plt+0x1010>
    7b31:	jmp    1c160 <__cxa_atexit@plt>
    7b36:	cs nop WORD PTR [rax+rax*1+0x0]
    7b40:	lea    rcx,[rip+0x15ad9]        # 1d620 <dlopen@plt+0x1010>
    7b47:	jmp    1c170 <__register_atfork@plt>
    7b4c:	int3
    7b4d:	int3
    7b4e:	int3
    7b4f:	int3
    7b50:	jmp    7b90 <decrypt.cb877afcdd0c01fb@@Base-0x2d40>
    7b55:	int3
    7b56:	int3
    7b57:	int3
    7b58:	int3
    7b59:	int3
    7b5a:	int3
    7b5b:	int3
    7b5c:	int3
    7b5d:	int3
    7b5e:	int3
    7b5f:	int3
    7b60:	jmp    7ce0 <decrypt.cb877afcdd0c01fb@@Base-0x2bf0>
    7b65:	int3
    7b66:	int3
    7b67:	int3
    7b68:	int3
    7b69:	int3
    7b6a:	int3
    7b6b:	int3
    7b6c:	int3
    7b6d:	int3
    7b6e:	int3
    7b6f:	int3
    7b70:	jmp    7e20 <decrypt.cb877afcdd0c01fb@@Base-0x2ab0>
    7b75:	int3
    7b76:	int3
    7b77:	int3
    7b78:	int3
    7b79:	int3
    7b7a:	int3
    7b7b:	int3
    7b7c:	int3
    7b7d:	int3
    7b7e:	int3
    7b7f:	int3
    7b80:	xor    eax,eax
    7b82:	jmp    7fe0 <decrypt.cb877afcdd0c01fb@@Base-0x28f0>
    7b87:	int3
    7b88:	int3
    7b89:	int3
    7b8a:	int3
    7b8b:	int3
    7b8c:	int3
    7b8d:	int3
    7b8e:	int3
    7b8f:	int3
    7b90:	push   rbp
    7b91:	push   r15
    7b93:	push   r14
    7b95:	push   r12
    7b97:	push   rbx
    7b98:	sub    rsp,0x30
    7b9c:	mov    rax,QWORD PTR fs:0x28
    7ba5:	mov    QWORD PTR [rsp+0x28],rax
    7baa:	mov    r15d,0x3ea
    7bb0:	test   rdi,rdi
    7bb3:	je     7c15 <decrypt.cb877afcdd0c01fb@@Base-0x2cbb>
    7bb5:	mov    rbx,rsi
    7bb8:	test   rsi,rsi
    7bbb:	je     7c15 <decrypt.cb877afcdd0c01fb@@Base-0x2cbb>
    7bbd:	mov    rbp,rdx
    7bc0:	test   rdx,rdx
    7bc3:	je     7c15 <decrypt.cb877afcdd0c01fb@@Base-0x2cbb>
    7bc5:	mov    r14,rcx
    7bc8:	mov    rcx,rdi
    7bcb:	cmp    DWORD PTR [rip+0x18e1e],0x0        # 209f0 <dlopen@plt+0x43e0>
    7bd2:	je     7bff <decrypt.cb877afcdd0c01fb@@Base-0x2cd1>
    7bd4:	mov    rax,QWORD PTR [rip+0x16315]        # 1def0 <dlopen@plt+0x18e0>
    7bdb:	cmp    DWORD PTR [rax],0x6
    7bde:	ja     7c15 <decrypt.cb877afcdd0c01fb@@Base-0x2cbb>
    7be0:	lea    rsi,[rip+0xffffffffffffee77]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    7be7:	lea    rdx,[rip+0xffffffffffffeb72]        # 6760 <decrypt.cb877afcdd0c01fb@@Base-0x4170>
    7bee:	mov    edi,0x6
    7bf3:	mov    r8,rbx
    7bf6:	xor    eax,eax
    7bf8:	call   1c180 <__android_log_print@plt>
    7bfd:	jmp    7c15 <decrypt.cb877afcdd0c01fb@@Base-0x2cbb>
    7bff:	lea    rdi,[rsp+0x8]
    7c04:	mov    rsi,rcx
    7c07:	mov    edx,0x4
    7c0c:	call   1c190 <regcomp@plt>
    7c11:	test   eax,eax
    7c13:	je     7c39 <decrypt.cb877afcdd0c01fb@@Base-0x2c97>
    7c15:	mov    rax,QWORD PTR fs:0x28
    7c1e:	cmp    rax,QWORD PTR [rsp+0x28]
    7c23:	jne    7cd4 <decrypt.cb877afcdd0c01fb@@Base-0x2bfc>
    7c29:	mov    eax,r15d
    7c2c:	add    rsp,0x30
    7c30:	pop    rbx
    7c31:	pop    r12
    7c33:	pop    r14
    7c35:	pop    r15
    7c37:	pop    rbp
    7c38:	ret
    7c39:	mov    edi,0x48
    7c3e:	call   1c1a0 <malloc@plt>
    7c43:	mov    r15d,0x3eb
    7c49:	test   rax,rax
    7c4c:	je     7c15 <decrypt.cb877afcdd0c01fb@@Base-0x2cbb>
    7c4e:	mov    r12,rax
    7c51:	mov    rdi,rbx
    7c54:	call   1c1b0 <strdup@plt>
    7c59:	mov    QWORD PTR [r12+0x20],rax
    7c5e:	test   rax,rax
    7c61:	je     7cc7 <decrypt.cb877afcdd0c01fb@@Base-0x2c09>
    7c63:	movups xmm0,XMMWORD PTR [rsp+0x8]
    7c68:	movups xmm1,XMMWORD PTR [rsp+0x18]
    7c6d:	movups XMMWORD PTR [r12+0x10],xmm1
    7c73:	movups XMMWORD PTR [r12],xmm0
    7c78:	mov    QWORD PTR [r12+0x28],rbp
    7c7d:	mov    QWORD PTR [r12+0x30],r14
    7c82:	lea    rbx,[rip+0x18d6b]        # 209f4 <dlopen@plt+0x43e4>
    7c89:	mov    rdi,rbx
    7c8c:	call   1c1c0 <pthread_mutex_lock@plt>
    7c91:	mov    rax,r12
    7c94:	add    rax,0x38
    7c98:	mov    QWORD PTR [r12+0x38],0x0
    7ca1:	mov    rcx,QWORD PTR [rip+0x174e0]        # 1f188 <dlopen@plt+0x2b78>
    7ca8:	mov    QWORD PTR [r12+0x40],rcx
    7cad:	mov    QWORD PTR [rcx],r12
    7cb0:	mov    QWORD PTR [rip+0x174d1],rax        # 1f188 <dlopen@plt+0x2b78>
    7cb7:	mov    rdi,rbx
    7cba:	call   1c1d0 <pthread_mutex_unlock@plt>
    7cbf:	xor    r15d,r15d
    7cc2:	jmp    7c15 <decrypt.cb877afcdd0c01fb@@Base-0x2cbb>
    7cc7:	mov    rdi,r12
    7cca:	call   1c1e0 <free@plt>
    7ccf:	jmp    7c15 <decrypt.cb877afcdd0c01fb@@Base-0x2cbb>
    7cd4:	call   1c1f0 <__stack_chk_fail@plt>
    7cd9:	int3
    7cda:	int3
    7cdb:	int3
    7cdc:	int3
    7cdd:	int3
    7cde:	int3
    7cdf:	int3
    7ce0:	push   rbp
    7ce1:	push   r14
    7ce3:	push   rbx
    7ce4:	sub    rsp,0x30
    7ce8:	mov    rax,QWORD PTR fs:0x28
    7cf1:	mov    QWORD PTR [rsp+0x28],rax
    7cf6:	mov    ebp,0x3ea
    7cfb:	test   rdi,rdi
    7cfe:	je     7df9 <decrypt.cb877afcdd0c01fb@@Base-0x2ad7>
    7d04:	mov    rbx,rsi
    7d07:	mov    rcx,rdi
    7d0a:	cmp    DWORD PTR [rip+0x18cdf],0x0        # 209f0 <dlopen@plt+0x43e0>
    7d11:	je     7d50 <decrypt.cb877afcdd0c01fb@@Base-0x2b80>
    7d13:	mov    rax,QWORD PTR [rip+0x161d6]        # 1def0 <dlopen@plt+0x18e0>
    7d1a:	cmp    DWORD PTR [rax],0x6
    7d1d:	ja     7df9 <decrypt.cb877afcdd0c01fb@@Base-0x2ad7>
    7d23:	test   rbx,rbx
    7d26:	lea    r8,[rip+0xffffffffffffeb1f]        # 684c <decrypt.cb877afcdd0c01fb@@Base-0x4084>
    7d2d:	cmovne r8,rbx
    7d31:	lea    rsi,[rip+0xffffffffffffed26]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    7d38:	lea    rdx,[rip+0xffffffffffffebb1]        # 68f0 <decrypt.cb877afcdd0c01fb@@Base-0x3fe0>
    7d3f:	mov    edi,0x6
    7d44:	xor    eax,eax
    7d46:	call   1c180 <__android_log_print@plt>
    7d4b:	jmp    7df9 <decrypt.cb877afcdd0c01fb@@Base-0x2ad7>
    7d50:	lea    rdi,[rsp+0x8]
    7d55:	mov    rsi,rcx
    7d58:	mov    edx,0x4
    7d5d:	call   1c190 <regcomp@plt>
    7d62:	test   eax,eax
    7d64:	jne    7df9 <decrypt.cb877afcdd0c01fb@@Base-0x2ad7>
    7d6a:	mov    edi,0x38
    7d6f:	call   1c1a0 <malloc@plt>
    7d74:	mov    ebp,0x3eb
    7d79:	test   rax,rax
    7d7c:	je     7df9 <decrypt.cb877afcdd0c01fb@@Base-0x2ad7>
    7d7e:	mov    r14,rax
    7d81:	test   rbx,rbx
    7d84:	je     7da1 <decrypt.cb877afcdd0c01fb@@Base-0x2b2f>
    7d86:	mov    rdi,rbx
    7d89:	call   1c1b0 <strdup@plt>
    7d8e:	mov    QWORD PTR [r14+0x20],rax
    7d92:	test   rax,rax
    7d95:	jne    7da9 <decrypt.cb877afcdd0c01fb@@Base-0x2b27>
    7d97:	mov    rdi,r14
    7d9a:	call   1c1e0 <free@plt>
    7d9f:	jmp    7df9 <decrypt.cb877afcdd0c01fb@@Base-0x2ad7>
    7da1:	mov    QWORD PTR [r14+0x20],0x0
    7da9:	movups xmm0,XMMWORD PTR [rsp+0x8]
    7dae:	movups xmm1,XMMWORD PTR [rsp+0x18]
    7db3:	movups XMMWORD PTR [r14+0x10],xmm1
    7db8:	movups XMMWORD PTR [r14],xmm0
    7dbc:	lea    rbx,[rip+0x18c31]        # 209f4 <dlopen@plt+0x43e4>
    7dc3:	mov    rdi,rbx
    7dc6:	call   1c1c0 <pthread_mutex_lock@plt>
    7dcb:	mov    rax,r14
    7dce:	add    rax,0x28
    7dd2:	mov    QWORD PTR [r14+0x28],0x0
    7dda:	mov    rcx,QWORD PTR [rip+0x173b7]        # 1f198 <dlopen@plt+0x2b88>
    7de1:	mov    QWORD PTR [r14+0x30],rcx
    7de5:	mov    QWORD PTR [rcx],r14
    7de8:	mov    QWORD PTR [rip+0x173a9],rax        # 1f198 <dlopen@plt+0x2b88>
    7def:	mov    rdi,rbx
    7df2:	call   1c1d0 <pthread_mutex_unlock@plt>
    7df7:	xor    ebp,ebp
    7df9:	mov    rax,QWORD PTR fs:0x28
    7e02:	cmp    rax,QWORD PTR [rsp+0x28]
    7e07:	jne    7e14 <decrypt.cb877afcdd0c01fb@@Base-0x2abc>
    7e09:	mov    eax,ebp
    7e0b:	add    rsp,0x30
    7e0f:	pop    rbx
    7e10:	pop    r14
    7e12:	pop    rbp
    7e13:	ret
    7e14:	call   1c1f0 <__stack_chk_fail@plt>
    7e19:	int3
    7e1a:	int3
    7e1b:	int3
    7e1c:	int3
    7e1d:	int3
    7e1e:	int3
    7e1f:	int3
    7e20:	push   rbp
    7e21:	push   rbx
    7e22:	sub    rsp,0x28
    7e26:	mov    ebx,edi
    7e28:	mov    rax,QWORD PTR fs:0x28
    7e31:	mov    QWORD PTR [rsp+0x20],rax
    7e36:	cmp    DWORD PTR [rip+0x18bb3],0x0        # 209f0 <dlopen@plt+0x43e0>
    7e3d:	jne    7ee3 <decrypt.cb877afcdd0c01fb@@Base-0x29ed>
    7e43:	lea    rdi,[rip+0x18baa]        # 209f4 <dlopen@plt+0x43e4>
    7e4a:	call   1c1c0 <pthread_mutex_lock@plt>
    7e4f:	cmp    DWORD PTR [rip+0x18b9a],0x0        # 209f0 <dlopen@plt+0x43e0>
    7e56:	jne    7ed7 <decrypt.cb877afcdd0c01fb@@Base-0x29f9>
    7e58:	mov    DWORD PTR [rip+0x18b8e],0x1        # 209f0 <dlopen@plt+0x43e0>
    7e62:	mov    rax,QWORD PTR [rip+0x16087]        # 1def0 <dlopen@plt+0x18e0>
    7e69:	cmp    DWORD PTR [rax],0x4
    7e6c:	ja     7e92 <decrypt.cb877afcdd0c01fb@@Base-0x2a3e>
    7e6e:	xor    eax,eax
    7e70:	call   a8c0 <decrypt.cb877afcdd0c01fb@@Base-0x10>
    7e75:	lea    rsi,[rip+0xffffffffffffebe2]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    7e7c:	lea    rdx,[rip+0xffffffffffffec48]        # 6acb <decrypt.cb877afcdd0c01fb@@Base-0x3e05>
    7e83:	mov    edi,0x4
    7e88:	mov    rcx,rax
    7e8b:	xor    eax,eax
    7e8d:	call   1c180 <__android_log_print@plt>
    7e92:	cmp    DWORD PTR [rip+0x17307],0x0        # 1f1a0 <dlopen@plt+0x2b90>
    7e99:	je     7ecd <decrypt.cb877afcdd0c01fb@@Base-0x2a03>
    7e9b:	lea    rdi,[rsp+0x10]
    7ea0:	call   1c200 <sigemptyset@plt>
    7ea5:	test   eax,eax
    7ea7:	jne    7ed7 <decrypt.cb877afcdd0c01fb@@Base-0x29f9>
    7ea9:	lea    rax,[rip+0x9e0]        # 8890 <decrypt.cb877afcdd0c01fb@@Base-0x2040>
    7eb0:	mov    QWORD PTR [rsp+0x8],rax
    7eb5:	lea    rdx,[rip+0x18be4]        # 20aa0 <dlopen@plt+0x4490>
    7ebc:	mov    rsi,rsp
    7ebf:	mov    edi,0xb
    7ec4:	call   1c210 <sigaction@plt>
    7ec9:	test   eax,eax
    7ecb:	jne    7ed7 <decrypt.cb877afcdd0c01fb@@Base-0x29f9>
    7ecd:	mov    DWORD PTR [rip+0x18b45],0x1        # 20a1c <dlopen@plt+0x440c>
    7ed7:	lea    rdi,[rip+0x18b16]        # 209f4 <dlopen@plt+0x43e4>
    7ede:	call   1c1d0 <pthread_mutex_unlock@plt>
    7ee3:	mov    ebp,0x3e9
    7ee8:	cmp    DWORD PTR [rip+0x18b2d],0x0        # 20a1c <dlopen@plt+0x440c>
    7eef:	je     7fb6 <decrypt.cb877afcdd0c01fb@@Base-0x291a>
    7ef5:	test   ebx,ebx
    7ef7:	je     7f52 <decrypt.cb877afcdd0c01fb@@Base-0x297e>
    7ef9:	cmp    DWORD PTR [rip+0x18b90],0x0        # 20a90 <dlopen@plt+0x4480>
    7f00:	jne    7f7e <decrypt.cb877afcdd0c01fb@@Base-0x2952>
    7f02:	lea    rdi,[rip+0x18aeb]        # 209f4 <dlopen@plt+0x43e4>
    7f09:	call   1c1c0 <pthread_mutex_lock@plt>
    7f0e:	cmp    DWORD PTR [rip+0x18b7b],0x0        # 20a90 <dlopen@plt+0x4480>
    7f15:	jne    7f72 <decrypt.cb877afcdd0c01fb@@Base-0x295e>
    7f17:	mov    DWORD PTR [rip+0x18b6f],0x1        # 20a90 <dlopen@plt+0x4480>
    7f21:	mov    DWORD PTR [rip+0x18b55],0x1        # 20a80 <dlopen@plt+0x4470>
    7f2b:	lea    rdi,[rip+0x18b56]        # 20a88 <dlopen@plt+0x4478>
    7f32:	lea    rdx,[rip+0x987]        # 88c0 <decrypt.cb877afcdd0c01fb@@Base-0x2010>
    7f39:	xor    esi,esi
    7f3b:	xor    ecx,ecx
    7f3d:	call   1c220 <pthread_create@plt>
    7f42:	test   eax,eax
    7f44:	je     7f68 <decrypt.cb877afcdd0c01fb@@Base-0x2968>
    7f46:	mov    DWORD PTR [rip+0x18b30],0x0        # 20a80 <dlopen@plt+0x4470>
    7f50:	jmp    7f72 <decrypt.cb877afcdd0c01fb@@Base-0x295e>
    7f52:	lea    rbx,[rip+0x18aff]        # 20a58 <dlopen@plt+0x4448>
    7f59:	mov    rdi,rbx
    7f5c:	call   1c1c0 <pthread_mutex_lock@plt>
    7f61:	call   8990 <decrypt.cb877afcdd0c01fb@@Base-0x1f40>
    7f66:	jmp    7fac <decrypt.cb877afcdd0c01fb@@Base-0x2924>
    7f68:	mov    DWORD PTR [rip+0x18aae],0x1        # 20a20 <dlopen@plt+0x4410>
    7f72:	lea    rdi,[rip+0x18a7b]        # 209f4 <dlopen@plt+0x43e4>
    7f79:	call   1c1d0 <pthread_mutex_unlock@plt>
    7f7e:	cmp    DWORD PTR [rip+0x18a9b],0x0        # 20a20 <dlopen@plt+0x4410>
    7f85:	je     7fb6 <decrypt.cb877afcdd0c01fb@@Base-0x291a>
    7f87:	lea    rbx,[rip+0x18a66]        # 209f4 <dlopen@plt+0x43e4>
    7f8e:	mov    rdi,rbx
    7f91:	call   1c1c0 <pthread_mutex_lock@plt>
    7f96:	mov    DWORD PTR [rip+0x18a84],0x1        # 20a24 <dlopen@plt+0x4414>
    7fa0:	lea    rdi,[rip+0x18a81]        # 20a28 <dlopen@plt+0x4418>
    7fa7:	call   1c230 <pthread_cond_signal@plt>
    7fac:	mov    rdi,rbx
    7faf:	call   1c1d0 <pthread_mutex_unlock@plt>
    7fb4:	xor    ebp,ebp
    7fb6:	mov    rax,QWORD PTR fs:0x28
    7fbf:	cmp    rax,QWORD PTR [rsp+0x20]
    7fc4:	jne    7fcf <decrypt.cb877afcdd0c01fb@@Base-0x2901>
    7fc6:	mov    eax,ebp
    7fc8:	add    rsp,0x28
    7fcc:	pop    rbx
    7fcd:	pop    rbp
    7fce:	ret
    7fcf:	call   1c1f0 <__stack_chk_fail@plt>
    7fd4:	int3
    7fd5:	int3
    7fd6:	int3
    7fd7:	int3
    7fd8:	int3
    7fd9:	int3
    7fda:	int3
    7fdb:	int3
    7fdc:	int3
    7fdd:	int3
    7fde:	int3
    7fdf:	int3
    7fe0:	push   r14
    7fe2:	push   rbx
    7fe3:	push   rax
    7fe4:	cmp    DWORD PTR [rip+0x18a35],0x0        # 20a20 <dlopen@plt+0x4410>
    7feb:	je     8032 <decrypt.cb877afcdd0c01fb@@Base-0x289e>
    7fed:	lea    rbx,[rip+0x18a00]        # 209f4 <dlopen@plt+0x43e4>
    7ff4:	mov    rdi,rbx
    7ff7:	call   1c1c0 <pthread_mutex_lock@plt>
    7ffc:	mov    DWORD PTR [rip+0x18a7a],0x0        # 20a80 <dlopen@plt+0x4470>
    8006:	lea    rdi,[rip+0x18a1b]        # 20a28 <dlopen@plt+0x4418>
    800d:	call   1c230 <pthread_cond_signal@plt>
    8012:	mov    rdi,rbx
    8015:	call   1c1d0 <pthread_mutex_unlock@plt>
    801a:	mov    rdi,QWORD PTR [rip+0x18a67]        # 20a88 <dlopen@plt+0x4478>
    8021:	xor    esi,esi
    8023:	call   1c240 <pthread_join@plt>
    8028:	mov    DWORD PTR [rip+0x189ee],0x0        # 20a20 <dlopen@plt+0x4410>
    8032:	mov    DWORD PTR [rip+0x18a54],0x0        # 20a90 <dlopen@plt+0x4480>
    803c:	cmp    DWORD PTR [rip+0x189d9],0x0        # 20a1c <dlopen@plt+0x440c>
    8043:	je     806b <decrypt.cb877afcdd0c01fb@@Base-0x2865>
    8045:	cmp    DWORD PTR [rip+0x17154],0x0        # 1f1a0 <dlopen@plt+0x2b90>
    804c:	je     8061 <decrypt.cb877afcdd0c01fb@@Base-0x286f>
    804e:	lea    rsi,[rip+0x18a4b]        # 20aa0 <dlopen@plt+0x4490>
    8055:	mov    edi,0xb
    805a:	xor    edx,edx
    805c:	call   1c210 <sigaction@plt>
    8061:	mov    DWORD PTR [rip+0x189b1],0x0        # 20a1c <dlopen@plt+0x440c>
    806b:	mov    DWORD PTR [rip+0x1897b],0x0        # 209f0 <dlopen@plt+0x43e0>
    8075:	lea    rdi,[rip+0x18978]        # 209f4 <dlopen@plt+0x43e4>
    807c:	call   1c1c0 <pthread_mutex_lock@plt>
    8081:	lea    rdi,[rip+0x189d0]        # 20a58 <dlopen@plt+0x4448>
    8088:	call   1c1c0 <pthread_mutex_lock@plt>
    808d:	lea    rax,[rip+0x18a04]        # 20a98 <dlopen@plt+0x4488>
    8094:	xor    ecx,ecx
    8096:	cs nop WORD PTR [rax+rax*1+0x0]
    80a0:	mov    r14,rcx
    80a3:	mov    rcx,QWORD PTR [rax]
    80a6:	lea    rax,[rcx+0xc0]
    80ad:	test   rcx,rcx
    80b0:	jne    80a0 <decrypt.cb877afcdd0c01fb@@Base-0x2830>
    80b2:	test   r14,r14
    80b5:	jne    80d4 <decrypt.cb877afcdd0c01fb@@Base-0x27fc>
    80b7:	jmp    815b <decrypt.cb877afcdd0c01fb@@Base-0x2775>
    80bc:	nop    DWORD PTR [rax+0x0]
    80c0:	mov    rdi,r14
    80c3:	call   1c1e0 <free@plt>
    80c8:	mov    r14,rbx
    80cb:	test   rbx,rbx
    80ce:	je     815b <decrypt.cb877afcdd0c01fb@@Base-0x2775>
    80d4:	mov    rax,QWORD PTR [r14+0xc8]
    80db:	test   rax,rax
    80de:	je     8100 <decrypt.cb877afcdd0c01fb@@Base-0x27d0>
    80e0:	mov    rbx,rax
    80e3:	mov    rax,QWORD PTR [rax+0xc0]
    80ea:	test   rax,rax
    80ed:	jne    80e0 <decrypt.cb877afcdd0c01fb@@Base-0x27f0>
    80ef:	jmp    813d <decrypt.cb877afcdd0c01fb@@Base-0x2793>
    80f1:	cs nop WORD PTR [rax+rax*1+0x0]
    80fb:	nop    DWORD PTR [rax+rax*1+0x0]
    8100:	mov    rbx,QWORD PTR [r14+0xd0]
    8107:	test   rbx,rbx
    810a:	je     813b <decrypt.cb877afcdd0c01fb@@Base-0x2795>
    810c:	cmp    QWORD PTR [rbx+0xc0],r14
    8113:	je     813d <decrypt.cb877afcdd0c01fb@@Base-0x2793>
    8115:	mov    rax,r14
    8118:	nop    DWORD PTR [rax+rax*1+0x0]
    8120:	cmp    rax,QWORD PTR [rbx+0xc8]
    8127:	jne    813d <decrypt.cb877afcdd0c01fb@@Base-0x2793>
    8129:	mov    rax,rbx
    812c:	mov    rcx,QWORD PTR [rbx+0xd0]
    8133:	mov    rbx,rcx
    8136:	test   rcx,rcx
    8139:	jne    8120 <decrypt.cb877afcdd0c01fb@@Base-0x27b0>
    813b:	xor    ebx,ebx
    813d:	mov    rdi,r14
    8140:	call   8230 <decrypt.cb877afcdd0c01fb@@Base-0x26a0>
    8145:	mov    rdi,QWORD PTR [r14]
    8148:	test   rdi,rdi
    814b:	je     80c0 <decrypt.cb877afcdd0c01fb@@Base-0x2810>
    8151:	call   1c1e0 <free@plt>
    8156:	jmp    80c0 <decrypt.cb877afcdd0c01fb@@Base-0x2810>
    815b:	mov    rbx,QWORD PTR [rip+0x1701e]        # 1f180 <dlopen@plt+0x2b70>
    8162:	test   rbx,rbx
    8165:	jne    819b <decrypt.cb877afcdd0c01fb@@Base-0x2735>
    8167:	jmp    81b2 <decrypt.cb877afcdd0c01fb@@Base-0x271e>
    8169:	nop    DWORD PTR [rax+0x0]
    8170:	mov    QWORD PTR [rip+0x17011],rax        # 1f188 <dlopen@plt+0x2b78>
    8177:	mov    QWORD PTR [rax],r14
    817a:	mov    rdi,rbx
    817d:	call   1c250 <regfree@plt>
    8182:	mov    rdi,QWORD PTR [rbx+0x20]
    8186:	call   1c1e0 <free@plt>
    818b:	mov    rdi,rbx
    818e:	call   1c1e0 <free@plt>
    8193:	mov    rbx,r14
    8196:	test   r14,r14
    8199:	je     81b2 <decrypt.cb877afcdd0c01fb@@Base-0x271e>
    819b:	mov    r14,QWORD PTR [rbx+0x38]
    819f:	mov    rax,QWORD PTR [rbx+0x40]
    81a3:	test   r14,r14
    81a6:	je     8170 <decrypt.cb877afcdd0c01fb@@Base-0x2760>
    81a8:	mov    QWORD PTR [r14+0x40],rax
    81ac:	mov    rax,QWORD PTR [rbx+0x40]
    81b0:	jmp    8177 <decrypt.cb877afcdd0c01fb@@Base-0x2759>
    81b2:	mov    rbx,QWORD PTR [rip+0x16fd7]        # 1f190 <dlopen@plt+0x2b80>
    81b9:	test   rbx,rbx
    81bc:	jne    81eb <decrypt.cb877afcdd0c01fb@@Base-0x26e5>
    81be:	jmp    8202 <decrypt.cb877afcdd0c01fb@@Base-0x26ce>
    81c0:	mov    QWORD PTR [rip+0x16fd1],rax        # 1f198 <dlopen@plt+0x2b88>
    81c7:	mov    QWORD PTR [rax],r14
    81ca:	mov    rdi,rbx
    81cd:	call   1c250 <regfree@plt>
    81d2:	mov    rdi,QWORD PTR [rbx+0x20]
    81d6:	call   1c1e0 <free@plt>
    81db:	mov    rdi,rbx
    81de:	call   1c1e0 <free@plt>
    81e3:	mov    rbx,r14
    81e6:	test   r14,r14
    81e9:	je     8202 <decrypt.cb877afcdd0c01fb@@Base-0x26ce>
    81eb:	mov    r14,QWORD PTR [rbx+0x28]
    81ef:	mov    rax,QWORD PTR [rbx+0x30]
    81f3:	test   r14,r14
    81f6:	je     81c0 <decrypt.cb877afcdd0c01fb@@Base-0x2710>
    81f8:	mov    QWORD PTR [r14+0x30],rax
    81fc:	mov    rax,QWORD PTR [rbx+0x30]
    8200:	jmp    81c7 <decrypt.cb877afcdd0c01fb@@Base-0x2709>
    8202:	lea    rdi,[rip+0x1884f]        # 20a58 <dlopen@plt+0x4448>
    8209:	call   1c1d0 <pthread_mutex_unlock@plt>
    820e:	lea    rdi,[rip+0x187df]        # 209f4 <dlopen@plt+0x43e4>
    8215:	add    rsp,0x8
    8219:	pop    rbx
    821a:	pop    r14
    821c:	jmp    1c1d0 <pthread_mutex_unlock@plt>
    8221:	int3
    8222:	int3
    8223:	int3
    8224:	int3
    8225:	int3
    8226:	int3
    8227:	int3
    8228:	int3
    8229:	int3
    822a:	int3
    822b:	int3
    822c:	int3
    822d:	int3
    822e:	int3
    822f:	int3
    8230:	push   rbx
    8231:	mov    rax,QWORD PTR [rdi+0xc0]
    8238:	mov    rdx,QWORD PTR [rdi+0xc8]
    823f:	test   rax,rax
    8242:	je     835a <decrypt.cb877afcdd0c01fb@@Base-0x2576>
    8248:	test   rdx,rdx
    824b:	je     8372 <decrypt.cb877afcdd0c01fb@@Base-0x255e>
    8251:	lea    r9,[rdi+0xc0]
    8258:	nop    DWORD PTR [rax+rax*1+0x0]
    8260:	mov    rsi,rdx
    8263:	mov    rdx,QWORD PTR [rdx+0xc0]
    826a:	test   rdx,rdx
    826d:	jne    8260 <decrypt.cb877afcdd0c01fb@@Base-0x2670>
    826f:	mov    rax,QWORD PTR [rsi+0xc8]
    8276:	mov    rcx,QWORD PTR [rsi+0xd0]
    827d:	mov    r8d,DWORD PTR [rsi+0xd8]
    8284:	test   rax,rax
    8287:	je     8290 <decrypt.cb877afcdd0c01fb@@Base-0x2640>
    8289:	mov    QWORD PTR [rax+0xd0],rcx
    8290:	lea    r10,[rsi+0xc0]
    8297:	lea    r11,[rip+0x187fa]        # 20a98 <dlopen@plt+0x4488>
    829e:	mov    rdx,r11
    82a1:	test   rcx,rcx
    82a4:	je     82bf <decrypt.cb877afcdd0c01fb@@Base-0x2611>
    82a6:	lea    rbx,[rcx+0xc0]
    82ad:	lea    rdx,[rcx+0xc8]
    82b4:	cmp    QWORD PTR [rcx+0xc0],rsi
    82bb:	cmove  rdx,rbx
    82bf:	mov    QWORD PTR [rdx],rax
    82c2:	cmp    QWORD PTR [rsi+0xd0],rdi
    82c9:	cmove  rcx,rsi
    82cd:	movups xmm0,XMMWORD PTR [r9]
    82d1:	movups xmm1,XMMWORD PTR [r9+0x10]
    82d6:	movups XMMWORD PTR [r10+0x10],xmm1
    82db:	movups XMMWORD PTR [r10],xmm0
    82df:	mov    rdx,QWORD PTR [rdi+0xd0]
    82e6:	test   rdx,rdx
    82e9:	je     8304 <decrypt.cb877afcdd0c01fb@@Base-0x25cc>
    82eb:	cmp    QWORD PTR [rdx+0xc0],rdi
    82f2:	lea    rbx,[rdx+0xc0]
    82f9:	lea    r11,[rdx+0xc8]
    8300:	cmove  r11,rbx
    8304:	mov    QWORD PTR [r11],rsi
    8307:	mov    rdx,QWORD PTR [rdi+0xc0]
    830e:	mov    QWORD PTR [rdx+0xd0],rsi
    8315:	mov    rdx,QWORD PTR [rdi+0xc8]
    831c:	test   rdx,rdx
    831f:	je     8328 <decrypt.cb877afcdd0c01fb@@Base-0x25a8>
    8321:	mov    QWORD PTR [rdx+0xd0],rsi
    8328:	test   rcx,rcx
    832b:	je     83c7 <decrypt.cb877afcdd0c01fb@@Base-0x2509>
    8331:	mov    rdx,rcx
    8334:	cs nop WORD PTR [rax+rax*1+0x0]
    833e:	xchg   ax,ax
    8340:	mov    rdx,QWORD PTR [rdx+0xd0]
    8347:	test   rdx,rdx
    834a:	jne    8340 <decrypt.cb877afcdd0c01fb@@Base-0x2590>
    834c:	test   r8d,r8d
    834f:	jne    8886 <decrypt.cb877afcdd0c01fb@@Base-0x204a>
    8355:	jmp    83f1 <decrypt.cb877afcdd0c01fb@@Base-0x24df>
    835a:	mov    rcx,QWORD PTR [rdi+0xd0]
    8361:	mov    r8d,DWORD PTR [rdi+0xd8]
    8368:	test   rdx,rdx
    836b:	je     83b9 <decrypt.cb877afcdd0c01fb@@Base-0x2517>
    836d:	mov    rax,rdx
    8370:	jmp    8380 <decrypt.cb877afcdd0c01fb@@Base-0x2550>
    8372:	mov    rcx,QWORD PTR [rdi+0xd0]
    8379:	mov    r8d,DWORD PTR [rdi+0xd8]
    8380:	mov    QWORD PTR [rax+0xd0],rcx
    8387:	test   rcx,rcx
    838a:	je     83c0 <decrypt.cb877afcdd0c01fb@@Base-0x2510>
    838c:	cmp    QWORD PTR [rcx+0xc0],rdi
    8393:	je     83a7 <decrypt.cb877afcdd0c01fb@@Base-0x2529>
    8395:	mov    QWORD PTR [rcx+0xc8],rax
    839c:	test   r8d,r8d
    839f:	jne    8886 <decrypt.cb877afcdd0c01fb@@Base-0x204a>
    83a5:	jmp    83f1 <decrypt.cb877afcdd0c01fb@@Base-0x24df>
    83a7:	mov    QWORD PTR [rcx+0xc0],rax
    83ae:	test   r8d,r8d
    83b1:	jne    8886 <decrypt.cb877afcdd0c01fb@@Base-0x204a>
    83b7:	jmp    83f1 <decrypt.cb877afcdd0c01fb@@Base-0x24df>
    83b9:	xor    eax,eax
    83bb:	test   rcx,rcx
    83be:	jne    838c <decrypt.cb877afcdd0c01fb@@Base-0x2544>
    83c0:	mov    QWORD PTR [rip+0x186d1],rax        # 20a98 <dlopen@plt+0x4488>
    83c7:	xor    ecx,ecx
    83c9:	test   r8d,r8d
    83cc:	jne    8886 <decrypt.cb877afcdd0c01fb@@Base-0x204a>
    83d2:	jmp    83f1 <decrypt.cb877afcdd0c01fb@@Base-0x24df>
    83d4:	cs nop WORD PTR [rax+rax*1+0x0]
    83de:	xchg   ax,ax
    83e0:	mov    DWORD PTR [rcx+0xd8],0x1
    83ea:	mov    rcx,QWORD PTR [rax+0xd0]
    83f1:	mov    rsi,rax
    83f4:	mov    rax,rcx
    83f7:	test   rsi,rsi
    83fa:	je     8409 <decrypt.cb877afcdd0c01fb@@Base-0x24c7>
    83fc:	cmp    DWORD PTR [rsi+0xd8],0x0
    8403:	jne    887c <decrypt.cb877afcdd0c01fb@@Base-0x2054>
    8409:	mov    rdx,QWORD PTR [rip+0x18688]        # 20a98 <dlopen@plt+0x4488>
    8410:	cmp    rsi,rdx
    8413:	je     8877 <decrypt.cb877afcdd0c01fb@@Base-0x2059>
    8419:	mov    rcx,QWORD PTR [rax+0xc0]
    8420:	cmp    rcx,rsi
    8423:	je     84a0 <decrypt.cb877afcdd0c01fb@@Base-0x2430>
    8425:	cmp    DWORD PTR [rcx+0xd8],0x1
    842c:	jne    8544 <decrypt.cb877afcdd0c01fb@@Base-0x238c>
    8432:	mov    DWORD PTR [rcx+0xd8],0x0
    843c:	mov    DWORD PTR [rax+0xd8],0x1
    8446:	mov    rsi,QWORD PTR [rcx+0xc8]
    844d:	mov    QWORD PTR [rax+0xc0],rsi
    8454:	test   rsi,rsi
    8457:	je     8460 <decrypt.cb877afcdd0c01fb@@Base-0x2470>
    8459:	mov    QWORD PTR [rsi+0xd0],rax
    8460:	mov    rdi,QWORD PTR [rax+0xd0]
    8467:	mov    QWORD PTR [rcx+0xd0],rdi
    846e:	test   rdi,rdi
    8471:	je     8519 <decrypt.cb877afcdd0c01fb@@Base-0x23b7>
    8477:	mov    rdi,QWORD PTR [rax+0xd0]
    847e:	cmp    rax,QWORD PTR [rdi+0xc0]
    8485:	je     8525 <decrypt.cb877afcdd0c01fb@@Base-0x23ab>
    848b:	mov    QWORD PTR [rdi+0xc8],rcx
    8492:	jmp    8533 <decrypt.cb877afcdd0c01fb@@Base-0x239d>
    8497:	nop    WORD PTR [rax+rax*1+0x0]
    84a0:	mov    rcx,QWORD PTR [rax+0xc8]
    84a7:	cmp    DWORD PTR [rcx+0xd8],0x1
    84ae:	jne    85a0 <decrypt.cb877afcdd0c01fb@@Base-0x2330>
    84b4:	mov    DWORD PTR [rcx+0xd8],0x0
    84be:	mov    DWORD PTR [rax+0xd8],0x1
    84c8:	mov    rsi,QWORD PTR [rcx+0xc0]
    84cf:	mov    QWORD PTR [rax+0xc8],rsi
    84d6:	test   rsi,rsi
    84d9:	je     84e2 <decrypt.cb877afcdd0c01fb@@Base-0x23ee>
    84db:	mov    QWORD PTR [rsi+0xd0],rax
    84e2:	mov    rdi,QWORD PTR [rax+0xd0]
    84e9:	mov    QWORD PTR [rcx+0xd0],rdi
    84f0:	test   rdi,rdi
    84f3:	je     857c <decrypt.cb877afcdd0c01fb@@Base-0x2354>
    84f9:	mov    rdi,QWORD PTR [rax+0xd0]
    8500:	cmp    rax,QWORD PTR [rdi+0xc0]
    8507:	je     8588 <decrypt.cb877afcdd0c01fb@@Base-0x2348>
    8509:	mov    QWORD PTR [rdi+0xc8],rcx
    8510:	mov    rsi,QWORD PTR [rax+0xc8]
    8517:	jmp    858f <decrypt.cb877afcdd0c01fb@@Base-0x2341>
    8519:	mov    QWORD PTR [rip+0x18578],rcx        # 20a98 <dlopen@plt+0x4488>
    8520:	mov    rdx,rcx
    8523:	jmp    8533 <decrypt.cb877afcdd0c01fb@@Base-0x239d>
    8525:	mov    QWORD PTR [rdi+0xc0],rcx
    852c:	mov    rsi,QWORD PTR [rax+0xc0]
    8533:	mov    QWORD PTR [rcx+0xc8],rax
    853a:	mov    QWORD PTR [rax+0xd0],rcx
    8541:	mov    rcx,rsi
    8544:	mov    rdi,QWORD PTR [rcx+0xc0]
    854b:	test   rdi,rdi
    854e:	je     855d <decrypt.cb877afcdd0c01fb@@Base-0x2373>
    8550:	cmp    DWORD PTR [rdi+0xd8],0x0
    8557:	jne    85e2 <decrypt.cb877afcdd0c01fb@@Base-0x22ee>
    855d:	mov    rsi,QWORD PTR [rcx+0xc8]
    8564:	test   rsi,rsi
    8567:	je     83e0 <decrypt.cb877afcdd0c01fb@@Base-0x24f0>
    856d:	cmp    DWORD PTR [rsi+0xd8],0x0
    8574:	je     83e0 <decrypt.cb877afcdd0c01fb@@Base-0x24f0>
    857a:	jmp    85d4 <decrypt.cb877afcdd0c01fb@@Base-0x22fc>
    857c:	mov    QWORD PTR [rip+0x18515],rcx        # 20a98 <dlopen@plt+0x4488>
    8583:	mov    rdx,rcx
    8586:	jmp    858f <decrypt.cb877afcdd0c01fb@@Base-0x2341>
    8588:	mov    QWORD PTR [rdi+0xc0],rcx
    858f:	mov    QWORD PTR [rcx+0xc0],rax
    8596:	mov    QWORD PTR [rax+0xd0],rcx
    859d:	mov    rcx,rsi
    85a0:	mov    rsi,QWORD PTR [rcx+0xc0]
    85a7:	test   rsi,rsi
    85aa:	je     85b5 <decrypt.cb877afcdd0c01fb@@Base-0x231b>
    85ac:	cmp    DWORD PTR [rsi+0xd8],0x0
    85b3:	jne    85fd <decrypt.cb877afcdd0c01fb@@Base-0x22d3>
    85b5:	mov    rdi,QWORD PTR [rcx+0xc8]
    85bc:	test   rdi,rdi
    85bf:	je     83e0 <decrypt.cb877afcdd0c01fb@@Base-0x24f0>
    85c5:	cmp    DWORD PTR [rdi+0xd8],0x0
    85cc:	je     83e0 <decrypt.cb877afcdd0c01fb@@Base-0x24f0>
    85d2:	jmp    861a <decrypt.cb877afcdd0c01fb@@Base-0x22b6>
    85d4:	test   rdi,rdi
    85d7:	je     8635 <decrypt.cb877afcdd0c01fb@@Base-0x229b>
    85d9:	cmp    DWORD PTR [rdi+0xd8],0x0
    85e0:	je     8635 <decrypt.cb877afcdd0c01fb@@Base-0x229b>
    85e2:	mov    esi,DWORD PTR [rax+0xd8]
    85e8:	mov    DWORD PTR [rcx+0xd8],esi
    85ee:	mov    DWORD PTR [rax+0xd8],0x0
    85f8:	jmp    874a <decrypt.cb877afcdd0c01fb@@Base-0x2186>
    85fd:	mov    rdi,QWORD PTR [rcx+0xc8]
    8604:	test   rdi,rdi
    8607:	je     869c <decrypt.cb877afcdd0c01fb@@Base-0x2234>
    860d:	cmp    DWORD PTR [rdi+0xd8],0x0
    8614:	je     869c <decrypt.cb877afcdd0c01fb@@Base-0x2234>
    861a:	mov    esi,DWORD PTR [rax+0xd8]
    8620:	mov    DWORD PTR [rcx+0xd8],esi
    8626:	mov    DWORD PTR [rax+0xd8],0x0
    8630:	jmp    8800 <decrypt.cb877afcdd0c01fb@@Base-0x20d0>
    8635:	mov    DWORD PTR [rsi+0xd8],0x0
    863f:	mov    DWORD PTR [rcx+0xd8],0x1
    8649:	mov    rdi,QWORD PTR [rsi+0xc0]
    8650:	mov    QWORD PTR [rcx+0xc8],rdi
    8657:	test   rdi,rdi
    865a:	je     8663 <decrypt.cb877afcdd0c01fb@@Base-0x226d>
    865c:	mov    QWORD PTR [rdi+0xd0],rcx
    8663:	mov    rdi,QWORD PTR [rcx+0xd0]
    866a:	mov    QWORD PTR [rsi+0xd0],rdi
    8671:	test   rdi,rdi
    8674:	je     8706 <decrypt.cb877afcdd0c01fb@@Base-0x21ca>
    867a:	mov    rdi,QWORD PTR [rcx+0xd0]
    8681:	cmp    rcx,QWORD PTR [rdi+0xc0]
    8688:	lea    rbx,[rdi+0xc0]
    868f:	lea    rdi,[rdi+0xc8]
    8696:	cmove  rdi,rbx
    869a:	jmp    8710 <decrypt.cb877afcdd0c01fb@@Base-0x21c0>
    869c:	mov    DWORD PTR [rsi+0xd8],0x0
    86a6:	mov    DWORD PTR [rcx+0xd8],0x1
    86b0:	mov    rdi,QWORD PTR [rsi+0xc8]
    86b7:	mov    QWORD PTR [rcx+0xc0],rdi
    86be:	test   rdi,rdi
    86c1:	je     86ca <decrypt.cb877afcdd0c01fb@@Base-0x2206>
    86c3:	mov    QWORD PTR [rdi+0xd0],rcx
    86ca:	mov    rdi,QWORD PTR [rcx+0xd0]
    86d1:	mov    QWORD PTR [rsi+0xd0],rdi
    86d8:	test   rdi,rdi
    86db:	je     87bc <decrypt.cb877afcdd0c01fb@@Base-0x2114>
    86e1:	mov    rdi,QWORD PTR [rcx+0xd0]
    86e8:	cmp    rcx,QWORD PTR [rdi+0xc0]
    86ef:	lea    rbx,[rdi+0xc0]
    86f6:	lea    rdi,[rdi+0xc8]
    86fd:	cmove  rdi,rbx
    8701:	jmp    87c6 <decrypt.cb877afcdd0c01fb@@Base-0x210a>
    8706:	lea    rdi,[rip+0x1838b]        # 20a98 <dlopen@plt+0x4488>
    870d:	mov    rdx,rsi
    8710:	mov    QWORD PTR [rdi],rsi
    8713:	mov    QWORD PTR [rsi+0xc0],rcx
    871a:	mov    QWORD PTR [rcx+0xd0],rsi
    8721:	mov    rcx,QWORD PTR [rax+0xc0]
    8728:	mov    rdi,QWORD PTR [rcx+0xc0]
    872f:	mov    esi,DWORD PTR [rax+0xd8]
    8735:	mov    DWORD PTR [rcx+0xd8],esi
    873b:	mov    DWORD PTR [rax+0xd8],0x0
    8745:	test   rdi,rdi
    8748:	je     8754 <decrypt.cb877afcdd0c01fb@@Base-0x217c>
    874a:	mov    DWORD PTR [rdi+0xd8],0x0
    8754:	mov    rsi,QWORD PTR [rcx+0xc8]
    875b:	mov    QWORD PTR [rax+0xc0],rsi
    8762:	test   rsi,rsi
    8765:	je     876e <decrypt.cb877afcdd0c01fb@@Base-0x2162>
    8767:	mov    QWORD PTR [rsi+0xd0],rax
    876e:	mov    rsi,QWORD PTR [rax+0xd0]
    8775:	mov    QWORD PTR [rcx+0xd0],rsi
    877c:	test   rsi,rsi
    877f:	je     87a3 <decrypt.cb877afcdd0c01fb@@Base-0x212d>
    8781:	mov    rsi,QWORD PTR [rax+0xd0]
    8788:	cmp    rax,QWORD PTR [rsi+0xc0]
    878f:	lea    rdi,[rsi+0xc0]
    8796:	lea    rsi,[rsi+0xc8]
    879d:	cmove  rsi,rdi
    87a1:	jmp    87ad <decrypt.cb877afcdd0c01fb@@Base-0x2123>
    87a3:	lea    rsi,[rip+0x182ee]        # 20a98 <dlopen@plt+0x4488>
    87aa:	mov    rdx,rcx
    87ad:	mov    QWORD PTR [rsi],rcx
    87b0:	mov    QWORD PTR [rcx+0xc8],rax
    87b7:	jmp    886d <decrypt.cb877afcdd0c01fb@@Base-0x2063>
    87bc:	lea    rdi,[rip+0x182d5]        # 20a98 <dlopen@plt+0x4488>
    87c3:	mov    rdx,rsi
    87c6:	mov    QWORD PTR [rdi],rsi
    87c9:	mov    QWORD PTR [rsi+0xc8],rcx
    87d0:	mov    QWORD PTR [rcx+0xd0],rsi
    87d7:	mov    rcx,QWORD PTR [rax+0xc8]
    87de:	mov    rdi,QWORD PTR [rcx+0xc8]
    87e5:	mov    esi,DWORD PTR [rax+0xd8]
    87eb:	mov    DWORD PTR [rcx+0xd8],esi
    87f1:	mov    DWORD PTR [rax+0xd8],0x0
    87fb:	test   rdi,rdi
    87fe:	je     880a <decrypt.cb877afcdd0c01fb@@Base-0x20c6>
    8800:	mov    DWORD PTR [rdi+0xd8],0x0
    880a:	mov    rsi,QWORD PTR [rcx+0xc0]
    8811:	mov    QWORD PTR [rax+0xc8],rsi
    8818:	test   rsi,rsi
    881b:	je     8824 <decrypt.cb877afcdd0c01fb@@Base-0x20ac>
    881d:	mov    QWORD PTR [rsi+0xd0],rax
    8824:	mov    rsi,QWORD PTR [rax+0xd0]
    882b:	mov    QWORD PTR [rcx+0xd0],rsi
    8832:	test   rsi,rsi
    8835:	je     8859 <decrypt.cb877afcdd0c01fb@@Base-0x2077>
    8837:	mov    rsi,QWORD PTR [rax+0xd0]
    883e:	cmp    rax,QWORD PTR [rsi+0xc0]
    8845:	lea    rdi,[rsi+0xc0]
    884c:	lea    rsi,[rsi+0xc8]
    8853:	cmove  rsi,rdi
    8857:	jmp    8863 <decrypt.cb877afcdd0c01fb@@Base-0x206d>
    8859:	lea    rsi,[rip+0x18238]        # 20a98 <dlopen@plt+0x4488>
    8860:	mov    rdx,rcx
    8863:	mov    QWORD PTR [rsi],rcx
    8866:	mov    QWORD PTR [rcx+0xc0],rax
    886d:	mov    QWORD PTR [rax+0xd0],rcx
    8874:	mov    rsi,rdx
    8877:	test   rsi,rsi
    887a:	je     8886 <decrypt.cb877afcdd0c01fb@@Base-0x204a>
    887c:	mov    DWORD PTR [rsi+0xd8],0x0
    8886:	pop    rbx
    8887:	ret
    8888:	int3
    8889:	int3
    888a:	int3
    888b:	int3
    888c:	int3
    888d:	int3
    888e:	int3
    888f:	int3
    8890:	push   rax
    8891:	cmp    DWORD PTR [rip+0x18228],0x0        # 20ac0 <dlopen@plt+0x44b0>
    8898:	jne    88ae <decrypt.cb877afcdd0c01fb@@Base-0x2022>
    889a:	lea    rsi,[rip+0x181ff]        # 20aa0 <dlopen@plt+0x4490>
    88a1:	mov    edi,0xb
    88a6:	xor    edx,edx
    88a8:	pop    rax
    88a9:	jmp    1c210 <sigaction@plt>
    88ae:	lea    rdi,[rip+0x1821b]        # 20ad0 <dlopen@plt+0x44c0>
    88b5:	mov    esi,0x1
    88ba:	call   1c260 <siglongjmp@plt>
    88bf:	int3
    88c0:	push   r15
    88c2:	push   r14
    88c4:	push   rbx
    88c5:	call   1c270 <pthread_self@plt>
    88ca:	lea    rsi,[rip+0xffffffffffffdfc0]        # 6891 <decrypt.cb877afcdd0c01fb@@Base-0x403f>
    88d1:	mov    rdi,rax
    88d4:	call   1c280 <pthread_setname_np@plt>
    88d9:	cmp    DWORD PTR [rip+0x181a0],0x0        # 20a80 <dlopen@plt+0x4470>
    88e0:	je     8984 <decrypt.cb877afcdd0c01fb@@Base-0x1f4c>
    88e6:	lea    rbx,[rip+0x18107]        # 209f4 <dlopen@plt+0x43e4>
    88ed:	lea    r14,[rip+0x18134]        # 20a28 <dlopen@plt+0x4418>
    88f4:	lea    r15,[rip+0x1815d]        # 20a58 <dlopen@plt+0x4448>
    88fb:	nop    DWORD PTR [rax+rax*1+0x0]
    8900:	mov    rdi,rbx
    8903:	call   1c1c0 <pthread_mutex_lock@plt>
    8908:	cmp    DWORD PTR [rip+0x18115],0x0        # 20a24 <dlopen@plt+0x4414>
    890f:	jne    893d <decrypt.cb877afcdd0c01fb@@Base-0x1f93>
    8911:	cs nop WORD PTR [rax+rax*1+0x0]
    891b:	nop    DWORD PTR [rax+rax*1+0x0]
    8920:	cmp    DWORD PTR [rip+0x18159],0x0        # 20a80 <dlopen@plt+0x4470>
    8927:	je     893d <decrypt.cb877afcdd0c01fb@@Base-0x1f93>
    8929:	mov    rdi,r14
    892c:	mov    rsi,rbx
    892f:	call   1c290 <pthread_cond_wait@plt>
    8934:	cmp    DWORD PTR [rip+0x180e9],0x0        # 20a24 <dlopen@plt+0x4414>
    893b:	je     8920 <decrypt.cb877afcdd0c01fb@@Base-0x1fb0>
    893d:	cmp    DWORD PTR [rip+0x1813c],0x0        # 20a80 <dlopen@plt+0x4470>
    8944:	je     8978 <decrypt.cb877afcdd0c01fb@@Base-0x1f58>
    8946:	mov    DWORD PTR [rip+0x180d4],0x0        # 20a24 <dlopen@plt+0x4414>
    8950:	mov    rdi,rbx
    8953:	call   1c1d0 <pthread_mutex_unlock@plt>
    8958:	mov    rdi,r15
    895b:	call   1c1c0 <pthread_mutex_lock@plt>
    8960:	call   8990 <decrypt.cb877afcdd0c01fb@@Base-0x1f40>
    8965:	mov    rdi,r15
    8968:	call   1c1d0 <pthread_mutex_unlock@plt>
    896d:	cmp    DWORD PTR [rip+0x1810c],0x0        # 20a80 <dlopen@plt+0x4470>
    8974:	jne    8900 <decrypt.cb877afcdd0c01fb@@Base-0x1fd0>
    8976:	jmp    8984 <decrypt.cb877afcdd0c01fb@@Base-0x1f4c>
    8978:	lea    rdi,[rip+0x18075]        # 209f4 <dlopen@plt+0x43e4>
    897f:	call   1c1d0 <pthread_mutex_unlock@plt>
    8984:	xor    eax,eax
    8986:	pop    rbx
    8987:	pop    r14
    8989:	pop    r15
    898b:	ret
    898c:	int3
    898d:	int3
    898e:	int3
    898f:	int3
    8990:	push   rbp
    8991:	push   r15
    8993:	push   r14
    8995:	push   r13
    8997:	push   r12
    8999:	push   rbx
    899a:	sub    rsp,0x238
    89a1:	mov    rax,QWORD PTR fs:0x28
    89aa:	mov    QWORD PTR [rsp+0x230],rax
    89b2:	mov    QWORD PTR [rsp+0x8],0x0
    89bb:	lea    rdi,[rip+0xffffffffffffe023]        # 69e5 <decrypt.cb877afcdd0c01fb@@Base-0x3eeb>
    89c2:	lea    rsi,[rip+0xffffffffffffdfb7]        # 6980 <decrypt.cb877afcdd0c01fb@@Base-0x3f50>
    89c9:	call   1c2a0 <fopen@plt>
    89ce:	test   rax,rax
    89d1:	je     89ff <decrypt.cb877afcdd0c01fb@@Base-0x1ed1>
    89d3:	mov    r14,rax
    89d6:	lea    rdi,[rsp+0x30]
    89db:	mov    esi,0x200
    89e0:	mov    rdx,rax
    89e3:	call   1c2b0 <fgets@plt>
    89e8:	test   rax,rax
    89eb:	je     8ca6 <decrypt.cb877afcdd0c01fb@@Base-0x1c2a>
    89f1:	lea    rbx,[rip+0xffffffffffffe07a]        # 6a72 <decrypt.cb877afcdd0c01fb@@Base-0x3e5e>
    89f8:	lea    r15,[rsp+0x30]
    89fd:	jmp    8a59 <decrypt.cb877afcdd0c01fb@@Base-0x1e77>
    89ff:	mov    rax,QWORD PTR [rip+0x154ea]        # 1def0 <dlopen@plt+0x18e0>
    8a06:	cmp    DWORD PTR [rax],0x6
    8a09:	ja     8dae <decrypt.cb877afcdd0c01fb@@Base-0x1b22>
    8a0f:	lea    rsi,[rip+0xffffffffffffe048]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    8a16:	lea    rdx,[rip+0xffffffffffffe0b2]        # 6acf <decrypt.cb877afcdd0c01fb@@Base-0x3e01>
    8a1d:	mov    edi,0x6
    8a22:	jmp    8da7 <decrypt.cb877afcdd0c01fb@@Base-0x1b29>
    8a27:	mov    rdi,QWORD PTR [rsp+0x20]
    8a2c:	mov    rsi,r12
    8a2f:	call   8de0 <decrypt.cb877afcdd0c01fb@@Base-0x1af0>
    8a34:	test   eax,eax
    8a36:	je     8bd2 <decrypt.cb877afcdd0c01fb@@Base-0x1cfe>
    8a3c:	nop    DWORD PTR [rax+0x0]
    8a40:	mov    rdi,r15
    8a43:	mov    esi,0x200
    8a48:	mov    rdx,r14
    8a4b:	call   1c2b0 <fgets@plt>
    8a50:	test   rax,rax
    8a53:	je     8ca6 <decrypt.cb877afcdd0c01fb@@Base-0x1c2a>
    8a59:	mov    rdi,r15
    8a5c:	mov    rsi,rbx
    8a5f:	lea    rdx,[rsp+0x20]
    8a64:	lea    rcx,[rsp+0x2b]
    8a69:	lea    r8,[rsp+0x18]
    8a6e:	lea    r9,[rsp+0x14]
    8a73:	xor    eax,eax
    8a75:	call   1c2c0 <sscanf@plt>
    8a7a:	cmp    eax,0x3
    8a7d:	jne    8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8a7f:	cmp    BYTE PTR [rsp+0x2b],0x72
    8a84:	jne    8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8a86:	cmp    BYTE PTR [rsp+0x2e],0x70
    8a8b:	jne    8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8a8d:	cmp    QWORD PTR [rsp+0x18],0x0
    8a93:	jne    8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8a95:	mov    r13,rbx
    8a98:	movsxd rbx,DWORD PTR [rsp+0x14]
    8a9d:	movsx  edi,BYTE PTR [rsp+rbx*1+0x30]
    8aa2:	call   1c2d0 <isspace@plt>
    8aa7:	lea    r12,[rsp+rbx*1]
    8aab:	add    r12,0x30
    8aaf:	cmp    rbx,0x1fe
    8ab6:	jg     8af7 <decrypt.cb877afcdd0c01fb@@Base-0x1dd9>
    8ab8:	test   eax,eax
    8aba:	je     8af7 <decrypt.cb877afcdd0c01fb@@Base-0x1dd9>
    8abc:	lea    r12,[rsp+rbx*1]
    8ac0:	add    r12,0x30
    8ac4:	mov    rbp,rbx
    8ac7:	add    rbp,0x1
    8acb:	nop    DWORD PTR [rax+rax*1+0x0]
    8ad0:	add    ebx,0x1
    8ad3:	mov    DWORD PTR [rsp+0x14],ebx
    8ad7:	movsx  edi,BYTE PTR [r12+0x1]
    8add:	add    r12,0x1
    8ae1:	call   1c2d0 <isspace@plt>
    8ae6:	cmp    rbp,0x1fe
    8aed:	jg     8af7 <decrypt.cb877afcdd0c01fb@@Base-0x1dd9>
    8aef:	add    rbp,0x1
    8af3:	test   eax,eax
    8af5:	jne    8ad0 <decrypt.cb877afcdd0c01fb@@Base-0x1e00>
    8af7:	cmp    ebx,0x1fe
    8afd:	mov    rbx,r13
    8b00:	jg     8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8b06:	mov    rdi,r12
    8b09:	call   1c2e0 <strlen@plt>
    8b0e:	test   rax,rax
    8b11:	je     8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8b17:	cmp    BYTE PTR [r12+rax*1-0x1],0xa
    8b1d:	jne    8b2e <decrypt.cb877afcdd0c01fb@@Base-0x1da2>
    8b1f:	add    rax,0xffffffffffffffff
    8b23:	mov    BYTE PTR [r12+rax*1],0x0
    8b28:	je     8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8b2e:	cmp    BYTE PTR [r12],0x5b
    8b33:	je     8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8b39:	mov    r13,QWORD PTR [rip+0x16640]        # 1f180 <dlopen@plt+0x2b70>
    8b40:	test   r13,r13
    8b43:	je     8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8b49:	nop    DWORD PTR [rax+0x0]
    8b50:	mov    rdi,r13
    8b53:	mov    rsi,r12
    8b56:	xor    edx,edx
    8b58:	xor    ecx,ecx
    8b5a:	xor    r8d,r8d
    8b5d:	call   1c2f0 <regexec@plt>
    8b62:	test   eax,eax
    8b64:	je     8b74 <decrypt.cb877afcdd0c01fb@@Base-0x1d5c>
    8b66:	mov    r13,QWORD PTR [r13+0x38]
    8b6a:	test   r13,r13
    8b6d:	jne    8b50 <decrypt.cb877afcdd0c01fb@@Base-0x1d80>
    8b6f:	jmp    8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8b74:	mov    rbp,QWORD PTR [rip+0x16615]        # 1f190 <dlopen@plt+0x2b80>
    8b7b:	test   rbp,rbp
    8b7e:	jne    8b9d <decrypt.cb877afcdd0c01fb@@Base-0x1d33>
    8b80:	jmp    8a27 <decrypt.cb877afcdd0c01fb@@Base-0x1ea9>
    8b85:	cs nop WORD PTR [rax+rax*1+0x0]
    8b8f:	nop
    8b90:	mov    rbp,QWORD PTR [rbp+0x28]
    8b94:	test   rbp,rbp
    8b97:	je     8a27 <decrypt.cb877afcdd0c01fb@@Base-0x1ea9>
    8b9d:	mov    rdi,rbp
    8ba0:	mov    rsi,r12
    8ba3:	xor    edx,edx
    8ba5:	xor    ecx,ecx
    8ba7:	xor    r8d,r8d
    8baa:	call   1c2f0 <regexec@plt>
    8baf:	test   eax,eax
    8bb1:	jne    8b90 <decrypt.cb877afcdd0c01fb@@Base-0x1d40>
    8bb3:	mov    rdi,QWORD PTR [rbp+0x20]
    8bb7:	test   rdi,rdi
    8bba:	je     8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8bc0:	mov    rsi,QWORD PTR [r13+0x20]
    8bc4:	call   1c300 <strcmp@plt>
    8bc9:	test   eax,eax
    8bcb:	jne    8b90 <decrypt.cb877afcdd0c01fb@@Base-0x1d40>
    8bcd:	jmp    8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8bd2:	mov    rbp,QWORD PTR [rip+0x17ebf]        # 20a98 <dlopen@plt+0x4488>
    8bd9:	test   rbp,rbp
    8bdc:	jne    8bf0 <decrypt.cb877afcdd0c01fb@@Base-0x1ce0>
    8bde:	jmp    8c12 <decrypt.cb877afcdd0c01fb@@Base-0x1cbe>
    8be0:	add    rbp,0xc0
    8be7:	mov    rbp,QWORD PTR [rbp+0x0]
    8beb:	test   rbp,rbp
    8bee:	je     8c12 <decrypt.cb877afcdd0c01fb@@Base-0x1cbe>
    8bf0:	mov    rsi,QWORD PTR [rbp+0x0]
    8bf4:	mov    rdi,r12
    8bf7:	call   1c300 <strcmp@plt>
    8bfc:	test   eax,eax
    8bfe:	js     8be0 <decrypt.cb877afcdd0c01fb@@Base-0x1cf0>
    8c00:	je     8c56 <decrypt.cb877afcdd0c01fb@@Base-0x1c7a>
    8c02:	add    rbp,0xc8
    8c09:	mov    rbp,QWORD PTR [rbp+0x0]
    8c0d:	test   rbp,rbp
    8c10:	jne    8bf0 <decrypt.cb877afcdd0c01fb@@Base-0x1ce0>
    8c12:	mov    edi,0xe0
    8c17:	call   1c1a0 <malloc@plt>
    8c1c:	test   rax,rax
    8c1f:	je     8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8c25:	mov    rbp,rax
    8c28:	mov    rdi,r12
    8c2b:	call   1c1b0 <strdup@plt>
    8c30:	mov    QWORD PTR [rbp+0x0],rax
    8c34:	test   rax,rax
    8c37:	je     8c79 <decrypt.cb877afcdd0c01fb@@Base-0x1c57>
    8c39:	mov    rax,QWORD PTR [rsp+0x20]
    8c3e:	mov    QWORD PTR [rbp+0x8],rax
    8c42:	lea    rdi,[rsp+0x8]
    8c47:	mov    rsi,rbp
    8c4a:	call   8e70 <decrypt.cb877afcdd0c01fb@@Base-0x1a60>
    8c4f:	test   rax,rax
    8c52:	jne    8c70 <decrypt.cb877afcdd0c01fb@@Base-0x1c60>
    8c54:	jmp    8c99 <decrypt.cb877afcdd0c01fb@@Base-0x1c37>
    8c56:	mov    rdi,rbp
    8c59:	call   8230 <decrypt.cb877afcdd0c01fb@@Base-0x26a0>
    8c5e:	lea    rdi,[rsp+0x8]
    8c63:	mov    rsi,rbp
    8c66:	call   8e70 <decrypt.cb877afcdd0c01fb@@Base-0x1a60>
    8c6b:	test   rax,rax
    8c6e:	je     8c86 <decrypt.cb877afcdd0c01fb@@Base-0x1c4a>
    8c70:	mov    rdi,QWORD PTR [rbp+0x0]
    8c74:	call   1c1e0 <free@plt>
    8c79:	mov    rdi,rbp
    8c7c:	call   1c1e0 <free@plt>
    8c81:	jmp    8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8c86:	mov    rax,QWORD PTR [rsp+0x20]
    8c8b:	cmp    QWORD PTR [rbp+0x8],rax
    8c8f:	je     8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8c95:	mov    QWORD PTR [rbp+0x8],rax
    8c99:	mov    rdi,rbp
    8c9c:	call   91e0 <decrypt.cb877afcdd0c01fb@@Base-0x16f0>
    8ca1:	jmp    8a40 <decrypt.cb877afcdd0c01fb@@Base-0x1e90>
    8ca6:	mov    rdi,r14
    8ca9:	call   1c310 <fclose@plt>
    8cae:	lea    rax,[rip+0x17de3]        # 20a98 <dlopen@plt+0x4488>
    8cb5:	xor    ecx,ecx
    8cb7:	nop    WORD PTR [rax+rax*1+0x0]
    8cc0:	mov    rbp,rcx
    8cc3:	mov    rcx,QWORD PTR [rax]
    8cc6:	lea    rax,[rcx+0xc0]
    8ccd:	test   rcx,rcx
    8cd0:	jne    8cc0 <decrypt.cb877afcdd0c01fb@@Base-0x1c10>
    8cd2:	test   rbp,rbp
    8cd5:	jne    8cf4 <decrypt.cb877afcdd0c01fb@@Base-0x1bdc>
    8cd7:	jmp    8d7c <decrypt.cb877afcdd0c01fb@@Base-0x1b54>
    8cdc:	nop    DWORD PTR [rax+0x0]
    8ce0:	mov    rdi,rbp
    8ce3:	call   1c1e0 <free@plt>
    8ce8:	mov    rbp,rbx
    8ceb:	test   rbx,rbx
    8cee:	je     8d7c <decrypt.cb877afcdd0c01fb@@Base-0x1b54>
    8cf4:	mov    rax,QWORD PTR [rbp+0xc8]
    8cfb:	test   rax,rax
    8cfe:	je     8d20 <decrypt.cb877afcdd0c01fb@@Base-0x1bb0>
    8d00:	mov    rbx,rax
    8d03:	mov    rax,QWORD PTR [rax+0xc0]
    8d0a:	test   rax,rax
    8d0d:	jne    8d00 <decrypt.cb877afcdd0c01fb@@Base-0x1bd0>
    8d0f:	jmp    8d5d <decrypt.cb877afcdd0c01fb@@Base-0x1b73>
    8d11:	cs nop WORD PTR [rax+rax*1+0x0]
    8d1b:	nop    DWORD PTR [rax+rax*1+0x0]
    8d20:	mov    rbx,QWORD PTR [rbp+0xd0]
    8d27:	test   rbx,rbx
    8d2a:	je     8d5b <decrypt.cb877afcdd0c01fb@@Base-0x1b75>
    8d2c:	cmp    QWORD PTR [rbx+0xc0],rbp
    8d33:	je     8d5d <decrypt.cb877afcdd0c01fb@@Base-0x1b73>
    8d35:	mov    rax,rbp
    8d38:	nop    DWORD PTR [rax+rax*1+0x0]
    8d40:	cmp    rax,QWORD PTR [rbx+0xc8]
    8d47:	jne    8d5d <decrypt.cb877afcdd0c01fb@@Base-0x1b73>
    8d49:	mov    rax,rbx
    8d4c:	mov    rcx,QWORD PTR [rbx+0xd0]
    8d53:	mov    rbx,rcx
    8d56:	test   rcx,rcx
    8d59:	jne    8d40 <decrypt.cb877afcdd0c01fb@@Base-0x1b90>
    8d5b:	xor    ebx,ebx
    8d5d:	mov    rdi,rbp
    8d60:	call   8230 <decrypt.cb877afcdd0c01fb@@Base-0x26a0>
    8d65:	mov    rdi,QWORD PTR [rbp+0x0]
    8d69:	test   rdi,rdi
    8d6c:	je     8ce0 <decrypt.cb877afcdd0c01fb@@Base-0x1bf0>
    8d72:	call   1c1e0 <free@plt>
    8d77:	jmp    8ce0 <decrypt.cb877afcdd0c01fb@@Base-0x1bf0>
    8d7c:	mov    rax,QWORD PTR [rsp+0x8]
    8d81:	mov    QWORD PTR [rip+0x17d10],rax        # 20a98 <dlopen@plt+0x4488>
    8d88:	mov    rax,QWORD PTR [rip+0x15161]        # 1def0 <dlopen@plt+0x18e0>
    8d8f:	cmp    DWORD PTR [rax],0x4
    8d92:	ja     8dae <decrypt.cb877afcdd0c01fb@@Base-0x1b22>
    8d94:	lea    rsi,[rip+0xffffffffffffdcc3]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    8d9b:	lea    rdx,[rip+0xffffffffffffdb82]        # 6924 <decrypt.cb877afcdd0c01fb@@Base-0x3fac>
    8da2:	mov    edi,0x4
    8da7:	xor    eax,eax
    8da9:	call   1c180 <__android_log_print@plt>
    8dae:	mov    rax,QWORD PTR fs:0x28
    8db7:	cmp    rax,QWORD PTR [rsp+0x230]
    8dbf:	jne    8dd3 <decrypt.cb877afcdd0c01fb@@Base-0x1afd>
    8dc1:	add    rsp,0x238
    8dc8:	pop    rbx
    8dc9:	pop    r12
    8dcb:	pop    r13
    8dcd:	pop    r14
    8dcf:	pop    r15
    8dd1:	pop    rbp
    8dd2:	ret
    8dd3:	call   1c1f0 <__stack_chk_fail@plt>
    8dd8:	int3
    8dd9:	int3
    8dda:	int3
    8ddb:	int3
    8ddc:	int3
    8ddd:	int3
    8dde:	int3
    8ddf:	int3
    8de0:	push   r14
    8de2:	push   rbx
    8de3:	push   rax
    8de4:	mov    rbx,rdi
    8de7:	cmp    DWORD PTR [rip+0x163b2],0x0        # 1f1a0 <dlopen@plt+0x2b90>
    8dee:	je     8e42 <decrypt.cb877afcdd0c01fb@@Base-0x1a8e>
    8df0:	mov    r14,rsi
    8df3:	mov    DWORD PTR [rip+0x17cc3],0x1        # 20ac0 <dlopen@plt+0x44b0>
    8dfd:	lea    rdi,[rip+0x17ccc]        # 20ad0 <dlopen@plt+0x44c0>
    8e04:	mov    esi,0x1
    8e09:	call   1c320 <sigsetjmp@plt>
    8e0e:	test   eax,eax
    8e10:	je     8e4e <decrypt.cb877afcdd0c01fb@@Base-0x1a82>
    8e12:	mov    rax,QWORD PTR [rip+0x150d7]        # 1def0 <dlopen@plt+0x18e0>
    8e19:	mov    ebx,0x3f1
    8e1e:	cmp    DWORD PTR [rax],0x5
    8e21:	ja     8e58 <decrypt.cb877afcdd0c01fb@@Base-0x1a78>
    8e23:	lea    rsi,[rip+0xffffffffffffdc34]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    8e2a:	lea    rdx,[rip+0xffffffffffffdbc4]        # 69f5 <decrypt.cb877afcdd0c01fb@@Base-0x3edb>
    8e31:	mov    edi,0x5
    8e36:	mov    rcx,r14
    8e39:	xor    eax,eax
    8e3b:	call   1c180 <__android_log_print@plt>
    8e40:	jmp    8e58 <decrypt.cb877afcdd0c01fb@@Base-0x1a78>
    8e42:	mov    rdi,rbx
    8e45:	call   9340 <decrypt.cb877afcdd0c01fb@@Base-0x1590>
    8e4a:	mov    ebx,eax
    8e4c:	jmp    8e62 <decrypt.cb877afcdd0c01fb@@Base-0x1a6e>
    8e4e:	mov    rdi,rbx
    8e51:	call   9340 <decrypt.cb877afcdd0c01fb@@Base-0x1590>
    8e56:	mov    ebx,eax
    8e58:	mov    DWORD PTR [rip+0x17c5e],0x0        # 20ac0 <dlopen@plt+0x44b0>
    8e62:	mov    eax,ebx
    8e64:	add    rsp,0x8
    8e68:	pop    rbx
    8e69:	pop    r14
    8e6b:	ret
    8e6c:	int3
    8e6d:	int3
    8e6e:	int3
    8e6f:	int3
    8e70:	push   r15
    8e72:	push   r14
    8e74:	push   r13
    8e76:	push   r12
    8e78:	push   rbx
    8e79:	mov    r15,rsi
    8e7c:	mov    r14,rdi
    8e7f:	mov    r13,QWORD PTR [rdi]
    8e82:	test   r13,r13
    8e85:	je     8ec0 <decrypt.cb877afcdd0c01fb@@Base-0x1a10>
    8e87:	mov    r12,QWORD PTR [r15]
    8e8a:	mov    rcx,r13
    8e8d:	jmp    8e9f <decrypt.cb877afcdd0c01fb@@Base-0x1a31>
    8e8f:	nop
    8e90:	lea    rcx,[rbx+0xc0]
    8e97:	mov    rcx,QWORD PTR [rcx]
    8e9a:	test   rcx,rcx
    8e9d:	je     8ec4 <decrypt.cb877afcdd0c01fb@@Base-0x1a0c>
    8e9f:	mov    rbx,rcx
    8ea2:	mov    rsi,QWORD PTR [rcx]
    8ea5:	mov    rdi,r12
    8ea8:	call   1c300 <strcmp@plt>
    8ead:	test   eax,eax
    8eaf:	js     8e90 <decrypt.cb877afcdd0c01fb@@Base-0x1a40>
    8eb1:	je     91c9 <decrypt.cb877afcdd0c01fb@@Base-0x1707>
    8eb7:	lea    rcx,[rbx+0xc8]
    8ebe:	jmp    8e97 <decrypt.cb877afcdd0c01fb@@Base-0x1a39>
    8ec0:	xor    ebx,ebx
    8ec2:	xor    eax,eax
    8ec4:	mov    QWORD PTR [r15+0xd0],rbx
    8ecb:	xorps  xmm0,xmm0
    8ece:	movups XMMWORD PTR [r15+0xc0],xmm0
    8ed6:	mov    DWORD PTR [r15+0xd8],0x1
    8ee1:	test   rbx,rbx
    8ee4:	je     91b6 <decrypt.cb877afcdd0c01fb@@Base-0x171a>
    8eea:	xor    ecx,ecx
    8eec:	test   eax,eax
    8eee:	setns  cl
    8ef1:	mov    QWORD PTR [rbx+rcx*8+0xc0],r15
    8ef9:	cmp    DWORD PTR [rbx+0xd8],0x1
    8f00:	je     8f51 <decrypt.cb877afcdd0c01fb@@Base-0x197f>
    8f02:	jmp    91bc <decrypt.cb877afcdd0c01fb@@Base-0x1714>
    8f07:	nop    WORD PTR [rax+rax*1+0x0]
    8f10:	mov    DWORD PTR [rcx+0xd8],0x0
    8f1a:	mov    DWORD PTR [rbx+0xd8],0x0
    8f24:	mov    DWORD PTR [rax+0xd8],0x1
    8f2e:	mov    rbx,rax
    8f31:	mov    r15,rbx
    8f34:	mov    rbx,QWORD PTR [rbx+0xd0]
    8f3b:	test   rbx,rbx
    8f3e:	je     91bc <decrypt.cb877afcdd0c01fb@@Base-0x1714>
    8f44:	cmp    DWORD PTR [rbx+0xd8],0x1
    8f4b:	jne    91bc <decrypt.cb877afcdd0c01fb@@Base-0x1714>
    8f51:	mov    rax,QWORD PTR [rbx+0xd0]
    8f58:	mov    rcx,QWORD PTR [rax+0xc0]
    8f5f:	cmp    rbx,rcx
    8f62:	je     8f90 <decrypt.cb877afcdd0c01fb@@Base-0x1940>
    8f64:	test   rcx,rcx
    8f67:	je     8f72 <decrypt.cb877afcdd0c01fb@@Base-0x195e>
    8f69:	cmp    DWORD PTR [rcx+0xd8],0x1
    8f70:	je     8f10 <decrypt.cb877afcdd0c01fb@@Base-0x19c0>
    8f72:	cmp    QWORD PTR [rbx+0xc0],r15
    8f79:	je     8fc3 <decrypt.cb877afcdd0c01fb@@Base-0x190d>
    8f7b:	mov    rcx,rbx
    8f7e:	mov    rbx,r15
    8f81:	jmp    906f <decrypt.cb877afcdd0c01fb@@Base-0x1861>
    8f86:	cs nop WORD PTR [rax+rax*1+0x0]
    8f90:	mov    rcx,QWORD PTR [rax+0xc8]
    8f97:	test   rcx,rcx
    8f9a:	je     8fa9 <decrypt.cb877afcdd0c01fb@@Base-0x1927>
    8f9c:	cmp    DWORD PTR [rcx+0xd8],0x1
    8fa3:	je     8f10 <decrypt.cb877afcdd0c01fb@@Base-0x19c0>
    8fa9:	mov    rdx,QWORD PTR [rbx+0xc8]
    8fb0:	cmp    rdx,r15
    8fb3:	je     9015 <decrypt.cb877afcdd0c01fb@@Base-0x18bb>
    8fb5:	mov    rcx,rbx
    8fb8:	mov    rsi,rbx
    8fbb:	mov    rbx,r15
    8fbe:	jmp    913e <decrypt.cb877afcdd0c01fb@@Base-0x1792>
    8fc3:	mov    rdx,QWORD PTR [r15+0xc8]
    8fca:	mov    QWORD PTR [rbx+0xc0],rdx
    8fd1:	mov    rcx,rax
    8fd4:	test   rdx,rdx
    8fd7:	je     8fe7 <decrypt.cb877afcdd0c01fb@@Base-0x18e9>
    8fd9:	mov    QWORD PTR [rdx+0xd0],rbx
    8fe0:	mov    rcx,QWORD PTR [rbx+0xd0]
    8fe7:	mov    QWORD PTR [r15+0xd0],rcx
    8fee:	test   rcx,rcx
    8ff1:	je     9055 <decrypt.cb877afcdd0c01fb@@Base-0x187b>
    8ff3:	mov    rcx,QWORD PTR [rbx+0xd0]
    8ffa:	cmp    rbx,QWORD PTR [rcx+0xc0]
    9001:	lea    rdx,[rcx+0xc0]
    9008:	lea    rcx,[rcx+0xc8]
    900f:	cmove  rcx,rdx
    9013:	jmp    905b <decrypt.cb877afcdd0c01fb@@Base-0x1875>
    9015:	mov    rcx,QWORD PTR [r15+0xc0]
    901c:	mov    QWORD PTR [rbx+0xc8],rcx
    9023:	test   rcx,rcx
    9026:	je     90f5 <decrypt.cb877afcdd0c01fb@@Base-0x17db>
    902c:	mov    QWORD PTR [rcx+0xd0],rbx
    9033:	mov    rcx,QWORD PTR [rbx+0xd0]
    903a:	mov    QWORD PTR [r15+0xd0],rcx
    9041:	test   rcx,rcx
    9044:	jne    90fc <decrypt.cb877afcdd0c01fb@@Base-0x17d4>
    904a:	mov    rcx,r14
    904d:	mov    r13,r15
    9050:	jmp    911c <decrypt.cb877afcdd0c01fb@@Base-0x17b4>
    9055:	mov    rcx,r14
    9058:	mov    r13,r15
    905b:	mov    QWORD PTR [rcx],r15
    905e:	mov    QWORD PTR [r15+0xc8],rbx
    9065:	mov    QWORD PTR [rbx+0xd0],r15
    906c:	mov    rcx,r15
    906f:	mov    DWORD PTR [rcx+0xd8],0x0
    9079:	mov    DWORD PTR [rax+0xd8],0x1
    9083:	mov    rcx,QWORD PTR [rax+0xc8]
    908a:	mov    rdx,QWORD PTR [rcx+0xc0]
    9091:	mov    QWORD PTR [rax+0xc8],rdx
    9098:	test   rdx,rdx
    909b:	je     90a4 <decrypt.cb877afcdd0c01fb@@Base-0x182c>
    909d:	mov    QWORD PTR [rdx+0xd0],rax
    90a4:	mov    rdx,QWORD PTR [rax+0xd0]
    90ab:	mov    QWORD PTR [rcx+0xd0],rdx
    90b2:	test   rdx,rdx
    90b5:	je     90d9 <decrypt.cb877afcdd0c01fb@@Base-0x17f7>
    90b7:	mov    rdx,QWORD PTR [rax+0xd0]
    90be:	cmp    rax,QWORD PTR [rdx+0xc0]
    90c5:	lea    rsi,[rdx+0xc0]
    90cc:	lea    rdx,[rdx+0xc8]
    90d3:	cmove  rdx,rsi
    90d7:	jmp    90df <decrypt.cb877afcdd0c01fb@@Base-0x17f1>
    90d9:	mov    rdx,r14
    90dc:	mov    r13,rcx
    90df:	mov    QWORD PTR [rdx],rcx
    90e2:	mov    QWORD PTR [rcx+0xc0],rax
    90e9:	mov    QWORD PTR [rax+0xd0],rcx
    90f0:	jmp    8f31 <decrypt.cb877afcdd0c01fb@@Base-0x199f>
    90f5:	mov    QWORD PTR [r15+0xd0],rax
    90fc:	mov    rcx,QWORD PTR [rbx+0xd0]
    9103:	cmp    rbx,QWORD PTR [rcx+0xc0]
    910a:	lea    rdx,[rcx+0xc0]
    9111:	lea    rcx,[rcx+0xc8]
    9118:	cmove  rcx,rdx
    911c:	mov    QWORD PTR [rcx],r15
    911f:	mov    QWORD PTR [r15+0xc0],rbx
    9126:	mov    QWORD PTR [rbx+0xd0],r15
    912d:	mov    rcx,QWORD PTR [rax+0xc0]
    9134:	mov    rdx,QWORD PTR [rcx+0xc8]
    913b:	mov    rsi,r15
    913e:	mov    DWORD PTR [rsi+0xd8],0x0
    9148:	mov    DWORD PTR [rax+0xd8],0x1
    9152:	mov    QWORD PTR [rax+0xc0],rdx
    9159:	test   rdx,rdx
    915c:	je     9165 <decrypt.cb877afcdd0c01fb@@Base-0x176b>
    915e:	mov    QWORD PTR [rdx+0xd0],rax
    9165:	mov    rdx,QWORD PTR [rax+0xd0]
    916c:	mov    QWORD PTR [rcx+0xd0],rdx
    9173:	test   rdx,rdx
    9176:	je     919a <decrypt.cb877afcdd0c01fb@@Base-0x1736>
    9178:	mov    rdx,QWORD PTR [rax+0xd0]
    917f:	cmp    rax,QWORD PTR [rdx+0xc0]
    9186:	lea    rsi,[rdx+0xc0]
    918d:	lea    rdx,[rdx+0xc8]
    9194:	cmove  rdx,rsi
    9198:	jmp    91a0 <decrypt.cb877afcdd0c01fb@@Base-0x1730>
    919a:	mov    rdx,r14
    919d:	mov    r13,rcx
    91a0:	mov    QWORD PTR [rdx],rcx
    91a3:	mov    QWORD PTR [rcx+0xc8],rax
    91aa:	mov    QWORD PTR [rax+0xd0],rcx
    91b1:	jmp    8f31 <decrypt.cb877afcdd0c01fb@@Base-0x199f>
    91b6:	mov    QWORD PTR [r14],r15
    91b9:	mov    r13,r15
    91bc:	mov    DWORD PTR [r13+0xd8],0x0
    91c7:	xor    ebx,ebx
    91c9:	mov    rax,rbx
    91cc:	pop    rbx
    91cd:	pop    r12
    91cf:	pop    r13
    91d1:	pop    r14
    91d3:	pop    r15
    91d5:	ret
    91d6:	int3
    91d7:	int3
    91d8:	int3
    91d9:	int3
    91da:	int3
    91db:	int3
    91dc:	int3
    91dd:	int3
    91de:	int3
    91df:	int3
    91e0:	push   rbx
    91e1:	mov    rbx,rdi
    91e4:	cmp    DWORD PTR [rip+0x15fb5],0x0        # 1f1a0 <dlopen@plt+0x2b90>
    91eb:	je     9237 <decrypt.cb877afcdd0c01fb@@Base-0x1699>
    91ed:	mov    DWORD PTR [rip+0x178c9],0x1        # 20ac0 <dlopen@plt+0x44b0>
    91f7:	lea    rdi,[rip+0x178d2]        # 20ad0 <dlopen@plt+0x44c0>
    91fe:	mov    esi,0x1
    9203:	call   1c320 <sigsetjmp@plt>
    9208:	test   eax,eax
    920a:	je     9241 <decrypt.cb877afcdd0c01fb@@Base-0x168f>
    920c:	mov    rax,QWORD PTR [rip+0x14cdd]        # 1def0 <dlopen@plt+0x18e0>
    9213:	cmp    DWORD PTR [rax],0x5
    9216:	ja     9249 <decrypt.cb877afcdd0c01fb@@Base-0x1687>
    9218:	mov    rcx,QWORD PTR [rbx]
    921b:	lea    rsi,[rip+0xffffffffffffd83c]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9222:	lea    rdx,[rip+0xffffffffffffd678]        # 68a1 <decrypt.cb877afcdd0c01fb@@Base-0x402f>
    9229:	mov    edi,0x5
    922e:	xor    eax,eax
    9230:	call   1c180 <__android_log_print@plt>
    9235:	jmp    9249 <decrypt.cb877afcdd0c01fb@@Base-0x1687>
    9237:	mov    rdi,rbx
    923a:	call   9260 <decrypt.cb877afcdd0c01fb@@Base-0x1670>
    923f:	pop    rbx
    9240:	ret
    9241:	mov    rdi,rbx
    9244:	call   9260 <decrypt.cb877afcdd0c01fb@@Base-0x1670>
    9249:	mov    DWORD PTR [rip+0x1786d],0x0        # 20ac0 <dlopen@plt+0x44b0>
    9253:	pop    rbx
    9254:	ret
    9255:	int3
    9256:	int3
    9257:	int3
    9258:	int3
    9259:	int3
    925a:	int3
    925b:	int3
    925c:	int3
    925d:	int3
    925e:	int3
    925f:	int3
    9260:	push   r15
    9262:	push   r14
    9264:	push   r12
    9266:	push   rbx
    9267:	push   rax
    9268:	mov    r15,rdi
    926b:	lea    r14,[rdi+0x10]
    926f:	mov    rdx,QWORD PTR [rdi]
    9272:	mov    rsi,QWORD PTR [rdi+0x8]
    9276:	mov    rdi,r14
    9279:	call   9390 <decrypt.cb877afcdd0c01fb@@Base-0x1540>
    927e:	test   eax,eax
    9280:	jne    9328 <decrypt.cb877afcdd0c01fb@@Base-0x15a8>
    9286:	mov    r12,QWORD PTR [rip+0x15ef3]        # 1f180 <dlopen@plt+0x2b70>
    928d:	test   r12,r12
    9290:	jne    92c1 <decrypt.cb877afcdd0c01fb@@Base-0x160f>
    9292:	jmp    9328 <decrypt.cb877afcdd0c01fb@@Base-0x15a8>
    9297:	nop    WORD PTR [rax+rax*1+0x0]
    92a0:	mov    rsi,QWORD PTR [r12+0x20]
    92a5:	mov    rdx,QWORD PTR [r12+0x28]
    92aa:	mov    rcx,QWORD PTR [r12+0x30]
    92af:	mov    rdi,r14
    92b2:	call   98b0 <decrypt.cb877afcdd0c01fb@@Base-0x1020>
    92b7:	mov    r12,QWORD PTR [r12+0x38]
    92bc:	test   r12,r12
    92bf:	je     9328 <decrypt.cb877afcdd0c01fb@@Base-0x15a8>
    92c1:	mov    rsi,QWORD PTR [r15]
    92c4:	mov    rdi,r12
    92c7:	xor    edx,edx
    92c9:	xor    ecx,ecx
    92cb:	xor    r8d,r8d
    92ce:	call   1c2f0 <regexec@plt>
    92d3:	test   eax,eax
    92d5:	jne    92b7 <decrypt.cb877afcdd0c01fb@@Base-0x1619>
    92d7:	mov    rbx,QWORD PTR [rip+0x15eb2]        # 1f190 <dlopen@plt+0x2b80>
    92de:	test   rbx,rbx
    92e1:	jne    92f9 <decrypt.cb877afcdd0c01fb@@Base-0x15d7>
    92e3:	jmp    92a0 <decrypt.cb877afcdd0c01fb@@Base-0x1630>
    92e5:	cs nop WORD PTR [rax+rax*1+0x0]
    92ef:	nop
    92f0:	mov    rbx,QWORD PTR [rbx+0x28]
    92f4:	test   rbx,rbx
    92f7:	je     92a0 <decrypt.cb877afcdd0c01fb@@Base-0x1630>
    92f9:	mov    rsi,QWORD PTR [r15]
    92fc:	mov    rdi,rbx
    92ff:	xor    edx,edx
    9301:	xor    ecx,ecx
    9303:	xor    r8d,r8d
    9306:	call   1c2f0 <regexec@plt>
    930b:	test   eax,eax
    930d:	jne    92f0 <decrypt.cb877afcdd0c01fb@@Base-0x15e0>
    930f:	mov    rdi,QWORD PTR [rbx+0x20]
    9313:	test   rdi,rdi
    9316:	je     9328 <decrypt.cb877afcdd0c01fb@@Base-0x15a8>
    9318:	mov    rsi,QWORD PTR [r12+0x20]
    931d:	call   1c300 <strcmp@plt>
    9322:	test   eax,eax
    9324:	jne    92f0 <decrypt.cb877afcdd0c01fb@@Base-0x15e0>
    9326:	jmp    92b7 <decrypt.cb877afcdd0c01fb@@Base-0x1619>
    9328:	add    rsp,0x8
    932c:	pop    rbx
    932d:	pop    r12
    932f:	pop    r14
    9331:	pop    r15
    9333:	ret
    9334:	int3
    9335:	int3
    9336:	int3
    9337:	int3
    9338:	int3
    9339:	int3
    933a:	int3
    933b:	int3
    933c:	int3
    933d:	int3
    933e:	int3
    933f:	int3
    9340:	cmp    DWORD PTR [rdi],0x464c457f
    9346:	mov    eax,0x3ef
    934b:	jne    9381 <decrypt.cb877afcdd0c01fb@@Base-0x154f>
    934d:	cmp    BYTE PTR [rdi+0x4],0x2
    9351:	jne    9381 <decrypt.cb877afcdd0c01fb@@Base-0x154f>
    9353:	cmp    BYTE PTR [rdi+0x5],0x1
    9357:	jne    9381 <decrypt.cb877afcdd0c01fb@@Base-0x154f>
    9359:	cmp    BYTE PTR [rdi+0x6],0x1
    935d:	jne    9381 <decrypt.cb877afcdd0c01fb@@Base-0x154f>
    935f:	movzx  ecx,WORD PTR [rdi+0x10]
    9363:	and    ecx,0xfffffffe
    9366:	cmp    cx,0x2
    936a:	jne    9381 <decrypt.cb877afcdd0c01fb@@Base-0x154f>
    936c:	cmp    WORD PTR [rdi+0x12],0x3e
    9371:	jne    9381 <decrypt.cb877afcdd0c01fb@@Base-0x154f>
    9373:	xor    ecx,ecx
    9375:	cmp    DWORD PTR [rdi+0x14],0x1
    9379:	mov    eax,0x3ef
    937e:	cmove  eax,ecx
    9381:	ret
    9382:	int3
    9383:	int3
    9384:	int3
    9385:	int3
    9386:	int3
    9387:	int3
    9388:	int3
    9389:	int3
    938a:	int3
    938b:	int3
    938c:	int3
    938d:	int3
    938e:	int3
    938f:	int3
    9390:	push   rbp
    9391:	push   r15
    9393:	push   r14
    9395:	push   r12
    9397:	push   rbx
    9398:	mov    r14d,0x3ea
    939e:	test   rsi,rsi
    93a1:	je     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    93a7:	mov    rbx,rdx
    93aa:	test   rdx,rdx
    93ad:	je     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    93b3:	xorps  xmm0,xmm0
    93b6:	movups XMMWORD PTR [rdi],xmm0
    93b9:	movups XMMWORD PTR [rdi+0x10],xmm0
    93bd:	movups XMMWORD PTR [rdi+0xa0],xmm0
    93c4:	movups XMMWORD PTR [rdi+0x90],xmm0
    93cb:	movups XMMWORD PTR [rdi+0x80],xmm0
    93d2:	movups XMMWORD PTR [rdi+0x70],xmm0
    93d6:	movups XMMWORD PTR [rdi+0x60],xmm0
    93da:	movups XMMWORD PTR [rdi+0x50],xmm0
    93de:	movups XMMWORD PTR [rdi+0x40],xmm0
    93e2:	movups XMMWORD PTR [rdi+0x30],xmm0
    93e6:	movups XMMWORD PTR [rdi+0x20],xmm0
    93ea:	mov    QWORD PTR [rdi],rbx
    93ed:	mov    QWORD PTR [rdi+0x8],rsi
    93f1:	mov    QWORD PTR [rdi+0x18],rsi
    93f5:	mov    rbp,QWORD PTR [rsi+0x20]
    93f9:	add    rbp,rsi
    93fc:	mov    QWORD PTR [rdi+0x20],rbp
    9400:	movzx  eax,WORD PTR [rsi+0x38]
    9404:	test   rax,rax
    9407:	je     9470 <decrypt.cb877afcdd0c01fb@@Base-0x1460>
    9409:	imul   rcx,rax,0x38
    940d:	add    rcx,rbp
    9410:	mov    rax,rbp
    9413:	cmp    DWORD PTR [rax],0x1
    9416:	je     942e <decrypt.cb877afcdd0c01fb@@Base-0x14a2>
    9418:	nop    DWORD PTR [rax+rax*1+0x0]
    9420:	add    rax,0x38
    9424:	cmp    rax,rcx
    9427:	jae    9470 <decrypt.cb877afcdd0c01fb@@Base-0x1460>
    9429:	cmp    DWORD PTR [rax],0x1
    942c:	jne    9420 <decrypt.cb877afcdd0c01fb@@Base-0x14b0>
    942e:	cmp    QWORD PTR [rax+0x8],0x0
    9433:	jne    9420 <decrypt.cb877afcdd0c01fb@@Base-0x14b0>
    9435:	mov    rax,QWORD PTR [rax+0x10]
    9439:	mov    r14d,0x3ef
    943f:	cmp    rax,rsi
    9442:	ja     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9444:	mov    r8,rsi
    9447:	sub    r8,rax
    944a:	mov    QWORD PTR [rdi+0x10],r8
    944e:	mov    rax,rbp
    9451:	cs nop WORD PTR [rax+rax*1+0x0]
    945b:	nop    DWORD PTR [rax+rax*1+0x0]
    9460:	cmp    DWORD PTR [rax],0x2
    9463:	je     94ab <decrypt.cb877afcdd0c01fb@@Base-0x1425>
    9465:	add    rax,0x38
    9469:	cmp    rax,rcx
    946c:	jb     9460 <decrypt.cb877afcdd0c01fb@@Base-0x1470>
    946e:	jmp    94e4 <decrypt.cb877afcdd0c01fb@@Base-0x13ec>
    9470:	mov    rax,QWORD PTR [rip+0x14a79]        # 1def0 <dlopen@plt+0x18e0>
    9477:	mov    r14d,0x3ef
    947d:	cmp    DWORD PTR [rax],0x6
    9480:	ja     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9482:	lea    rsi,[rip+0xffffffffffffd5d5]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9489:	lea    rdx,[rip+0xffffffffffffd4a2]        # 6932 <decrypt.cb877afcdd0c01fb@@Base-0x3f9e>
    9490:	mov    edi,0x6
    9495:	mov    rcx,rbx
    9498:	xor    eax,eax
    949a:	call   1c180 <__android_log_print@plt>
    949f:	mov    eax,r14d
    94a2:	pop    rbx
    94a3:	pop    r12
    94a5:	pop    r14
    94a7:	pop    r15
    94a9:	pop    rbp
    94aa:	ret
    94ab:	test   rax,rax
    94ae:	je     94e4 <decrypt.cb877afcdd0c01fb@@Base-0x13ec>
    94b0:	mov    rdx,QWORD PTR [rax+0x10]
    94b4:	add    rdx,r8
    94b7:	mov    QWORD PTR [rdi+0x28],rdx
    94bb:	mov    r11d,DWORD PTR [rax+0x28]
    94bf:	mov    DWORD PTR [rdi+0x30],r11d
    94c3:	shr    r11d,0x4
    94c7:	je     9676 <decrypt.cb877afcdd0c01fb@@Base-0x125a>
    94cd:	shl    r11d,0x4
    94d1:	add    r11,rdx
    94d4:	lea    r9,[rip+0xffffffffffffd6c9]        # 6ba4 <decrypt.cb877afcdd0c01fb@@Base-0x3d2c>
    94db:	lea    r10,[rip+0xffffffffffffd662]        # 6b44 <decrypt.cb877afcdd0c01fb@@Base-0x3d8c>
    94e2:	jmp    951d <decrypt.cb877afcdd0c01fb@@Base-0x13b3>
    94e4:	mov    rax,QWORD PTR [rip+0x14a05]        # 1def0 <dlopen@plt+0x18e0>
    94eb:	cmp    DWORD PTR [rax],0x6
    94ee:	ja     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    94f0:	lea    rsi,[rip+0xffffffffffffd567]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    94f7:	lea    rdx,[rip+0xffffffffffffd3cb]        # 68c9 <decrypt.cb877afcdd0c01fb@@Base-0x4007>
    94fe:	jmp    9490 <decrypt.cb877afcdd0c01fb@@Base-0x1440>
    9500:	mov    rax,QWORD PTR [rdx+0x8]
    9504:	add    rax,r8
    9507:	mov    QWORD PTR [rdi+0x58],rax
    950b:	cmp    rax,rsi
    950e:	jb     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9510:	add    rdx,0x10
    9514:	cmp    rdx,r11
    9517:	jae    9676 <decrypt.cb877afcdd0c01fb@@Base-0x125a>
    951d:	mov    rax,QWORD PTR [rdx]
    9520:	cmp    rax,0x17
    9524:	ja     9537 <decrypt.cb877afcdd0c01fb@@Base-0x1399>
    9526:	movsxd rax,DWORD PTR [r10+rax*4]
    952a:	add    rax,r10
    952d:	jmp    rax
    952f:	mov    eax,DWORD PTR [rdx+0x8]
    9532:	mov    DWORD PTR [rdi+0x60],eax
    9535:	jmp    9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    9537:	lea    rcx,[rax-0x6000000f]
    953e:	cmp    rcx,0x3
    9542:	ja     955a <decrypt.cb877afcdd0c01fb@@Base-0x1376>
    9544:	movsxd rax,DWORD PTR [r9+rcx*4]
    9548:	add    rax,r9
    954b:	jmp    rax
    954d:	mov    rax,QWORD PTR [rdx+0x8]
    9551:	add    rax,r8
    9554:	mov    QWORD PTR [rdi+0x68],rax
    9558:	jmp    950b <decrypt.cb877afcdd0c01fb@@Base-0x13c5>
    955a:	cmp    rax,0x6ffffef5
    9560:	jne    9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    9562:	mov    rax,QWORD PTR [rdx+0x8]
    9566:	add    rax,r8
    9569:	cmp    rax,rsi
    956c:	jb     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9572:	mov    r15d,DWORD PTR [rax]
    9575:	mov    DWORD PTR [rdi+0x80],r15d
    957c:	mov    ecx,DWORD PTR [rax+0x4]
    957f:	mov    DWORD PTR [rdi+0x94],ecx
    9585:	mov    r12d,DWORD PTR [rax+0x8]
    9589:	mov    DWORD PTR [rdi+0xa0],r12d
    9590:	mov    ecx,DWORD PTR [rax+0xc]
    9593:	mov    DWORD PTR [rdi+0xa4],ecx
    9599:	lea    rcx,[rax+0x10]
    959d:	mov    QWORD PTR [rdi+0x98],rcx
    95a4:	lea    rax,[rax+r12*8+0x10]
    95a9:	mov    QWORD PTR [rdi+0x78],rax
    95ad:	lea    rax,[rax+r15*4]
    95b1:	mov    QWORD PTR [rdi+0x88],rax
    95b8:	mov    DWORD PTR [rdi+0xac],0x1
    95c2:	jmp    9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    95c7:	mov    eax,DWORD PTR [rdx+0x8]
    95ca:	mov    DWORD PTR [rdi+0x70],eax
    95cd:	jmp    9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    95d2:	mov    rdx,r11
    95d5:	jmp    9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    95da:	mov    eax,DWORD PTR [rdx+0x8]
    95dd:	mov    DWORD PTR [rdi+0x50],eax
    95e0:	jmp    9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    95e5:	cmp    DWORD PTR [rdi+0xac],0x1
    95ec:	je     9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    95f2:	mov    rax,QWORD PTR [rdx+0x8]
    95f6:	add    rax,r8
    95f9:	cmp    rax,rsi
    95fc:	jb     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9602:	mov    r15d,DWORD PTR [rax]
    9605:	mov    DWORD PTR [rdi+0x80],r15d
    960c:	mov    ecx,DWORD PTR [rax+0x4]
    960f:	mov    DWORD PTR [rdi+0x90],ecx
    9615:	lea    rcx,[rax+0x8]
    9619:	mov    QWORD PTR [rdi+0x78],rcx
    961d:	lea    rax,[rax+r15*4]
    9621:	add    rax,0x8
    9625:	mov    QWORD PTR [rdi+0x88],rax
    962c:	jmp    9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    9631:	mov    rax,QWORD PTR [rdx+0x8]
    9635:	add    rax,r8
    9638:	mov    QWORD PTR [rdi+0x38],rax
    963c:	jmp    950b <decrypt.cb877afcdd0c01fb@@Base-0x13c5>
    9641:	mov    rax,QWORD PTR [rdx+0x8]
    9645:	add    rax,r8
    9648:	mov    QWORD PTR [rdi+0x40],rax
    964c:	jmp    950b <decrypt.cb877afcdd0c01fb@@Base-0x13c5>
    9651:	xor    eax,eax
    9653:	cmp    QWORD PTR [rdx+0x8],0x7
    9658:	sete   al
    965b:	mov    DWORD PTR [rdi+0xa8],eax
    9661:	jmp    9510 <decrypt.cb877afcdd0c01fb@@Base-0x13c0>
    9666:	mov    rax,QWORD PTR [rdx+0x8]
    966a:	add    rax,r8
    966d:	mov    QWORD PTR [rdi+0x48],rax
    9671:	jmp    950b <decrypt.cb877afcdd0c01fb@@Base-0x13c5>
    9676:	mov    rcx,QWORD PTR [rdi+0x68]
    967a:	test   rcx,rcx
    967d:	je     96c0 <decrypt.cb877afcdd0c01fb@@Base-0x1210>
    967f:	mov    edx,DWORD PTR [rdi+0x70]
    9682:	cmp    edx,0x4
    9685:	jb     979a <decrypt.cb877afcdd0c01fb@@Base-0x1136>
    968b:	cmp    BYTE PTR [rcx],0x41
    968e:	jne    979a <decrypt.cb877afcdd0c01fb@@Base-0x1136>
    9694:	cmp    BYTE PTR [rcx+0x1],0x50
    9698:	jne    979a <decrypt.cb877afcdd0c01fb@@Base-0x1136>
    969e:	cmp    BYTE PTR [rcx+0x2],0x53
    96a2:	jne    979a <decrypt.cb877afcdd0c01fb@@Base-0x1136>
    96a8:	cmp    BYTE PTR [rcx+0x3],0x32
    96ac:	jne    979a <decrypt.cb877afcdd0c01fb@@Base-0x1136>
    96b2:	add    rcx,0x4
    96b6:	mov    QWORD PTR [rdi+0x68],rcx
    96ba:	add    edx,0xfffffffc
    96bd:	mov    DWORD PTR [rdi+0x70],edx
    96c0:	test   r8,r8
    96c3:	je     97c9 <decrypt.cb877afcdd0c01fb@@Base-0x1107>
    96c9:	test   rbp,rbp
    96cc:	je     97e5 <decrypt.cb877afcdd0c01fb@@Base-0x10eb>
    96d2:	cmp    QWORD PTR [rdi+0x38],0x0
    96d7:	je     97fe <decrypt.cb877afcdd0c01fb@@Base-0x10d2>
    96dd:	cmp    QWORD PTR [rdi+0x40],0x0
    96e2:	je     9817 <decrypt.cb877afcdd0c01fb@@Base-0x10b9>
    96e8:	cmp    QWORD PTR [rdi+0x78],0x0
    96ed:	je     9830 <decrypt.cb877afcdd0c01fb@@Base-0x10a0>
    96f3:	cmp    QWORD PTR [rdi+0x88],0x0
    96fb:	je     9849 <decrypt.cb877afcdd0c01fb@@Base-0x1087>
    9701:	mov    eax,DWORD PTR [rdi+0xac]
    9707:	cmp    eax,0x1
    970a:	jne    971a <decrypt.cb877afcdd0c01fb@@Base-0x11b6>
    970c:	cmp    QWORD PTR [rdi+0x98],0x0
    9714:	je     9862 <decrypt.cb877afcdd0c01fb@@Base-0x106e>
    971a:	mov    rcx,QWORD PTR [rip+0x147cf]        # 1def0 <dlopen@plt+0x18e0>
    9721:	xor    r14d,r14d
    9724:	cmp    DWORD PTR [rcx],0x4
    9727:	ja     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    972d:	cmp    DWORD PTR [rdi+0xa8],0x0
    9734:	lea    rcx,[rip+0xffffffffffffd18a]        # 68c5 <decrypt.cb877afcdd0c01fb@@Base-0x400b>
    973b:	lea    r8,[rip+0xffffffffffffd1a9]        # 68eb <decrypt.cb877afcdd0c01fb@@Base-0x3fe5>
    9742:	cmove  r8,rcx
    9746:	test   eax,eax
    9748:	lea    rax,[rip+0xffffffffffffd03e]        # 678d <decrypt.cb877afcdd0c01fb@@Base-0x4143>
    974f:	lea    r9,[rip+0xffffffffffffd26b]        # 69c1 <decrypt.cb877afcdd0c01fb@@Base-0x3f0f>
    9756:	cmove  r9,rax
    975a:	mov    r10d,DWORD PTR [rdi+0x50]
    975e:	mov    r11d,DWORD PTR [rdi+0x60]
    9762:	mov    ebp,DWORD PTR [rdi+0x70]
    9765:	sub    rsp,0x8
    9769:	lea    rsi,[rip+0xffffffffffffd2ee]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9770:	lea    rdx,[rip+0xffffffffffffd375]        # 6aec <decrypt.cb877afcdd0c01fb@@Base-0x3de4>
    9777:	xor    r14d,r14d
    977a:	mov    edi,0x4
    977f:	mov    rcx,rbx
    9782:	mov    eax,0x0
    9787:	push   rbp
    9788:	push   r11
    978a:	push   r10
    978c:	call   1c180 <__android_log_print@plt>
    9791:	add    rsp,0x20
    9795:	jmp    949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    979a:	mov    rax,QWORD PTR [rip+0x1474f]        # 1def0 <dlopen@plt+0x18e0>
    97a1:	cmp    DWORD PTR [rax],0x6
    97a4:	ja     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    97aa:	lea    rsi,[rip+0xffffffffffffd2ad]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    97b1:	lea    rdx,[rip+0xffffffffffffd264]        # 6a1c <decrypt.cb877afcdd0c01fb@@Base-0x3eb4>
    97b8:	mov    edi,0x6
    97bd:	xor    eax,eax
    97bf:	call   1c180 <__android_log_print@plt>
    97c4:	jmp    949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    97c9:	mov    rax,QWORD PTR [rip+0x14720]        # 1def0 <dlopen@plt+0x18e0>
    97d0:	cmp    DWORD PTR [rax],0x7
    97d3:	jae    949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    97d9:	lea    rdx,[rip+0xffffffffffffcf3a]        # 671a <decrypt.cb877afcdd0c01fb@@Base-0x41b6>
    97e0:	jmp    9879 <decrypt.cb877afcdd0c01fb@@Base-0x1057>
    97e5:	mov    rax,QWORD PTR [rip+0x14704]        # 1def0 <dlopen@plt+0x18e0>
    97ec:	cmp    DWORD PTR [rax],0x7
    97ef:	jae    949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    97f5:	lea    rdx,[rip+0xffffffffffffd268]        # 6a64 <decrypt.cb877afcdd0c01fb@@Base-0x3e6c>
    97fc:	jmp    9879 <decrypt.cb877afcdd0c01fb@@Base-0x1057>
    97fe:	mov    rax,QWORD PTR [rip+0x146eb]        # 1def0 <dlopen@plt+0x18e0>
    9805:	cmp    DWORD PTR [rax],0x7
    9808:	jae    949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    980e:	lea    rdx,[rip+0xffffffffffffd17f]        # 6994 <decrypt.cb877afcdd0c01fb@@Base-0x3f3c>
    9815:	jmp    9879 <decrypt.cb877afcdd0c01fb@@Base-0x1057>
    9817:	mov    rax,QWORD PTR [rip+0x146d2]        # 1def0 <dlopen@plt+0x18e0>
    981e:	cmp    DWORD PTR [rax],0x7
    9821:	jae    949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9827:	lea    rdx,[rip+0xffffffffffffcf82]        # 67b0 <decrypt.cb877afcdd0c01fb@@Base-0x4120>
    982e:	jmp    9879 <decrypt.cb877afcdd0c01fb@@Base-0x1057>
    9830:	mov    rax,QWORD PTR [rip+0x146b9]        # 1def0 <dlopen@plt+0x18e0>
    9837:	cmp    DWORD PTR [rax],0x7
    983a:	jae    949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9840:	lea    rdx,[rip+0xffffffffffffd03a]        # 6881 <decrypt.cb877afcdd0c01fb@@Base-0x404f>
    9847:	jmp    9879 <decrypt.cb877afcdd0c01fb@@Base-0x1057>
    9849:	mov    rax,QWORD PTR [rip+0x146a0]        # 1def0 <dlopen@plt+0x18e0>
    9850:	cmp    DWORD PTR [rax],0x7
    9853:	jae    949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9859:	lea    rdx,[rip+0xffffffffffffd25c]        # 6abc <decrypt.cb877afcdd0c01fb@@Base-0x3e14>
    9860:	jmp    9879 <decrypt.cb877afcdd0c01fb@@Base-0x1057>
    9862:	mov    rax,QWORD PTR [rip+0x14687]        # 1def0 <dlopen@plt+0x18e0>
    9869:	cmp    DWORD PTR [rax],0x6
    986c:	ja     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    9872:	lea    rdx,[rip+0xffffffffffffced8]        # 6751 <decrypt.cb877afcdd0c01fb@@Base-0x417f>
    9879:	lea    rsi,[rip+0xffffffffffffd1de]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9880:	mov    edi,0x6
    9885:	xor    eax,eax
    9887:	call   1c180 <__android_log_print@plt>
    988c:	mov    rax,QWORD PTR [rip+0x1465d]        # 1def0 <dlopen@plt+0x18e0>
    9893:	cmp    DWORD PTR [rax],0x6
    9896:	ja     949f <decrypt.cb877afcdd0c01fb@@Base-0x1431>
    989c:	lea    rsi,[rip+0xffffffffffffd1bb]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    98a3:	lea    rdx,[rip+0xffffffffffffceec]        # 6796 <decrypt.cb877afcdd0c01fb@@Base-0x413a>
    98aa:	jmp    9490 <decrypt.cb877afcdd0c01fb@@Base-0x1440>
    98af:	int3
    98b0:	push   rbp
    98b1:	push   r15
    98b3:	push   r14
    98b5:	push   r13
    98b7:	push   r12
    98b9:	push   rbx
    98ba:	sub    rsp,0x108
    98c1:	mov    QWORD PTR [rsp+0x38],rdx
    98c6:	mov    rax,QWORD PTR fs:0x28
    98cf:	mov    QWORD PTR [rsp+0x100],rax
    98d7:	mov    r8,QWORD PTR [rdi]
    98da:	test   r8,r8
    98dd:	je     997b <decrypt.cb877afcdd0c01fb@@Base-0xf55>
    98e3:	mov    ebp,0x3ea
    98e8:	test   rsi,rsi
    98eb:	je     a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    98f1:	mov    QWORD PTR [rsp+0x10],rsi
    98f6:	cmp    QWORD PTR [rsp+0x38],0x0
    98fc:	je     a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    9902:	mov    r13,rcx
    9905:	mov    rax,QWORD PTR [rip+0x145e4]        # 1def0 <dlopen@plt+0x18e0>
    990c:	cmp    DWORD PTR [rax],0x4
    990f:	mov    rbx,QWORD PTR [rsp+0x10]
    9914:	mov    QWORD PTR [rsp+0x8],rdi
    9919:	ja     993d <decrypt.cb877afcdd0c01fb@@Base-0xf93>
    991b:	lea    rsi,[rip+0xffffffffffffd13c]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9922:	lea    rdx,[rip+0xffffffffffffd059]        # 6982 <decrypt.cb877afcdd0c01fb@@Base-0x3f4e>
    9929:	mov    edi,0x4
    992e:	mov    rcx,rbx
    9931:	xor    eax,eax
    9933:	call   1c180 <__android_log_print@plt>
    9938:	mov    rdi,QWORD PTR [rsp+0x8]
    993d:	cmp    DWORD PTR [rdi+0xac],0x0
    9944:	mov    cl,BYTE PTR [rbx]
    9946:	je     99af <decrypt.cb877afcdd0c01fb@@Base-0xf21>
    9948:	test   cl,cl
    994a:	je     99ea <decrypt.cb877afcdd0c01fb@@Base-0xee6>
    9950:	lea    rax,[rbx+0x1]
    9954:	mov    edx,0x1505
    9959:	nop    DWORD PTR [rax+0x0]
    9960:	movzx  ecx,cl
    9963:	mov    ebp,edx
    9965:	shl    ebp,0x5
    9968:	add    ebp,edx
    996a:	add    ebp,ecx
    996c:	movzx  ecx,BYTE PTR [rax]
    996f:	add    rax,0x1
    9973:	mov    edx,ebp
    9975:	test   cl,cl
    9977:	jne    9960 <decrypt.cb877afcdd0c01fb@@Base-0xf70>
    9979:	jmp    99ef <decrypt.cb877afcdd0c01fb@@Base-0xee1>
    997b:	mov    rax,QWORD PTR [rip+0x1456e]        # 1def0 <dlopen@plt+0x18e0>
    9982:	mov    ebp,0x3f0
    9987:	cmp    DWORD PTR [rax],0x6
    998a:	ja     a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    9990:	lea    rsi,[rip+0xffffffffffffd0c7]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9997:	lea    rdx,[rip+0xffffffffffffcecd]        # 686b <decrypt.cb877afcdd0c01fb@@Base-0x4065>
    999e:	mov    edi,0x6
    99a3:	xor    eax,eax
    99a5:	call   1c180 <__android_log_print@plt>
    99aa:	jmp    a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    99af:	test   cl,cl
    99b1:	je     9b05 <decrypt.cb877afcdd0c01fb@@Base-0xdcb>
    99b7:	lea    rdx,[rbx+0x1]
    99bb:	xor    esi,esi
    99bd:	nop    DWORD PTR [rax]
    99c0:	shl    esi,0x4
    99c3:	movzx  eax,cl
    99c6:	add    eax,esi
    99c8:	mov    ecx,eax
    99ca:	and    ecx,0xfffffff
    99d0:	shr    eax,0x18
    99d3:	and    eax,0xfffffff0
    99d6:	xor    eax,ecx
    99d8:	movzx  ecx,BYTE PTR [rdx]
    99db:	add    rdx,0x1
    99df:	mov    esi,eax
    99e1:	test   cl,cl
    99e3:	jne    99c0 <decrypt.cb877afcdd0c01fb@@Base-0xf10>
    99e5:	jmp    9b07 <decrypt.cb877afcdd0c01fb@@Base-0xdc9>
    99ea:	mov    ebp,0x1505
    99ef:	mov    rsi,QWORD PTR [rdi+0x98]
    99f6:	mov    eax,ebp
    99f8:	shr    eax,0x6
    99fb:	xor    edx,edx
    99fd:	div    DWORD PTR [rdi+0xa0]
    9a03:	mov    cl,BYTE PTR [rdi+0xa4]
    9a09:	mov    eax,ebp
    9a0b:	shr    rax,cl
    9a0e:	mov    ebx,0x1
    9a13:	mov    ecx,eax
    9a15:	shl    rbx,cl
    9a18:	bts    rbx,rbp
    9a1c:	mov    rax,QWORD PTR [rsi+rdx*8]
    9a20:	and    rax,rbx
    9a23:	cmp    rax,rbx
    9a26:	jne    9af0 <decrypt.cb877afcdd0c01fb@@Base-0xde0>
    9a2c:	mov    rcx,QWORD PTR [rdi+0x78]
    9a30:	mov    eax,ebp
    9a32:	xor    edx,edx
    9a34:	div    DWORD PTR [rdi+0x80]
    9a3a:	mov    r15d,DWORD PTR [rcx+rdx*4]
    9a3e:	mov    r14d,DWORD PTR [rdi+0x94]
    9a45:	cmp    r15d,r14d
    9a48:	jb     9b9e <decrypt.cb877afcdd0c01fb@@Base-0xd32>
    9a4e:	mov    QWORD PTR [rsp+0x28],r13
    9a53:	mov    r12,QWORD PTR [rdi+0x88]
    9a5a:	or     ebp,0x1
    9a5d:	mov    r13d,r14d
    9a60:	neg    r13d
    9a63:	jmp    9a7d <decrypt.cb877afcdd0c01fb@@Base-0xe53>
    9a65:	cs nop WORD PTR [rax+rax*1+0x0]
    9a6f:	nop
    9a70:	add    r15d,0x1
    9a74:	test   bl,0x1
    9a77:	jne    9b90 <decrypt.cb877afcdd0c01fb@@Base-0xd40>
    9a7d:	lea    eax,[r15+r13*1]
    9a81:	mov    ebx,DWORD PTR [r12+rax*4]
    9a85:	mov    eax,ebx
    9a87:	or     eax,0x1
    9a8a:	cmp    ebp,eax
    9a8c:	jne    9a70 <decrypt.cb877afcdd0c01fb@@Base-0xe60>
    9a8e:	mov    eax,r15d
    9a91:	mov    rcx,QWORD PTR [rdi+0x40]
    9a95:	lea    rax,[rax+rax*2]
    9a99:	mov    esi,DWORD PTR [rcx+rax*8]
    9a9c:	add    rsi,QWORD PTR [rdi+0x38]
    9aa0:	mov    rdi,QWORD PTR [rsp+0x10]
    9aa5:	call   1c300 <strcmp@plt>
    9aaa:	mov    rdi,QWORD PTR [rsp+0x8]
    9aaf:	test   eax,eax
    9ab1:	jne    9a70 <decrypt.cb877afcdd0c01fb@@Base-0xe60>
    9ab3:	mov    rax,QWORD PTR [rip+0x14436]        # 1def0 <dlopen@plt+0x18e0>
    9aba:	cmp    DWORD PTR [rax],0x4
    9abd:	ja     9ae6 <decrypt.cb877afcdd0c01fb@@Base-0xdea>
    9abf:	lea    rsi,[rip+0xffffffffffffcf98]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9ac6:	lea    rdx,[rip+0xffffffffffffcc5d]        # 672a <decrypt.cb877afcdd0c01fb@@Base-0x41a6>
    9acd:	mov    edi,0x4
    9ad2:	mov    rcx,QWORD PTR [rsp+0x10]
    9ad7:	mov    r8d,r15d
    9ada:	xor    eax,eax
    9adc:	call   1c180 <__android_log_print@plt>
    9ae1:	mov    rdi,QWORD PTR [rsp+0x8]
    9ae6:	mov    r13,QWORD PTR [rsp+0x28]
    9aeb:	jmp    9c15 <decrypt.cb877afcdd0c01fb@@Base-0xcbb>
    9af0:	mov    r14d,DWORD PTR [rdi+0x94]
    9af7:	test   r14d,r14d
    9afa:	jne    9b9e <decrypt.cb877afcdd0c01fb@@Base-0xd32>
    9b00:	jmp    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    9b05:	xor    eax,eax
    9b07:	mov    rcx,QWORD PTR [rdi+0x78]
    9b0b:	xor    ebp,ebp
    9b0d:	xor    edx,edx
    9b0f:	div    DWORD PTR [rdi+0x80]
    9b15:	mov    r15d,DWORD PTR [rcx+rdx*4]
    9b19:	test   r15d,r15d
    9b1c:	je     a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    9b22:	mov    r14,QWORD PTR [rdi+0x38]
    9b26:	mov    r12,QWORD PTR [rdi+0x40]
    9b2a:	nop    WORD PTR [rax+rax*1+0x0]
    9b30:	mov    ebx,r15d
    9b33:	lea    rax,[rbx+rbx*2]
    9b37:	mov    esi,DWORD PTR [r12+rax*8]
    9b3b:	add    rsi,r14
    9b3e:	mov    rdi,QWORD PTR [rsp+0x10]
    9b43:	call   1c300 <strcmp@plt>
    9b48:	test   eax,eax
    9b4a:	je     9b66 <decrypt.cb877afcdd0c01fb@@Base-0xd6a>
    9b4c:	mov    rax,QWORD PTR [rsp+0x8]
    9b51:	mov    rax,QWORD PTR [rax+0x88]
    9b58:	mov    r15d,DWORD PTR [rax+rbx*4]
    9b5c:	test   r15d,r15d
    9b5f:	jne    9b30 <decrypt.cb877afcdd0c01fb@@Base-0xda0>
    9b61:	jmp    a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    9b66:	mov    rax,QWORD PTR [rip+0x14383]        # 1def0 <dlopen@plt+0x18e0>
    9b6d:	cmp    DWORD PTR [rax],0x4
    9b70:	ja     9c10 <decrypt.cb877afcdd0c01fb@@Base-0xcc0>
    9b76:	lea    rsi,[rip+0xffffffffffffcee1]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9b7d:	lea    rdx,[rip+0xffffffffffffceb7]        # 6a3b <decrypt.cb877afcdd0c01fb@@Base-0x3e95>
    9b84:	mov    edi,0x4
    9b89:	mov    rcx,QWORD PTR [rsp+0x10]
    9b8e:	jmp    9c06 <decrypt.cb877afcdd0c01fb@@Base-0xcca>
    9b90:	mov    r13,QWORD PTR [rsp+0x28]
    9b95:	test   r14d,r14d
    9b98:	je     a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    9b9e:	mov    r12,QWORD PTR [rdi+0x38]
    9ba2:	mov    rbp,QWORD PTR [rdi+0x40]
    9ba6:	mov    ebx,r14d
    9ba9:	xor    r15d,r15d
    9bac:	mov    r14,QWORD PTR [rsp+0x10]
    9bb1:	cs nop WORD PTR [rax+rax*1+0x0]
    9bbb:	nop    DWORD PTR [rax+rax*1+0x0]
    9bc0:	mov    edi,DWORD PTR [rbp+0x0]
    9bc3:	add    rdi,r12
    9bc6:	mov    rsi,r14
    9bc9:	call   1c300 <strcmp@plt>
    9bce:	test   eax,eax
    9bd0:	je     9be4 <decrypt.cb877afcdd0c01fb@@Base-0xcec>
    9bd2:	add    r15,0x1
    9bd6:	add    rbp,0x18
    9bda:	cmp    rbx,r15
    9bdd:	jne    9bc0 <decrypt.cb877afcdd0c01fb@@Base-0xd10>
    9bdf:	jmp    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    9be4:	mov    rax,QWORD PTR [rip+0x14305]        # 1def0 <dlopen@plt+0x18e0>
    9beb:	cmp    DWORD PTR [rax],0x5
    9bee:	jae    9c10 <decrypt.cb877afcdd0c01fb@@Base-0xcc0>
    9bf0:	lea    rsi,[rip+0xffffffffffffce67]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    9bf7:	lea    rdx,[rip+0xffffffffffffcbc2]        # 67c0 <decrypt.cb877afcdd0c01fb@@Base-0x4110>
    9bfe:	mov    edi,0x4
    9c03:	mov    rcx,r14
    9c06:	mov    r8d,r15d
    9c09:	xor    eax,eax
    9c0b:	call   1c180 <__android_log_print@plt>
    9c10:	mov    rdi,QWORD PTR [rsp+0x8]
    9c15:	mov    rbx,QWORD PTR [rdi+0x48]
    9c19:	test   rbx,rbx
    9c1c:	je     9ca0 <decrypt.cb877afcdd0c01fb@@Base-0xc30>
    9c22:	mov    r14d,DWORD PTR [rdi+0x50]
    9c26:	add    r14,rbx
    9c29:	xor    eax,eax
    9c2b:	cmp    DWORD PTR [rdi+0xa8],0x0
    9c32:	setne  al
    9c35:	lea    r12,[rax*8+0x10]
    9c3d:	nop    DWORD PTR [rax]
    9c40:	cmp    rbx,r14
    9c43:	jae    9ca0 <decrypt.cb877afcdd0c01fb@@Base-0xc30>
    9c45:	test   rbx,rbx
    9c48:	je     9ca0 <decrypt.cb877afcdd0c01fb@@Base-0xc30>
    9c4a:	cmp    DWORD PTR [rdi+0xa8],0x0
    9c51:	lea    rsi,[rip+0xffffffffffffccc3]        # 691b <decrypt.cb877afcdd0c01fb@@Base-0x3fb5>
    9c58:	je     9c61 <decrypt.cb877afcdd0c01fb@@Base-0xc6f>
    9c5a:	lea    rsi,[rip+0xffffffffffffcaaf]        # 6710 <decrypt.cb877afcdd0c01fb@@Base-0x41c0>
    9c61:	sub    rsp,0x8
    9c65:	mov    edx,0x1
    9c6a:	mov    rcx,QWORD PTR [rsp+0x18]
    9c6f:	mov    r8,QWORD PTR [rsp+0x40]
    9c74:	mov    r9,r13
    9c77:	lea    rax,[rsp+0x7c]
    9c7c:	push   rax
    9c7d:	push   rbx
    9c7e:	push   r15
    9c80:	call   a3e0 <decrypt.cb877afcdd0c01fb@@Base-0x4f0>
    9c85:	add    rsp,0x20
    9c89:	test   eax,eax
    9c8b:	jne    9e64 <decrypt.cb877afcdd0c01fb@@Base-0xa6c>
    9c91:	add    rbx,r12
    9c94:	cmp    DWORD PTR [rsp+0x74],0x0
    9c99:	mov    rdi,QWORD PTR [rsp+0x8]
    9c9e:	je     9c40 <decrypt.cb877afcdd0c01fb@@Base-0xc90>
    9ca0:	mov    rbx,QWORD PTR [rdi+0x58]
    9ca4:	test   rbx,rbx
    9ca7:	je     9d24 <decrypt.cb877afcdd0c01fb@@Base-0xbac>
    9ca9:	mov    r14d,DWORD PTR [rdi+0x60]
    9cad:	add    r14,rbx
    9cb0:	xor    eax,eax
    9cb2:	cmp    DWORD PTR [rdi+0xa8],0x0
    9cb9:	setne  al
    9cbc:	lea    r12,[rax*8+0x10]
    9cc4:	cmp    rbx,r14
    9cc7:	jb     9d06 <decrypt.cb877afcdd0c01fb@@Base-0xbca>
    9cc9:	jmp    9d24 <decrypt.cb877afcdd0c01fb@@Base-0xbac>
    9ccb:	nop    DWORD PTR [rax+rax*1+0x0]
    9cd0:	sub    rsp,0x8
    9cd4:	xor    edx,edx
    9cd6:	mov    rcx,QWORD PTR [rsp+0x18]
    9cdb:	mov    r8,QWORD PTR [rsp+0x40]
    9ce0:	mov    r9,r13
    9ce3:	push   0x0
    9ce5:	push   rbx
    9ce6:	add    rbx,r12
    9ce9:	push   r15
    9ceb:	call   a3e0 <decrypt.cb877afcdd0c01fb@@Base-0x4f0>
    9cf0:	mov    rdi,QWORD PTR [rsp+0x28]
    9cf5:	add    rsp,0x20
    9cf9:	test   eax,eax
    9cfb:	jne    9e64 <decrypt.cb877afcdd0c01fb@@Base-0xa6c>
    9d01:	cmp    rbx,r14
    9d04:	jae    9d24 <decrypt.cb877afcdd0c01fb@@Base-0xbac>
    9d06:	test   rbx,rbx
    9d09:	je     9d24 <decrypt.cb877afcdd0c01fb@@Base-0xbac>
    9d0b:	cmp    DWORD PTR [rdi+0xa8],0x0
    9d12:	lea    rsi,[rip+0xffffffffffffce1f]        # 6b38 <decrypt.cb877afcdd0c01fb@@Base-0x3d98>
    9d19:	je     9cd0 <decrypt.cb877afcdd0c01fb@@Base-0xc00>
    9d1b:	lea    rsi,[rip+0xffffffffffffcb55]        # 6877 <decrypt.cb877afcdd0c01fb@@Base-0x4059>
    9d22:	jmp    9cd0 <decrypt.cb877afcdd0c01fb@@Base-0xc00>
    9d24:	mov    r14,QWORD PTR [rdi+0x68]
    9d28:	test   r14,r14
    9d2b:	je     a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    9d31:	mov    r8d,DWORD PTR [rdi+0x70]
    9d35:	mov    eax,DWORD PTR [rdi+0xa8]
    9d3b:	xorps  xmm0,xmm0
    9d3e:	movups XMMWORD PTR [rsp+0xe8],xmm0
    9d46:	movups XMMWORD PTR [rsp+0xd8],xmm0
    9d4e:	movups XMMWORD PTR [rsp+0xc8],xmm0
    9d56:	movups XMMWORD PTR [rsp+0xb8],xmm0
    9d5e:	movups XMMWORD PTR [rsp+0xa8],xmm0
    9d66:	movups XMMWORD PTR [rsp+0x98],xmm0
    9d6e:	movups XMMWORD PTR [rsp+0x88],xmm0
    9d76:	mov    QWORD PTR [rsp+0xf8],0x0
    9d82:	mov    QWORD PTR [rsp+0x78],r14
    9d87:	add    r8,r14
    9d8a:	mov    QWORD PTR [rsp+0x80],r8
    9d92:	mov    DWORD PTR [rsp+0x1c],eax
    9d96:	mov    DWORD PTR [rsp+0xf8],eax
    9d9d:	xor    r10d,r10d
    9da0:	xor    ebx,ebx
    9da2:	xor    ecx,ecx
    9da4:	mov    QWORD PTR [rsp+0x28],r13
    9da9:	nop    DWORD PTR [rax+0x0]
    9db0:	cmp    r14,r8
    9db3:	jae    9e6b <decrypt.cb877afcdd0c01fb@@Base-0xa65>
    9db9:	lea    rax,[r14+0x1]
    9dbd:	mov    QWORD PTR [rsp+0x78],rax
    9dc2:	movzx  edx,BYTE PTR [r14]
    9dc6:	mov    esi,edx
    9dc8:	and    esi,0x7f
    9dcb:	shl    rsi,cl
    9dce:	or     rbx,rsi
    9dd1:	add    rcx,0x7
    9dd5:	mov    r14,rax
    9dd8:	test   dl,dl
    9dda:	js     9db0 <decrypt.cb877afcdd0c01fb@@Base-0xb20>
    9ddc:	mov    rsi,0xffffffffffffffff
    9de3:	shl    rsi,cl
    9de6:	xor    r10d,r10d
    9de9:	test   dl,0x40
    9dec:	cmove  rsi,r10
    9df0:	cmp    rcx,0x3f
    9df4:	cmova  rsi,r10
    9df8:	or     rbx,rsi
    9dfb:	mov    QWORD PTR [rsp+0x88],rbx
    9e03:	xor    edx,edx
    9e05:	xor    ecx,ecx
    9e07:	nop    WORD PTR [rax+rax*1+0x0]
    9e10:	cmp    rax,r8
    9e13:	jae    9e6f <decrypt.cb877afcdd0c01fb@@Base-0xa61>
    9e15:	lea    r14,[rax+0x1]
    9e19:	mov    QWORD PTR [rsp+0x78],r14
    9e1e:	movzx  esi,BYTE PTR [rax]
    9e21:	mov    eax,esi
    9e23:	and    eax,0x7f
    9e26:	shl    rax,cl
    9e29:	or     rdx,rax
    9e2c:	add    rcx,0x7
    9e30:	mov    rax,r14
    9e33:	test   sil,sil
    9e36:	js     9e10 <decrypt.cb877afcdd0c01fb@@Base-0xac0>
    9e38:	mov    rax,0xffffffffffffffff
    9e3f:	shl    rax,cl
    9e42:	xor    ebp,ebp
    9e44:	test   sil,0x40
    9e48:	cmove  rax,rbp
    9e4c:	cmp    rcx,0x3f
    9e50:	cmova  rax,rbp
    9e54:	or     rdx,rax
    9e57:	mov    QWORD PTR [rsp+0xe0],rdx
    9e5f:	mov    r10,rdx
    9e62:	jmp    9e72 <decrypt.cb877afcdd0c01fb@@Base-0xa5e>
    9e64:	mov    ebp,eax
    9e66:	jmp    a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    9e6b:	xor    ebx,ebx
    9e6d:	jmp    9e72 <decrypt.cb877afcdd0c01fb@@Base-0xa5e>
    9e6f:	mov    r14,rax
    9e72:	cmp    DWORD PTR [rsp+0x1c],0x0
    9e77:	setne  al
    9e7a:	xor    al,0x1
    9e7c:	mov    BYTE PTR [rsp+0x7],al
    9e80:	xor    r13d,r13d
    9e83:	xor    r9d,r9d
    9e86:	xor    r11d,r11d
    9e89:	xor    eax,eax
    9e8b:	mov    QWORD PTR [rsp+0x30],rax
    9e90:	xor    r12d,r12d
    9e93:	xor    ecx,ecx
    9e95:	xor    eax,eax
    9e97:	cmp    rax,rbx
    9e9a:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    9ea0:	cmp    rcx,r12
    9ea3:	mov    QWORD PTR [rsp+0x48],rax
    9ea8:	jne    9f95 <decrypt.cb877afcdd0c01fb@@Base-0x93b>
    9eae:	mov    QWORD PTR [rsp+0x20],r9
    9eb3:	xor    ebp,ebp
    9eb5:	xor    ecx,ecx
    9eb7:	nop    WORD PTR [rax+rax*1+0x0]
    9ec0:	cmp    r14,r8
    9ec3:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    9ec9:	lea    rax,[r14+0x1]
    9ecd:	mov    QWORD PTR [rsp+0x78],rax
    9ed2:	movzx  edx,BYTE PTR [r14]
    9ed6:	mov    esi,edx
    9ed8:	and    esi,0x7f
    9edb:	shl    rsi,cl
    9ede:	or     rbp,rsi
    9ee1:	add    rcx,0x7
    9ee5:	mov    r14,rax
    9ee8:	test   dl,dl
    9eea:	js     9ec0 <decrypt.cb877afcdd0c01fb@@Base-0xa10>
    9eec:	mov    rsi,0xffffffffffffffff
    9ef3:	shl    rsi,cl
    9ef6:	test   dl,0x40
    9ef9:	mov    edx,0x0
    9efe:	cmove  rsi,rdx
    9f02:	cmp    rcx,0x3f
    9f06:	cmova  rsi,rdx
    9f0a:	or     rbp,rsi
    9f0d:	mov    QWORD PTR [rsp+0x90],rbp
    9f15:	xor    r12d,r12d
    9f18:	xor    ecx,ecx
    9f1a:	nop    WORD PTR [rax+rax*1+0x0]
    9f20:	cmp    rax,r8
    9f23:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    9f29:	lea    rdx,[rax+0x1]
    9f2d:	mov    QWORD PTR [rsp+0x78],rdx
    9f32:	movzx  esi,BYTE PTR [rax]
    9f35:	mov    eax,esi
    9f37:	and    eax,0x7f
    9f3a:	shl    rax,cl
    9f3d:	or     r12,rax
    9f40:	add    rcx,0x7
    9f44:	mov    rax,rdx
    9f47:	test   sil,sil
    9f4a:	js     9f20 <decrypt.cb877afcdd0c01fb@@Base-0x9b0>
    9f4c:	mov    rax,0xffffffffffffffff
    9f53:	shl    rax,cl
    9f56:	test   sil,0x40
    9f5a:	mov    esi,0x0
    9f5f:	cmove  rax,rsi
    9f63:	cmp    rcx,0x3f
    9f67:	cmova  rax,rsi
    9f6b:	or     r12,rax
    9f6e:	mov    QWORD PTR [rsp+0x98],r12
    9f76:	test   r12b,0x2
    9f7a:	jne    a20c <decrypt.cb877afcdd0c01fb@@Base-0x6c4>
    9f80:	mov    rax,rdx
    9f83:	test   r12b,0x1
    9f87:	jne    a271 <decrypt.cb877afcdd0c01fb@@Base-0x65f>
    9f8d:	mov    r14,rax
    9f90:	jmp    a2ca <decrypt.cb877afcdd0c01fb@@Base-0x606>
    9f95:	mov    rbp,r12
    9f98:	add    rcx,0x1
    9f9c:	mov    r12,QWORD PTR [rsp+0x30]
    9fa1:	mov    QWORD PTR [rsp+0x40],rcx
    9fa6:	mov    QWORD PTR [rsp+0x20],r9
    9fab:	test   r12b,0x2
    9faf:	jne    a017 <decrypt.cb877afcdd0c01fb@@Base-0x8b9>
    9fb1:	mov    r9,r12
    9fb4:	mov    r12,rbp
    9fb7:	xor    eax,eax
    9fb9:	xor    ecx,ecx
    9fbb:	nop    DWORD PTR [rax+rax*1+0x0]
    9fc0:	cmp    r14,r8
    9fc3:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    9fc9:	lea    rdx,[r14+0x1]
    9fcd:	mov    QWORD PTR [rsp+0x78],rdx
    9fd2:	movzx  ebp,BYTE PTR [r14]
    9fd6:	mov    esi,ebp
    9fd8:	and    esi,0x7f
    9fdb:	shl    rsi,cl
    9fde:	or     rax,rsi
    9fe1:	add    rcx,0x7
    9fe5:	mov    r14,rdx
    9fe8:	test   bpl,bpl
    9feb:	js     9fc0 <decrypt.cb877afcdd0c01fb@@Base-0x910>
    9fed:	mov    rsi,0xffffffffffffffff
    9ff4:	shl    rsi,cl
    9ff7:	test   bpl,0x40
    9ffb:	mov    ebp,0x0
    a000:	cmove  rsi,rbp
    a004:	cmp    rcx,0x3f
    a008:	cmova  rsi,rbp
    a00c:	or     rax,rsi
    a00f:	mov    rbp,r12
    a012:	mov    r12,r9
    a015:	jmp    a01d <decrypt.cb877afcdd0c01fb@@Base-0x8b3>
    a017:	mov    rax,r11
    a01a:	mov    rdx,r14
    a01d:	add    r10,rax
    a020:	mov    QWORD PTR [rsp+0xe0],r10
    a028:	test   r12b,0x1
    a02c:	jne    a08b <decrypt.cb877afcdd0c01fb@@Base-0x845>
    a02e:	xor    r13d,r13d
    a031:	xor    ecx,ecx
    a033:	cmp    rdx,r8
    a036:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    a03c:	lea    rax,[rdx+0x1]
    a040:	mov    QWORD PTR [rsp+0x78],rax
    a045:	movzx  esi,BYTE PTR [rdx]
    a048:	mov    edx,esi
    a04a:	and    edx,0x7f
    a04d:	shl    rdx,cl
    a050:	or     r13,rdx
    a053:	add    rcx,0x7
    a057:	mov    rdx,rax
    a05a:	test   sil,sil
    a05d:	js     a033 <decrypt.cb877afcdd0c01fb@@Base-0x89d>
    a05f:	mov    rdx,0xffffffffffffffff
    a066:	shl    rdx,cl
    a069:	test   sil,0x40
    a06d:	mov    esi,0x0
    a072:	cmove  rdx,rsi
    a076:	cmp    rcx,0x3f
    a07a:	cmova  rdx,rsi
    a07e:	or     r13,rdx
    a081:	mov    QWORD PTR [rsp+0xe8],r13
    a089:	jmp    a08e <decrypt.cb877afcdd0c01fb@@Base-0x842>
    a08b:	mov    rax,rdx
    a08e:	mov    ecx,r12d
    a091:	and    ecx,0xc
    a094:	cmp    rcx,0x8
    a098:	setne  cl
    a09b:	or     cl,BYTE PTR [rsp+0x7]
    a09f:	jne    a10a <decrypt.cb877afcdd0c01fb@@Base-0x7c6>
    a0a1:	xor    edx,edx
    a0a3:	xor    ecx,ecx
    a0a5:	cmp    rax,r8
    a0a8:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    a0ae:	lea    r14,[rax+0x1]
    a0b2:	mov    QWORD PTR [rsp+0x78],r14
    a0b7:	movzx  esi,BYTE PTR [rax]
    a0ba:	mov    eax,esi
    a0bc:	and    eax,0x7f
    a0bf:	shl    rax,cl
    a0c2:	or     rdx,rax
    a0c5:	add    rcx,0x7
    a0c9:	mov    rax,r14
    a0cc:	test   sil,sil
    a0cf:	js     a0a5 <decrypt.cb877afcdd0c01fb@@Base-0x82b>
    a0d1:	mov    QWORD PTR [rsp+0x50],r11
    a0d6:	mov    rax,0xffffffffffffffff
    a0dd:	shl    rax,cl
    a0e0:	test   sil,0x40
    a0e4:	mov    esi,0x0
    a0e9:	cmove  rax,rsi
    a0ed:	cmp    rcx,0x3f
    a0f1:	cmova  rax,rsi
    a0f5:	or     rdx,rax
    a0f8:	mov    r9,QWORD PTR [rsp+0x20]
    a0fd:	add    r9,rdx
    a100:	mov    QWORD PTR [rsp+0xf0],r9
    a108:	jmp    a117 <decrypt.cb877afcdd0c01fb@@Base-0x7b9>
    a10a:	mov    QWORD PTR [rsp+0x50],r11
    a10f:	mov    r14,rax
    a112:	mov    r9,QWORD PTR [rsp+0x20]
    a117:	mov    rcx,QWORD PTR [rsp+0x40]
    a11c:	mov    QWORD PTR [rsp+0x30],r12
    a121:	mov    rax,QWORD PTR [rsp+0x48]
    a126:	add    rax,0x1
    a12a:	mov    QWORD PTR [rsp+0x48],rax
    a12f:	mov    QWORD PTR [rsp+0xa8],rax
    a137:	mov    QWORD PTR [rsp+0xb0],rcx
    a13f:	cmp    DWORD PTR [rsp+0x1c],0x0
    a144:	mov    QWORD PTR [rsp+0x68],r10
    a149:	mov    QWORD PTR [rsp+0x60],r8
    a14e:	mov    QWORD PTR [rsp+0x58],r13
    a153:	mov    r12,rbp
    a156:	je     a17d <decrypt.cb877afcdd0c01fb@@Base-0x753>
    a158:	mov    QWORD PTR [rsp+0xb8],r10
    a160:	mov    QWORD PTR [rsp+0xc0],r13
    a168:	mov    r13,r9
    a16b:	mov    QWORD PTR [rsp+0xc8],r9
    a173:	lea    rax,[rsp+0xb8]
    a17b:	jmp    a19b <decrypt.cb877afcdd0c01fb@@Base-0x735>
    a17d:	mov    rax,r13
    a180:	mov    r13,r9
    a183:	mov    QWORD PTR [rsp+0xd0],r10
    a18b:	mov    QWORD PTR [rsp+0xd8],rax
    a193:	lea    rax,[rsp+0xd0]
    a19b:	cmp    DWORD PTR [rdi+0xa8],0x0
    a1a2:	lea    rsi,[rip+0xffffffffffffc821]        # 69ca <decrypt.cb877afcdd0c01fb@@Base-0x3f06>
    a1a9:	lea    rcx,[rip+0xffffffffffffc828]        # 69d8 <decrypt.cb877afcdd0c01fb@@Base-0x3ef8>
    a1b0:	cmove  rsi,rcx
    a1b4:	sub    rsp,0x8
    a1b8:	xor    edx,edx
    a1ba:	mov    rcx,QWORD PTR [rsp+0x18]
    a1bf:	mov    r8,QWORD PTR [rsp+0x40]
    a1c4:	mov    r9,QWORD PTR [rsp+0x30]
    a1c9:	push   0x0
    a1cb:	push   rax
    a1cc:	push   r15
    a1ce:	call   a3e0 <decrypt.cb877afcdd0c01fb@@Base-0x4f0>
    a1d3:	mov    rdi,QWORD PTR [rsp+0x28]
    a1d8:	add    rsp,0x20
    a1dc:	mov    ebp,eax
    a1de:	test   eax,eax
    a1e0:	mov    r8,QWORD PTR [rsp+0x60]
    a1e5:	mov    r10,QWORD PTR [rsp+0x68]
    a1ea:	mov    r9,r13
    a1ed:	mov    r13,QWORD PTR [rsp+0x58]
    a1f2:	mov    r11,QWORD PTR [rsp+0x50]
    a1f7:	mov    rax,QWORD PTR [rsp+0x48]
    a1fc:	mov    rcx,QWORD PTR [rsp+0x40]
    a201:	je     9e97 <decrypt.cb877afcdd0c01fb@@Base-0xa39>
    a207:	jmp    a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    a20c:	xor    r11d,r11d
    a20f:	xor    ecx,ecx
    a211:	cmp    rdx,r8
    a214:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    a21a:	lea    rax,[rdx+0x1]
    a21e:	mov    QWORD PTR [rsp+0x78],rax
    a223:	movzx  esi,BYTE PTR [rdx]
    a226:	mov    edx,esi
    a228:	and    edx,0x7f
    a22b:	shl    rdx,cl
    a22e:	or     r11,rdx
    a231:	add    rcx,0x7
    a235:	mov    rdx,rax
    a238:	test   sil,sil
    a23b:	js     a211 <decrypt.cb877afcdd0c01fb@@Base-0x6bf>
    a23d:	mov    rdx,0xffffffffffffffff
    a244:	shl    rdx,cl
    a247:	test   sil,0x40
    a24b:	mov    esi,0x0
    a250:	cmove  rdx,rsi
    a254:	cmp    rcx,0x3f
    a258:	cmova  rdx,rsi
    a25c:	or     r11,rdx
    a25f:	mov    QWORD PTR [rsp+0xa0],r11
    a267:	test   r12b,0x1
    a26b:	je     9f8d <decrypt.cb877afcdd0c01fb@@Base-0x943>
    a271:	xor    r13d,r13d
    a274:	xor    ecx,ecx
    a276:	cmp    rax,r8
    a279:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    a27f:	lea    r14,[rax+0x1]
    a283:	mov    QWORD PTR [rsp+0x78],r14
    a288:	movzx  edx,BYTE PTR [rax]
    a28b:	mov    eax,edx
    a28d:	and    eax,0x7f
    a290:	shl    rax,cl
    a293:	or     r13,rax
    a296:	add    rcx,0x7
    a29a:	mov    rax,r14
    a29d:	test   dl,dl
    a29f:	js     a276 <decrypt.cb877afcdd0c01fb@@Base-0x65a>
    a2a1:	mov    rax,0xffffffffffffffff
    a2a8:	shl    rax,cl
    a2ab:	test   dl,0x40
    a2ae:	mov    edx,0x0
    a2b3:	cmove  rax,rdx
    a2b7:	cmp    rcx,0x3f
    a2bb:	cmova  rax,rdx
    a2bf:	or     r13,rax
    a2c2:	mov    QWORD PTR [rsp+0xe8],r13
    a2ca:	mov    eax,r12d
    a2cd:	and    eax,0xc
    a2d0:	cmp    rax,0xc
    a2d4:	jne    a351 <decrypt.cb877afcdd0c01fb@@Base-0x57f>
    a2d6:	mov    QWORD PTR [rsp+0x30],r12
    a2db:	cmp    DWORD PTR [rsp+0x1c],0x0
    a2e0:	je     a3a6 <decrypt.cb877afcdd0c01fb@@Base-0x52a>
    a2e6:	mov    r12,rbp
    a2e9:	xor    eax,eax
    a2eb:	xor    ecx,ecx
    a2ed:	cmp    r14,r8
    a2f0:	jae    a37d <decrypt.cb877afcdd0c01fb@@Base-0x553>
    a2f6:	lea    rdx,[r14+0x1]
    a2fa:	mov    QWORD PTR [rsp+0x78],rdx
    a2ff:	movzx  ebp,BYTE PTR [r14]
    a303:	mov    esi,ebp
    a305:	and    esi,0x7f
    a308:	shl    rsi,cl
    a30b:	or     rax,rsi
    a30e:	add    rcx,0x7
    a312:	mov    r14,rdx
    a315:	test   bpl,bpl
    a318:	js     a2ed <decrypt.cb877afcdd0c01fb@@Base-0x5e3>
    a31a:	mov    rsi,0xffffffffffffffff
    a321:	shl    rsi,cl
    a324:	test   bpl,0x40
    a328:	mov    ebp,0x0
    a32d:	cmove  rsi,rbp
    a331:	cmp    rcx,0x3f
    a335:	cmova  rsi,rbp
    a339:	or     rax,rsi
    a33c:	mov    r9,QWORD PTR [rsp+0x20]
    a341:	add    r9,rax
    a344:	mov    r14,rdx
    a347:	mov    rbp,r12
    a34a:	mov    r12,QWORD PTR [rsp+0x30]
    a34f:	jmp    a35f <decrypt.cb877afcdd0c01fb@@Base-0x571>
    a351:	test   r12b,0x8
    a355:	mov    r9,QWORD PTR [rsp+0x20]
    a35a:	jne    a367 <decrypt.cb877afcdd0c01fb@@Base-0x569>
    a35c:	xor    r9d,r9d
    a35f:	mov    QWORD PTR [rsp+0xf0],r9
    a367:	mov    QWORD PTR [rsp+0xb0],0x0
    a373:	mov    ecx,0x1
    a378:	jmp    9fa1 <decrypt.cb877afcdd0c01fb@@Base-0x92f>
    a37d:	xor    ebp,ebp
    a37f:	mov    rax,QWORD PTR fs:0x28
    a388:	cmp    rax,QWORD PTR [rsp+0x100]
    a390:	jne    a3cc <decrypt.cb877afcdd0c01fb@@Base-0x504>
    a392:	mov    eax,ebp
    a394:	add    rsp,0x108
    a39b:	pop    rbx
    a39c:	pop    r12
    a39e:	pop    r13
    a3a0:	pop    r14
    a3a2:	pop    r15
    a3a4:	pop    rbp
    a3a5:	ret
    a3a6:	mov    rax,QWORD PTR [rip+0x13b43]        # 1def0 <dlopen@plt+0x18e0>
    a3ad:	cmp    DWORD PTR [rax],0x6
    a3b0:	mov    ebp,0x0
    a3b5:	ja     a37f <decrypt.cb877afcdd0c01fb@@Base-0x551>
    a3b7:	lea    rsi,[rip+0xffffffffffffc6a0]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    a3be:	lea    rdx,[rip+0xffffffffffffc6cc]        # 6a91 <decrypt.cb877afcdd0c01fb@@Base-0x3e3f>
    a3c5:	xor    ebp,ebp
    a3c7:	jmp    999e <decrypt.cb877afcdd0c01fb@@Base-0xf32>
    a3cc:	call   1c1f0 <__stack_chk_fail@plt>
    a3d1:	int3
    a3d2:	int3
    a3d3:	int3
    a3d4:	int3
    a3d5:	int3
    a3d6:	int3
    a3d7:	int3
    a3d8:	int3
    a3d9:	int3
    a3da:	int3
    a3db:	int3
    a3dc:	int3
    a3dd:	int3
    a3de:	int3
    a3df:	int3
    a3e0:	push   rbp
    a3e1:	push   r15
    a3e3:	push   r14
    a3e5:	push   r13
    a3e7:	push   r12
    a3e9:	push   rbx
    a3ea:	sub    rsp,0x28
    a3ee:	mov    r10,r8
    a3f1:	mov    r14,rsi
    a3f4:	mov    r13,rdi
    a3f7:	mov    r15,QWORD PTR [rsp+0x70]
    a3fc:	mov    rbx,QWORD PTR [rsp+0x68]
    a401:	mov    esi,DWORD PTR [rsp+0x60]
    a405:	mov    rax,QWORD PTR fs:0x28
    a40e:	mov    QWORD PTR [rsp+0x20],rax
    a413:	test   r15,r15
    a416:	je     a41f <decrypt.cb877afcdd0c01fb@@Base-0x4b1>
    a418:	mov    DWORD PTR [r15],0x0
    a41f:	mov    rax,QWORD PTR [rbx+0x8]
    a423:	mov    rdi,rax
    a426:	shr    rdi,0x20
    a42a:	mov    esi,esi
    a42c:	xor    ebp,ebp
    a42e:	cmp    rdi,rsi
    a431:	jne    a620 <decrypt.cb877afcdd0c01fb@@Base-0x2b0>
    a437:	mov    rbx,QWORD PTR [rbx]
    a43a:	test   edx,edx
    a43c:	je     a44a <decrypt.cb877afcdd0c01fb@@Base-0x486>
    a43e:	mov    esi,eax
    a440:	cmp    rsi,0x7
    a444:	jne    a620 <decrypt.cb877afcdd0c01fb@@Base-0x2b0>
    a44a:	test   edx,edx
    a44c:	je     a540 <decrypt.cb877afcdd0c01fb@@Base-0x390>
    a452:	mov    QWORD PTR [rsp+0x10],r9
    a457:	mov    r12,QWORD PTR [rip+0x13a92]        # 1def0 <dlopen@plt+0x18e0>
    a45e:	cmp    DWORD PTR [r12],0x4
    a463:	ja     a498 <decrypt.cb877afcdd0c01fb@@Base-0x438>
    a465:	lea    rsi,[rip+0xffffffffffffc5f2]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    a46c:	lea    rdx,[rip+0xffffffffffffc3dd]        # 6850 <decrypt.cb877afcdd0c01fb@@Base-0x4080>
    a473:	mov    edi,0x4
    a478:	mov    r8,r14
    a47b:	mov    r12,r10
    a47e:	mov    r9,rbx
    a481:	xor    eax,eax
    a483:	mov    rbp,rcx
    a486:	call   1c180 <__android_log_print@plt>
    a48b:	mov    r10,r12
    a48e:	mov    r12,QWORD PTR [rip+0x13a5b]        # 1def0 <dlopen@plt+0x18e0>
    a495:	mov    rcx,rbp
    a498:	test   r15,r15
    a49b:	je     a4a4 <decrypt.cb877afcdd0c01fb@@Base-0x42c>
    a49d:	mov    DWORD PTR [r15],0x1
    a4a4:	add    rbx,QWORD PTR [r13+0x10]
    a4a8:	mov    ebp,0x3ef
    a4ad:	cmp    rbx,QWORD PTR [r13+0x8]
    a4b1:	jb     a620 <decrypt.cb877afcdd0c01fb@@Base-0x2b0>
    a4b7:	mov    DWORD PTR [rsp+0x1c],0x0
    a4bf:	cmp    QWORD PTR [rbx],r10
    a4c2:	je     a61e <decrypt.cb877afcdd0c01fb@@Base-0x2b2>
    a4c8:	mov    r15,r10
    a4cb:	mov    QWORD PTR [rsp+0x8],rcx
    a4d0:	mov    rsi,QWORD PTR [r13+0x0]
    a4d4:	lea    rdx,[rsp+0x1c]
    a4d9:	mov    rdi,rbx
    a4dc:	call   a860 <decrypt.cb877afcdd0c01fb@@Base-0x70>
    a4e1:	test   eax,eax
    a4e3:	je     a557 <decrypt.cb877afcdd0c01fb@@Base-0x379>
    a4e5:	mov    ebp,eax
    a4e7:	cmp    DWORD PTR [r12],0x6
    a4ec:	ja     a620 <decrypt.cb877afcdd0c01fb@@Base-0x2b0>
    a4f2:	lea    rsi,[rip+0xffffffffffffc565]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    a4f9:	lea    rdx,[rip+0xffffffffffffc32e]        # 682e <decrypt.cb877afcdd0c01fb@@Base-0x40a2>
    a500:	mov    edi,0x6
    a505:	mov    ecx,ebp
    a507:	xor    eax,eax
    a509:	call   1c180 <__android_log_print@plt>
    a50e:	cmp    DWORD PTR [r12],0x6
    a513:	mov    rcx,QWORD PTR [rsp+0x8]
    a518:	ja     a620 <decrypt.cb877afcdd0c01fb@@Base-0x2b0>
    a51e:	lea    rsi,[rip+0xffffffffffffc539]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    a525:	lea    rdx,[rip+0xffffffffffffc2bd]        # 67e9 <decrypt.cb877afcdd0c01fb@@Base-0x40e7>
    a52c:	mov    edi,0x6
    a531:	mov    r8,r14
    a534:	xor    eax,eax
    a536:	call   1c180 <__android_log_print@plt>
    a53b:	jmp    a620 <decrypt.cb877afcdd0c01fb@@Base-0x2b0>
    a540:	cmp    eax,0x6
    a543:	je     a452 <decrypt.cb877afcdd0c01fb@@Base-0x47e>
    a549:	cmp    eax,0x1
    a54c:	je     a452 <decrypt.cb877afcdd0c01fb@@Base-0x47e>
    a552:	jmp    a620 <decrypt.cb877afcdd0c01fb@@Base-0x2b0>
    a557:	cmp    DWORD PTR [rsp+0x1c],0x3
    a55c:	je     a58f <decrypt.cb877afcdd0c01fb@@Base-0x341>
    a55e:	mov    rdi,rbx
    a561:	mov    esi,0x3
    a566:	call   a870 <decrypt.cb877afcdd0c01fb@@Base-0x60>
    a56b:	test   eax,eax
    a56d:	je     a58f <decrypt.cb877afcdd0c01fb@@Base-0x341>
    a56f:	mov    ebp,eax
    a571:	cmp    DWORD PTR [r12],0x6
    a576:	ja     a620 <decrypt.cb877afcdd0c01fb@@Base-0x2b0>
    a57c:	lea    rsi,[rip+0xffffffffffffc4db]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    a583:	lea    rdx,[rip+0xffffffffffffc590]        # 6b1a <decrypt.cb877afcdd0c01fb@@Base-0x3db6>
    a58a:	jmp    a500 <decrypt.cb877afcdd0c01fb@@Base-0x3d0>
    a58f:	mov    rbp,r12
    a592:	mov    r12,QWORD PTR [rbx]
    a595:	mov    rax,QWORD PTR [rsp+0x10]
    a59a:	test   rax,rax
    a59d:	je     a5a2 <decrypt.cb877afcdd0c01fb@@Base-0x32e>
    a59f:	mov    QWORD PTR [rax],r12
    a5a2:	mov    QWORD PTR [rbx],r15
    a5a5:	mov    esi,DWORD PTR [rsp+0x1c]
    a5a9:	cmp    esi,0x3
    a5ac:	je     a5dc <decrypt.cb877afcdd0c01fb@@Base-0x2f4>
    a5ae:	mov    rdi,rbx
    a5b1:	call   a870 <decrypt.cb877afcdd0c01fb@@Base-0x60>
    a5b6:	test   eax,eax
    a5b8:	je     a5dc <decrypt.cb877afcdd0c01fb@@Base-0x2f4>
    a5ba:	cmp    DWORD PTR [rbp+0x0],0x5
    a5be:	ja     a5dc <decrypt.cb877afcdd0c01fb@@Base-0x2f4>
    a5c0:	lea    rsi,[rip+0xffffffffffffc497]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    a5c7:	lea    rdx,[rip+0xffffffffffffc23e]        # 680c <decrypt.cb877afcdd0c01fb@@Base-0x40c4>
    a5ce:	mov    edi,0x5
    a5d3:	mov    ecx,eax
    a5d5:	xor    eax,eax
    a5d7:	call   1c180 <__android_log_print@plt>
    a5dc:	mov    rdi,rbx
    a5df:	call   a8b0 <decrypt.cb877afcdd0c01fb@@Base-0x20>
    a5e4:	cmp    DWORD PTR [rbp+0x0],0x4
    a5e8:	mov    rbp,QWORD PTR [rsp+0x8]
    a5ed:	ja     a61e <decrypt.cb877afcdd0c01fb@@Base-0x2b2>
    a5ef:	lea    rsi,[rip+0xffffffffffffc468]        # 6a5e <decrypt.cb877afcdd0c01fb@@Base-0x3e72>
    a5f6:	lea    rdx,[rip+0xffffffffffffc3a7]        # 69a4 <decrypt.cb877afcdd0c01fb@@Base-0x3f2c>
    a5fd:	mov    edi,0x4
    a602:	mov    rcx,rbx
    a605:	mov    r8,r12
    a608:	mov    r9,r15
    a60b:	mov    eax,0x0
    a610:	push   QWORD PTR [r13+0x0]
    a614:	push   rbp
    a615:	call   1c180 <__android_log_print@plt>
    a61a:	add    rsp,0x10
    a61e:	xor    ebp,ebp
    a620:	mov    rax,QWORD PTR fs:0x28
    a629:	cmp    rax,QWORD PTR [rsp+0x20]
    a62e:	jne    a641 <decrypt.cb877afcdd0c01fb@@Base-0x28f>
    a630:	mov    eax,ebp
    a632:	add    rsp,0x28
    a636:	pop    rbx
    a637:	pop    r12
    a639:	pop    r13
    a63b:	pop    r14
    a63d:	pop    r15
    a63f:	pop    rbp
    a640:	ret
    a641:	call   1c1f0 <__stack_chk_fail@plt>
    a646:	int3
    a647:	int3
    a648:	int3
    a649:	int3
    a64a:	int3
    a64b:	int3
    a64c:	int3
    a64d:	int3
    a64e:	int3
    a64f:	int3
    a650:	push   rbp
    a651:	push   r15
    a653:	push   r14
    a655:	push   r13
    a657:	push   r12
    a659:	push   rbx
    a65a:	sub    rsp,0x248
    a661:	mov    rbp,rcx
    a664:	mov    rbx,rdx
    a667:	mov    r14,rsi
    a66a:	mov    r15,rdi
    a66d:	mov    rax,QWORD PTR fs:0x28
    a676:	mov    QWORD PTR [rsp+0x240],rax
    a67e:	mov    DWORD PTR [rcx],0x0
    a684:	lea    rdi,[rip+0xffffffffffffc35a]        # 69e5 <decrypt.cb877afcdd0c01fb@@Base-0x3eeb>
    a68b:	lea    rsi,[rip+0xffffffffffffc2ee]        # 6980 <decrypt.cb877afcdd0c01fb@@Base-0x3f50>
    a692:	call   1c2a0 <fopen@plt>
    a697:	test   rax,rax
    a69a:	je     a6ef <decrypt.cb877afcdd0c01fb@@Base-0x1e1>
    a69c:	mov    r12,rax
    a69f:	lea    rdi,[rsp+0x40]
    a6a4:	mov    esi,0x200
    a6a9:	mov    rdx,rax
    a6ac:	call   1c2b0 <fgets@plt>
    a6b1:	test   rax,rax
    a6b4:	je     a818 <decrypt.cb877afcdd0c01fb@@Base-0xb8>
    a6ba:	mov    QWORD PTR [rsp+0x10],rbp
    a6bf:	mov    QWORD PTR [rsp+0x18],r15
    a6c4:	add    r14,r15
    a6c7:	mov    QWORD PTR [rsp+0x20],r14
    a6cc:	mov    DWORD PTR [rsp+0xc],0x1
    a6d4:	lea    rbp,[rsp+0x40]
    a6d9:	lea    r15,[rsp+0x30]
    a6de:	lea    r14,[rsp+0x28]
    a6e3:	lea    r13,[rsp+0x3b]
    a6e8:	test   rbx,rbx
    a6eb:	jne    a72e <decrypt.cb877afcdd0c01fb@@Base-0x1a2>
    a6ed:	jmp    a73e <decrypt.cb877afcdd0c01fb@@Base-0x192>
    a6ef:	mov    eax,0x3ee
    a6f4:	jmp    a82c <decrypt.cb877afcdd0c01fb@@Base-0xa4>
    a6f9:	mov    rcx,rax
    a6fc:	mov    QWORD PTR [rsp+0x18],rax
    a701:	cs nop WORD PTR [rax+rax*1+0x0]
    a70b:	nop    DWORD PTR [rax+rax*1+0x0]
    a710:	mov    rdi,rbp
    a713:	mov    esi,0x200
    a718:	mov    rdx,r12
    a71b:	call   1c2b0 <fgets@plt>
    a720:	test   rax,rax
    a723:	je     a818 <decrypt.cb877afcdd0c01fb@@Base-0xb8>
    a729:	test   rbx,rbx
    a72c:	je     a73e <decrypt.cb877afcdd0c01fb@@Base-0x192>
    a72e:	mov    rdi,rbp
    a731:	mov    rsi,rbx
    a734:	call   1c330 <strstr@plt>
    a739:	test   rax,rax
    a73c:	je     a710 <decrypt.cb877afcdd0c01fb@@Base-0x1c0>
    a73e:	mov    rdi,rbp
    a741:	lea    rsi,[rip+0xffffffffffffc213]        # 695b <decrypt.cb877afcdd0c01fb@@Base-0x3f75>
    a748:	mov    rdx,r15
    a74b:	mov    rcx,r14
    a74e:	mov    r8,r13
    a751:	xor    eax,eax
    a753:	call   1c2c0 <sscanf@plt>
    a758:	cmp    eax,0x3
    a75b:	jne    a710 <decrypt.cb877afcdd0c01fb@@Base-0x1c0>
    a75d:	cmp    BYTE PTR [rsp+0x3e],0x70
    a762:	jne    a710 <decrypt.cb877afcdd0c01fb@@Base-0x1c0>
    a764:	mov    rax,QWORD PTR [rsp+0x18]
    a769:	cmp    rax,QWORD PTR [rsp+0x30]
    a76e:	jb     a6f9 <decrypt.cb877afcdd0c01fb@@Base-0x1d7>
    a770:	mov    rcx,QWORD PTR [rsp+0x28]
    a775:	cmp    rax,rcx
    a778:	jae    a6f9 <decrypt.cb877afcdd0c01fb@@Base-0x1d7>
    a77e:	mov    al,BYTE PTR [rsp+0x3b]
    a782:	cmp    DWORD PTR [rsp+0xc],0x0
    a787:	je     a7c5 <decrypt.cb877afcdd0c01fb@@Base-0x10b>
    a789:	cmp    al,0x72
    a78b:	jne    a7a5 <decrypt.cb877afcdd0c01fb@@Base-0x12b>
    a78d:	mov    rax,QWORD PTR [rsp+0x10]
    a792:	or     BYTE PTR [rax],0x1
    a795:	cmp    BYTE PTR [rsp+0x3c],0x77
    a79a:	je     a7ac <decrypt.cb877afcdd0c01fb@@Base-0x124>
    a79c:	cmp    BYTE PTR [rsp+0x3d],0x78
    a7a1:	je     a7bb <decrypt.cb877afcdd0c01fb@@Base-0x115>
    a7a3:	jmp    a7df <decrypt.cb877afcdd0c01fb@@Base-0xf1>
    a7a5:	cmp    BYTE PTR [rsp+0x3c],0x77
    a7aa:	jne    a79c <decrypt.cb877afcdd0c01fb@@Base-0x134>
    a7ac:	mov    rax,QWORD PTR [rsp+0x10]
    a7b1:	or     BYTE PTR [rax],0x2
    a7b4:	cmp    BYTE PTR [rsp+0x3d],0x78
    a7b9:	jne    a7df <decrypt.cb877afcdd0c01fb@@Base-0xf1>
    a7bb:	mov    rax,QWORD PTR [rsp+0x10]
    a7c0:	or     BYTE PTR [rax],0x4
    a7c3:	jmp    a7df <decrypt.cb877afcdd0c01fb@@Base-0xf1>
    a7c5:	cmp    al,0x72
    a7c7:	jne    a7f8 <decrypt.cb877afcdd0c01fb@@Base-0xd8>
    a7c9:	cmp    BYTE PTR [rsp+0x3c],0x77
    a7ce:	jne    a807 <decrypt.cb877afcdd0c01fb@@Base-0xc9>
    a7d0:	cmp    BYTE PTR [rsp+0x3d],0x78
    a7d5:	je     a7df <decrypt.cb877afcdd0c01fb@@Base-0xf1>
    a7d7:	mov    rax,QWORD PTR [rsp+0x10]
    a7dc:	and    BYTE PTR [rax],0xfb
    a7df:	mov    DWORD PTR [rsp+0xc],0x0
    a7e7:	cmp    QWORD PTR [rsp+0x20],rcx
    a7ec:	jbe    a820 <decrypt.cb877afcdd0c01fb@@Base-0xb0>
    a7ee:	mov    QWORD PTR [rsp+0x18],rcx
    a7f3:	jmp    a710 <decrypt.cb877afcdd0c01fb@@Base-0x1c0>
    a7f8:	mov    rax,QWORD PTR [rsp+0x10]
    a7fd:	and    BYTE PTR [rax],0xfe
    a800:	cmp    BYTE PTR [rsp+0x3c],0x77
    a805:	je     a7d0 <decrypt.cb877afcdd0c01fb@@Base-0x100>
    a807:	mov    rax,QWORD PTR [rsp+0x10]
    a80c:	and    BYTE PTR [rax],0xfd
    a80f:	cmp    BYTE PTR [rsp+0x3d],0x78
    a814:	je     a7df <decrypt.cb877afcdd0c01fb@@Base-0xf1>
    a816:	jmp    a7d7 <decrypt.cb877afcdd0c01fb@@Base-0xf9>
    a818:	mov    DWORD PTR [rsp+0xc],0x3f1
    a820:	mov    rdi,r12
    a823:	call   1c310 <fclose@plt>
    a828:	mov    eax,DWORD PTR [rsp+0xc]
    a82c:	mov    rcx,QWORD PTR fs:0x28
    a835:	cmp    rcx,QWORD PTR [rsp+0x240]
    a83d:	jne    a851 <decrypt.cb877afcdd0c01fb@@Base-0x7f>
    a83f:	add    rsp,0x248
    a846:	pop    rbx
    a847:	pop    r12
    a849:	pop    r13
    a84b:	pop    r14
    a84d:	pop    r15
    a84f:	pop    rbp
    a850:	ret
    a851:	call   1c1f0 <__stack_chk_fail@plt>
    a856:	int3
    a857:	int3
    a858:	int3
    a859:	int3
    a85a:	int3
    a85b:	int3
    a85c:	int3
    a85d:	int3
    a85e:	int3
    a85f:	int3
    a860:	mov    rcx,rdx
    a863:	mov    rdx,rsi
    a866:	mov    esi,0x8
    a86b:	jmp    a650 <decrypt.cb877afcdd0c01fb@@Base-0x280>
    a870:	push   rax
    a871:	mov    edx,esi
    a873:	lea    rsi,[rdi+0x1007]
    a87a:	and    rdi,0xfffffffffffff000
    a881:	and    rsi,0xfffffffffffff000
    a888:	sub    rsi,rdi
    a88b:	call   1c340 <mprotect@plt>
    a890:	test   eax,eax
    a892:	je     a8a7 <decrypt.cb877afcdd0c01fb@@Base-0x29>
    a894:	call   1c350 <__errno@plt>
    a899:	mov    ecx,DWORD PTR [rax]
    a89b:	test   ecx,ecx
    a89d:	mov    eax,0x3e9
    a8a2:	cmovne eax,ecx
    a8a5:	pop    rcx
    a8a6:	ret
    a8a7:	xor    eax,eax
    a8a9:	pop    rcx
    a8aa:	ret
    a8ab:	int3
    a8ac:	int3
    a8ad:	int3
    a8ae:	int3
    a8af:	int3
    a8b0:	ret
    a8b1:	int3
    a8b2:	int3
    a8b3:	int3
    a8b4:	int3
    a8b5:	int3
    a8b6:	int3
    a8b7:	int3
    a8b8:	int3
    a8b9:	int3
    a8ba:	int3
    a8bb:	int3
    a8bc:	int3
    a8bd:	int3
    a8be:	int3
    a8bf:	int3
    a8c0:	lea    rax,[rip+0xffffffffffffc0a1]        # 6968 <decrypt.cb877afcdd0c01fb@@Base-0x3f68>
    a8c7:	ret
    a8c8:	int3
    a8c9:	int3
    a8ca:	int3
    a8cb:	int3
    a8cc:	int3
    a8cd:	int3
    a8ce:	int3
    a8cf:	int3

000000000000a8d0 <decrypt.cb877afcdd0c01fb@@Base>:
    a8d0:	xor    BYTE PTR [rip+0x14a0c],0x2e        # 1f2e3 <dlopen@plt+0x2cd3>
    a8d7:	xor    BYTE PTR [rip+0x14a06],0x2e        # 1f2e4 <dlopen@plt+0x2cd4>
    a8de:	xor    BYTE PTR [rip+0x14a00],0x2e        # 1f2e5 <dlopen@plt+0x2cd5>
    a8e5:	ret
    a8e6:	int3
    a8e7:	int3
    a8e8:	int3
    a8e9:	int3
    a8ea:	int3
    a8eb:	int3
    a8ec:	int3
    a8ed:	int3
    a8ee:	int3
    a8ef:	int3

000000000000a8f0 <decrypt.8dcbbc32b5f21c50@@Base>:
    a8f0:	movaps xmm0,XMMWORD PTR [rip+0x149d9]        # 1f2d0 <dlopen@plt+0x2cc0>
    a8f7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc9a2]        # 72a0 <decrypt.cb877afcdd0c01fb@@Base-0x3630>
    a8fe:	movaps XMMWORD PTR [rip+0x149cb],xmm0        # 1f2d0 <dlopen@plt+0x2cc0>
    a905:	xor    BYTE PTR [rip+0x149d4],0xd        # 1f2e0 <dlopen@plt+0x2cd0>
    a90c:	xor    BYTE PTR [rip+0x149ce],0xd        # 1f2e1 <dlopen@plt+0x2cd1>
    a913:	xor    BYTE PTR [rip+0x149c8],0xd        # 1f2e2 <dlopen@plt+0x2cd2>
    a91a:	ret
    a91b:	int3
    a91c:	int3
    a91d:	int3
    a91e:	int3
    a91f:	int3

000000000000a920 <decrypt.23cf0d3c86bf84f2@@Base>:
    a920:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffffc569]        # 6e90 <decrypt.cb877afcdd0c01fb@@Base-0x3a40>
    a927:	movaps xmm1,XMMWORD PTR [rip+0x14982]        # 1f2b0 <dlopen@plt+0x2ca0>
    a92e:	xorps  xmm1,xmm0
    a931:	movaps XMMWORD PTR [rip+0x14978],xmm1        # 1f2b0 <dlopen@plt+0x2ca0>
    a938:	xorps  xmm0,XMMWORD PTR [rip+0x14981]        # 1f2c0 <dlopen@plt+0x2cb0>
    a93f:	movaps XMMWORD PTR [rip+0x1497a],xmm0        # 1f2c0 <dlopen@plt+0x2cb0>
    a946:	ret
    a947:	int3
    a948:	int3
    a949:	int3
    a94a:	int3
    a94b:	int3
    a94c:	int3
    a94d:	int3
    a94e:	int3
    a94f:	int3

000000000000a950 <decrypt.5369d06d5aa1b817@@Base>:
    a950:	movaps xmm0,XMMWORD PTR [rip+0x14949]        # 1f2a0 <dlopen@plt+0x2c90>
    a957:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc642]        # 6fa0 <decrypt.cb877afcdd0c01fb@@Base-0x3930>
    a95e:	movaps XMMWORD PTR [rip+0x1493b],xmm0        # 1f2a0 <dlopen@plt+0x2c90>
    a965:	ret
    a966:	int3
    a967:	int3
    a968:	int3
    a969:	int3
    a96a:	int3
    a96b:	int3
    a96c:	int3
    a96d:	int3
    a96e:	int3
    a96f:	int3

000000000000a970 <decrypt.76c94f814292e85a@@Base>:
    a970:	movaps xmm0,XMMWORD PTR [rip+0x14909]        # 1f280 <dlopen@plt+0x2c70>
    a977:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc882]        # 7200 <decrypt.cb877afcdd0c01fb@@Base-0x36d0>
    a97e:	movaps XMMWORD PTR [rip+0x148fb],xmm0        # 1f280 <dlopen@plt+0x2c70>
    a985:	xor    BYTE PTR [rip+0x14904],0x15        # 1f290 <dlopen@plt+0x2c80>
    a98c:	xor    BYTE PTR [rip+0x148fe],0x15        # 1f291 <dlopen@plt+0x2c81>
    a993:	xor    BYTE PTR [rip+0x148f8],0x15        # 1f292 <dlopen@plt+0x2c82>
    a99a:	xor    BYTE PTR [rip+0x148f2],0x15        # 1f293 <dlopen@plt+0x2c83>
    a9a1:	xor    BYTE PTR [rip+0x148ec],0x15        # 1f294 <dlopen@plt+0x2c84>
    a9a8:	xor    BYTE PTR [rip+0x148e6],0x15        # 1f295 <dlopen@plt+0x2c85>
    a9af:	ret

000000000000a9b0 <decrypt.d03f2e1a444df0c4@@Base>:
    a9b0:	movaps xmm0,XMMWORD PTR [rip+0x148a9]        # 1f260 <dlopen@plt+0x2c50>
    a9b7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc762]        # 7120 <decrypt.cb877afcdd0c01fb@@Base-0x37b0>
    a9be:	movaps XMMWORD PTR [rip+0x1489b],xmm0        # 1f260 <dlopen@plt+0x2c50>
    a9c5:	xor    BYTE PTR [rip+0x148a4],0x70        # 1f270 <dlopen@plt+0x2c60>
    a9cc:	xor    BYTE PTR [rip+0x1489e],0x70        # 1f271 <dlopen@plt+0x2c61>
    a9d3:	xor    BYTE PTR [rip+0x14898],0x70        # 1f272 <dlopen@plt+0x2c62>
    a9da:	xor    BYTE PTR [rip+0x14892],0x70        # 1f273 <dlopen@plt+0x2c63>
    a9e1:	ret
    a9e2:	int3
    a9e3:	int3
    a9e4:	int3
    a9e5:	int3
    a9e6:	int3
    a9e7:	int3
    a9e8:	int3
    a9e9:	int3
    a9ea:	int3
    a9eb:	int3
    a9ec:	int3
    a9ed:	int3
    a9ee:	int3
    a9ef:	int3

000000000000a9f0 <decrypt.c93bffcddba0f5fc@@Base>:
    a9f0:	movaps xmm0,XMMWORD PTR [rip+0x14849]        # 1f240 <dlopen@plt+0x2c30>
    a9f7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc322]        # 6d20 <decrypt.cb877afcdd0c01fb@@Base-0x3bb0>
    a9fe:	movaps XMMWORD PTR [rip+0x1483b],xmm0        # 1f240 <dlopen@plt+0x2c30>
    aa05:	xor    BYTE PTR [rip+0x14844],0xba        # 1f250 <dlopen@plt+0x2c40>
    aa0c:	xor    BYTE PTR [rip+0x1483e],0xba        # 1f251 <dlopen@plt+0x2c41>
    aa13:	xor    BYTE PTR [rip+0x14838],0xba        # 1f252 <dlopen@plt+0x2c42>
    aa1a:	xor    BYTE PTR [rip+0x14832],0xba        # 1f253 <dlopen@plt+0x2c43>
    aa21:	xor    BYTE PTR [rip+0x1482c],0xba        # 1f254 <dlopen@plt+0x2c44>
    aa28:	xor    BYTE PTR [rip+0x14826],0xba        # 1f255 <dlopen@plt+0x2c45>
    aa2f:	xor    BYTE PTR [rip+0x14820],0xba        # 1f256 <dlopen@plt+0x2c46>
    aa36:	xor    BYTE PTR [rip+0x1481a],0xba        # 1f257 <dlopen@plt+0x2c47>
    aa3d:	xor    BYTE PTR [rip+0x14814],0xba        # 1f258 <dlopen@plt+0x2c48>
    aa44:	xor    BYTE PTR [rip+0x1480e],0xba        # 1f259 <dlopen@plt+0x2c49>
    aa4b:	xor    BYTE PTR [rip+0x14808],0xba        # 1f25a <dlopen@plt+0x2c4a>
    aa52:	xor    BYTE PTR [rip+0x14802],0xba        # 1f25b <dlopen@plt+0x2c4b>
    aa59:	xor    BYTE PTR [rip+0x147fc],0xba        # 1f25c <dlopen@plt+0x2c4c>
    aa60:	ret
    aa61:	int3
    aa62:	int3
    aa63:	int3
    aa64:	int3
    aa65:	int3
    aa66:	int3
    aa67:	int3
    aa68:	int3
    aa69:	int3
    aa6a:	int3
    aa6b:	int3
    aa6c:	int3
    aa6d:	int3
    aa6e:	int3
    aa6f:	int3

000000000000aa70 <decrypt.7656a13ceb85ae4b@@Base>:
    aa70:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffffc799]        # 7210 <decrypt.cb877afcdd0c01fb@@Base-0x36c0>
    aa77:	movaps xmm1,XMMWORD PTR [rip+0x147a2]        # 1f220 <dlopen@plt+0x2c10>
    aa7e:	xorps  xmm1,xmm0
    aa81:	movaps XMMWORD PTR [rip+0x14798],xmm1        # 1f220 <dlopen@plt+0x2c10>
    aa88:	xorps  xmm0,XMMWORD PTR [rip+0x147a1]        # 1f230 <dlopen@plt+0x2c20>
    aa8f:	movaps XMMWORD PTR [rip+0x1479a],xmm0        # 1f230 <dlopen@plt+0x2c20>
    aa96:	ret
    aa97:	int3
    aa98:	int3
    aa99:	int3
    aa9a:	int3
    aa9b:	int3
    aa9c:	int3
    aa9d:	int3
    aa9e:	int3
    aa9f:	int3

000000000000aaa0 <decrypt.4b6c079ff54d2ff2@@Base>:
    aaa0:	movaps xmm0,XMMWORD PTR [rip+0x14759]        # 1f200 <dlopen@plt+0x2bf0>
    aaa7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc5d2]        # 7080 <decrypt.cb877afcdd0c01fb@@Base-0x3850>
    aaae:	movaps XMMWORD PTR [rip+0x1474b],xmm0        # 1f200 <dlopen@plt+0x2bf0>
    aab5:	xor    BYTE PTR [rip+0x14754],0x4c        # 1f210 <dlopen@plt+0x2c00>
    aabc:	xor    BYTE PTR [rip+0x1474e],0x4c        # 1f211 <dlopen@plt+0x2c01>
    aac3:	xor    BYTE PTR [rip+0x14748],0x4c        # 1f212 <dlopen@plt+0x2c02>
    aaca:	ret
    aacb:	int3
    aacc:	int3
    aacd:	int3
    aace:	int3
    aacf:	int3

000000000000aad0 <decrypt.ca3dea4ffb49d400@@Base>:
    aad0:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffffc8e9]        # 73c0 <decrypt.cb877afcdd0c01fb@@Base-0x3510>
    aad7:	movaps xmm1,XMMWORD PTR [rip+0x146f2]        # 1f1d0 <dlopen@plt+0x2bc0>
    aade:	xorps  xmm1,xmm0
    aae1:	movaps XMMWORD PTR [rip+0x146e8],xmm1        # 1f1d0 <dlopen@plt+0x2bc0>
    aae8:	xorps  xmm0,XMMWORD PTR [rip+0x146f1]        # 1f1e0 <dlopen@plt+0x2bd0>
    aaef:	movaps XMMWORD PTR [rip+0x146ea],xmm0        # 1f1e0 <dlopen@plt+0x2bd0>
    aaf6:	xor    BYTE PTR [rip+0x146f3],0x78        # 1f1f0 <dlopen@plt+0x2be0>
    aafd:	xor    BYTE PTR [rip+0x146ed],0x78        # 1f1f1 <dlopen@plt+0x2be1>
    ab04:	xor    BYTE PTR [rip+0x146e7],0x78        # 1f1f2 <dlopen@plt+0x2be2>
    ab0b:	xor    BYTE PTR [rip+0x146e1],0x78        # 1f1f3 <dlopen@plt+0x2be3>
    ab12:	xor    BYTE PTR [rip+0x146db],0x78        # 1f1f4 <dlopen@plt+0x2be4>
    ab19:	ret
    ab1a:	int3
    ab1b:	int3
    ab1c:	int3
    ab1d:	int3
    ab1e:	int3
    ab1f:	int3

000000000000ab20 <decrypt.ede4d84b1e2999a4@@Base>:
    ab20:	movaps xmm0,XMMWORD PTR [rip+0x14689]        # 1f1b0 <dlopen@plt+0x2ba0>
    ab27:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc562]        # 7090 <decrypt.cb877afcdd0c01fb@@Base-0x3840>
    ab2e:	movaps XMMWORD PTR [rip+0x1467b],xmm0        # 1f1b0 <dlopen@plt+0x2ba0>
    ab35:	movsd  xmm0,QWORD PTR [rip+0x14683]        # 1f1c0 <dlopen@plt+0x2bb0>
    ab3d:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc07c]        # 6bc0 <decrypt.cb877afcdd0c01fb@@Base-0x3d10>
    ab44:	movlps QWORD PTR [rip+0x14675],xmm0        # 1f1c0 <dlopen@plt+0x2bb0>
    ab4b:	xor    BYTE PTR [rip+0x14676],0x9        # 1f1c8 <dlopen@plt+0x2bb8>
    ab52:	xor    BYTE PTR [rip+0x14670],0x9        # 1f1c9 <dlopen@plt+0x2bb9>
    ab59:	xor    BYTE PTR [rip+0x1466a],0x9        # 1f1ca <dlopen@plt+0x2bba>
    ab60:	xor    BYTE PTR [rip+0x14664],0x9        # 1f1cb <dlopen@plt+0x2bbb>
    ab67:	xor    BYTE PTR [rip+0x1465e],0x9        # 1f1cc <dlopen@plt+0x2bbc>
    ab6e:	xor    BYTE PTR [rip+0x14658],0x9        # 1f1cd <dlopen@plt+0x2bbd>
    ab75:	xor    BYTE PTR [rip+0x14652],0x9        # 1f1ce <dlopen@plt+0x2bbe>
    ab7c:	ret
    ab7d:	int3
    ab7e:	int3
    ab7f:	int3
    ab80:	push   rbp
    ab81:	push   r15
    ab83:	push   r14
    ab85:	push   r12
    ab87:	push   rbx
    ab88:	sub    rsp,0x10
    ab8c:	mov    r14,rdx
    ab8f:	mov    rbx,rsi
    ab92:	mov    r15,rdi
    ab95:	mov    QWORD PTR [rdi],rsi
    ab98:	mov    QWORD PTR [rdi+0x8],rdx
    ab9c:	test   rdx,rdx
    ab9f:	sete   BYTE PTR [rsp+0x6]
    aba4:	mov    eax,0x2c01d8bb
    aba9:	lea    r12,[rip+0x14600]        # 1f1b0 <dlopen@plt+0x2ba0>
    abb0:	mov    ebp,0x613b638b
    abb5:	cs nop WORD PTR [rax+rax*1+0x0]
    abbf:	nop
    abc0:	cmp    eax,0x2c01d8ba
    abc5:	jg     abe0 <decrypt.ede4d84b1e2999a4@@Base+0xc0>
    abc7:	cmp    eax,0x19f0805
    abcc:	je     abfd <decrypt.ede4d84b1e2999a4@@Base+0xdd>
    abce:	cmp    eax,0x13450b25
    abd3:	jne    abc0 <decrypt.ede4d84b1e2999a4@@Base+0xa0>
    abd5:	jmp    ad57 <decrypt.ede4d84b1e2999a4@@Base+0x237>
    abda:	nop    WORD PTR [rax+rax*1+0x0]
    abe0:	cmp    eax,0x613b638b
    abe5:	je     ac19 <decrypt.ede4d84b1e2999a4@@Base+0xf9>
    abe7:	cmp    eax,0x2c01d8bb
    abec:	jne    abc0 <decrypt.ede4d84b1e2999a4@@Base+0xa0>
    abee:	cmp    BYTE PTR [rsp+0x6],0x0
    abf3:	mov    eax,0x19f0805
    abf8:	cmovne eax,ebp
    abfb:	jmp    abc0 <decrypt.ede4d84b1e2999a4@@Base+0xa0>
    abfd:	mov    rax,QWORD PTR [rbx]
    ac00:	mov    rdi,rbx
    ac03:	mov    rsi,r14
    ac06:	xor    edx,edx
    ac08:	call   QWORD PTR [rax+0x548]
    ac0e:	mov    QWORD PTR [r15+0x10],rax
    ac12:	mov    eax,0x13450b25
    ac17:	jmp    abc0 <decrypt.ede4d84b1e2999a4@@Base+0xa0>
    ac19:	mov    QWORD PTR [r15+0x10],0x0
    ac21:	mov    rax,QWORD PTR [rbx]
    ac24:	mov    rdi,rbx
    ac27:	call   QWORD PTR [rax+0x720]
    ac2d:	test   al,al
    ac2f:	setne  BYTE PTR [rsp+0x7]
    ac34:	mov    ecx,0xe7a021f
    ac39:	jmp    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ac3b:	cmp    ecx,0x8b019943
    ac41:	jne    ad41 <decrypt.ede4d84b1e2999a4@@Base+0x221>
    ac47:	mov    rsi,QWORD PTR [rsp+0x8]
    ac4c:	mov    rax,QWORD PTR [rbx]
    ac4f:	mov    rdi,rbx
    ac52:	call   QWORD PTR [rax+0xb8]
    ac58:	mov    ecx,0x8e708d31
    ac5d:	cmp    ecx,0xe7a021e
    ac63:	jle    ac90 <decrypt.ede4d84b1e2999a4@@Base+0x170>
    ac65:	cmp    ecx,0x40a6a899
    ac6b:	jg     acc0 <decrypt.ede4d84b1e2999a4@@Base+0x1a0>
    ac6d:	cmp    ecx,0xe7a021f
    ac73:	je     ad00 <decrypt.ede4d84b1e2999a4@@Base+0x1e0>
    ac79:	cmp    ecx,0x2787f64c
    ac7f:	jne    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ac81:	mov    ecx,0x8e708d31
    ac86:	jmp    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ac88:	nop    DWORD PTR [rax+rax*1+0x0]
    ac90:	cmp    ecx,0xeeda1089
    ac96:	jle    ac3b <decrypt.ede4d84b1e2999a4@@Base+0x11b>
    ac98:	cmp    ecx,0xeeda108a
    ac9e:	je     ad1a <decrypt.ede4d84b1e2999a4@@Base+0x1fa>
    aca0:	cmp    ecx,0xf50de676
    aca6:	jne    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    aca8:	mov    rax,QWORD PTR [rbx]
    acab:	mov    rdi,rbx
    acae:	call   QWORD PTR [rax+0x88]
    acb4:	mov    ecx,0x450c092a
    acb9:	jmp    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    acbb:	nop    DWORD PTR [rax+rax*1+0x0]
    acc0:	cmp    ecx,0x40a6a89a
    acc6:	je     ac47 <decrypt.ede4d84b1e2999a4@@Base+0x127>
    accc:	cmp    ecx,0x450c092a
    acd2:	jne    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    acd4:	mov    rax,QWORD PTR [rbx]
    acd7:	mov    rdi,rbx
    acda:	mov    rsi,r12
    acdd:	call   QWORD PTR [rax+0x30]
    ace0:	mov    QWORD PTR [rsp+0x8],rax
    ace5:	cmp    QWORD PTR [rsp+0x8],0x0
    aceb:	mov    ecx,0x2787f64c
    acf0:	je     ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    acf6:	mov    ecx,0xeeda108a
    acfb:	jmp    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ad00:	cmp    BYTE PTR [rsp+0x7],0x0
    ad05:	mov    ecx,0xf50de676
    ad0a:	jne    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ad10:	mov    ecx,0x450c092a
    ad15:	jmp    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ad1a:	mov    rsi,QWORD PTR [rsp+0x8]
    ad1f:	mov    rax,QWORD PTR [rbx]
    ad22:	mov    rdi,rbx
    ad25:	xor    edx,edx
    ad27:	call   QWORD PTR [rax+0x70]
    ad2a:	mov    ecx,0x8b019943
    ad2f:	test   eax,eax
    ad31:	je     ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ad37:	mov    ecx,0x40a6a89a
    ad3c:	jmp    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ad41:	cmp    ecx,0x8e708d31
    ad47:	jne    ac5d <decrypt.ede4d84b1e2999a4@@Base+0x13d>
    ad4d:	mov    eax,0x13450b25
    ad52:	jmp    abc0 <decrypt.ede4d84b1e2999a4@@Base+0xa0>
    ad57:	add    rsp,0x10
    ad5b:	pop    rbx
    ad5c:	pop    r12
    ad5e:	pop    r14
    ad60:	pop    r15
    ad62:	pop    rbp
    ad63:	ret
    ad64:	int3
    ad65:	int3
    ad66:	int3
    ad67:	int3
    ad68:	int3
    ad69:	int3
    ad6a:	int3
    ad6b:	int3
    ad6c:	int3
    ad6d:	int3
    ad6e:	int3
    ad6f:	int3
    ad70:	sub    rsp,0xd8
    ad77:	mov    rdx,rsi
    ad7a:	test   al,al
    ad7c:	je     adb5 <decrypt.ede4d84b1e2999a4@@Base+0x295>
    ad7e:	movaps XMMWORD PTR [rsp+0x50],xmm0
    ad83:	movaps XMMWORD PTR [rsp+0x60],xmm1
    ad88:	movaps XMMWORD PTR [rsp+0x70],xmm2
    ad8d:	movaps XMMWORD PTR [rsp+0x80],xmm3
    ad95:	movaps XMMWORD PTR [rsp+0x90],xmm4
    ad9d:	movaps XMMWORD PTR [rsp+0xa0],xmm5
    ada5:	movaps XMMWORD PTR [rsp+0xb0],xmm6
    adad:	movaps XMMWORD PTR [rsp+0xc0],xmm7
    adb5:	mov    QWORD PTR [rsp+0x38],rcx
    adba:	mov    QWORD PTR [rsp+0x40],r8
    adbf:	mov    QWORD PTR [rsp+0x48],r9
    adc4:	lea    rax,[rsp+0x20]
    adc9:	mov    QWORD PTR [rsp+0x10],rax
    adce:	lea    rax,[rsp+0xe0]
    add6:	mov    QWORD PTR [rsp+0x8],rax
    addb:	movabs rax,0x3000000018
    ade5:	mov    QWORD PTR [rsp],rax
    ade9:	lea    rcx,[rip+0x144f3]        # 1f2e3 <dlopen@plt+0x2cd3>
    adf0:	mov    r8,rsp
    adf3:	xor    esi,esi
    adf5:	call   1c360 <__vsprintf_chk@plt>
    adfa:	add    rsp,0xd8
    ae01:	ret
    ae02:	int3
    ae03:	int3
    ae04:	int3
    ae05:	int3
    ae06:	int3
    ae07:	int3
    ae08:	int3
    ae09:	int3
    ae0a:	int3
    ae0b:	int3
    ae0c:	int3
    ae0d:	int3
    ae0e:	int3
    ae0f:	int3

000000000000ae10 <decrypt.aa95507eca28f8f4@@Base>:
    ae10:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffffc189]        # 6fa0 <decrypt.cb877afcdd0c01fb@@Base-0x3930>
    ae17:	movaps xmm1,XMMWORD PTR [rip+0x14632]        # 1f450 <dlopen@plt+0x2e40>
    ae1e:	xorps  xmm1,xmm0
    ae21:	movaps XMMWORD PTR [rip+0x14628],xmm1        # 1f450 <dlopen@plt+0x2e40>
    ae28:	xorps  xmm0,XMMWORD PTR [rip+0x14631]        # 1f460 <dlopen@plt+0x2e50>
    ae2f:	movaps XMMWORD PTR [rip+0x1462a],xmm0        # 1f460 <dlopen@plt+0x2e50>
    ae36:	xor    BYTE PTR [rip+0x14633],0x79        # 1f470 <dlopen@plt+0x2e60>
    ae3d:	xor    BYTE PTR [rip+0x1462d],0x79        # 1f471 <dlopen@plt+0x2e61>
    ae44:	xor    BYTE PTR [rip+0x14627],0x79        # 1f472 <dlopen@plt+0x2e62>
    ae4b:	xor    BYTE PTR [rip+0x14621],0x79        # 1f473 <dlopen@plt+0x2e63>
    ae52:	ret
    ae53:	int3
    ae54:	int3
    ae55:	int3
    ae56:	int3
    ae57:	int3
    ae58:	int3
    ae59:	int3
    ae5a:	int3
    ae5b:	int3
    ae5c:	int3
    ae5d:	int3
    ae5e:	int3
    ae5f:	int3

000000000000ae60 <decrypt.e90399c5743972d5@@Base>:
    ae60:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffffc3b9]        # 7220 <decrypt.cb877afcdd0c01fb@@Base-0x36b0>
    ae67:	movaps xmm1,XMMWORD PTR [rip+0x145a2]        # 1f410 <dlopen@plt+0x2e00>
    ae6e:	xorps  xmm1,xmm0
    ae71:	movaps XMMWORD PTR [rip+0x14598],xmm1        # 1f410 <dlopen@plt+0x2e00>
    ae78:	movaps xmm1,XMMWORD PTR [rip+0x145a1]        # 1f420 <dlopen@plt+0x2e10>
    ae7f:	xorps  xmm1,xmm0
    ae82:	movaps XMMWORD PTR [rip+0x14597],xmm1        # 1f420 <dlopen@plt+0x2e10>
    ae89:	xorps  xmm0,XMMWORD PTR [rip+0x145a0]        # 1f430 <dlopen@plt+0x2e20>
    ae90:	movaps XMMWORD PTR [rip+0x14599],xmm0        # 1f430 <dlopen@plt+0x2e20>
    ae97:	xor    BYTE PTR [rip+0x145a2],0x10        # 1f440 <dlopen@plt+0x2e30>
    ae9e:	xor    BYTE PTR [rip+0x1459c],0x10        # 1f441 <dlopen@plt+0x2e31>
    aea5:	xor    BYTE PTR [rip+0x14596],0x10        # 1f442 <dlopen@plt+0x2e32>
    aeac:	xor    BYTE PTR [rip+0x14590],0x10        # 1f443 <dlopen@plt+0x2e33>
    aeb3:	ret
    aeb4:	int3
    aeb5:	int3
    aeb6:	int3
    aeb7:	int3
    aeb8:	int3
    aeb9:	int3
    aeba:	int3
    aebb:	int3
    aebc:	int3
    aebd:	int3
    aebe:	int3
    aebf:	int3

000000000000aec0 <decrypt.7a89f48c425c3f17@@Base>:
    aec0:	movaps xmm0,XMMWORD PTR [rip+0x14529]        # 1f3f0 <dlopen@plt+0x2de0>
    aec7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc152]        # 7020 <decrypt.cb877afcdd0c01fb@@Base-0x38b0>
    aece:	movaps XMMWORD PTR [rip+0x1451b],xmm0        # 1f3f0 <dlopen@plt+0x2de0>
    aed5:	xor    BYTE PTR [rip+0x14524],0x7a        # 1f400 <dlopen@plt+0x2df0>
    aedc:	xor    BYTE PTR [rip+0x1451e],0x7a        # 1f401 <dlopen@plt+0x2df1>
    aee3:	xor    BYTE PTR [rip+0x14518],0x7a        # 1f402 <dlopen@plt+0x2df2>
    aeea:	xor    BYTE PTR [rip+0x14512],0x7a        # 1f403 <dlopen@plt+0x2df3>
    aef1:	xor    BYTE PTR [rip+0x1450c],0x7a        # 1f404 <dlopen@plt+0x2df4>
    aef8:	xor    BYTE PTR [rip+0x14506],0x7a        # 1f405 <dlopen@plt+0x2df5>
    aeff:	ret

000000000000af00 <decrypt.58186795dd43dc9f@@Base>:
    af00:	movaps xmm0,XMMWORD PTR [rip+0x144c9]        # 1f3d0 <dlopen@plt+0x2dc0>
    af07:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffbd92]        # 6ca0 <decrypt.cb877afcdd0c01fb@@Base-0x3c30>
    af0e:	movaps XMMWORD PTR [rip+0x144bb],xmm0        # 1f3d0 <dlopen@plt+0x2dc0>
    af15:	xor    BYTE PTR [rip+0x144c4],0xc4        # 1f3e0 <dlopen@plt+0x2dd0>
    af1c:	xor    BYTE PTR [rip+0x144be],0xc4        # 1f3e1 <dlopen@plt+0x2dd1>
    af23:	xor    BYTE PTR [rip+0x144b8],0xc4        # 1f3e2 <dlopen@plt+0x2dd2>
    af2a:	xor    BYTE PTR [rip+0x144b2],0xc4        # 1f3e3 <dlopen@plt+0x2dd3>
    af31:	xor    BYTE PTR [rip+0x144ac],0xc4        # 1f3e4 <dlopen@plt+0x2dd4>
    af38:	xor    BYTE PTR [rip+0x144a6],0xc4        # 1f3e5 <dlopen@plt+0x2dd5>
    af3f:	xor    BYTE PTR [rip+0x144a0],0xc4        # 1f3e6 <dlopen@plt+0x2dd6>
    af46:	xor    BYTE PTR [rip+0x1449a],0xc4        # 1f3e7 <dlopen@plt+0x2dd7>
    af4d:	xor    BYTE PTR [rip+0x14494],0xc4        # 1f3e8 <dlopen@plt+0x2dd8>
    af54:	xor    BYTE PTR [rip+0x1448e],0xc4        # 1f3e9 <dlopen@plt+0x2dd9>
    af5b:	xor    BYTE PTR [rip+0x14488],0xc4        # 1f3ea <dlopen@plt+0x2dda>
    af62:	ret
    af63:	int3
    af64:	int3
    af65:	int3
    af66:	int3
    af67:	int3
    af68:	int3
    af69:	int3
    af6a:	int3
    af6b:	int3
    af6c:	int3
    af6d:	int3
    af6e:	int3
    af6f:	int3

000000000000af70 <decrypt.6ef9d234af92d95d@@Base>:
    af70:	movaps xmm0,XMMWORD PTR [rip+0x14439]        # 1f3b0 <dlopen@plt+0x2da0>
    af77:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc1b2]        # 7130 <decrypt.cb877afcdd0c01fb@@Base-0x37a0>
    af7e:	movaps XMMWORD PTR [rip+0x1442b],xmm0        # 1f3b0 <dlopen@plt+0x2da0>
    af85:	xor    BYTE PTR [rip+0x14434],0x1e        # 1f3c0 <dlopen@plt+0x2db0>
    af8c:	xor    BYTE PTR [rip+0x1442e],0x1e        # 1f3c1 <dlopen@plt+0x2db1>
    af93:	xor    BYTE PTR [rip+0x14428],0x1e        # 1f3c2 <dlopen@plt+0x2db2>
    af9a:	xor    BYTE PTR [rip+0x14422],0x1e        # 1f3c3 <dlopen@plt+0x2db3>
    afa1:	xor    BYTE PTR [rip+0x1441c],0x1e        # 1f3c4 <dlopen@plt+0x2db4>
    afa8:	xor    BYTE PTR [rip+0x14416],0x1e        # 1f3c5 <dlopen@plt+0x2db5>
    afaf:	xor    BYTE PTR [rip+0x14410],0x1e        # 1f3c6 <dlopen@plt+0x2db6>
    afb6:	xor    BYTE PTR [rip+0x1440a],0x1e        # 1f3c7 <dlopen@plt+0x2db7>
    afbd:	xor    BYTE PTR [rip+0x14404],0x1e        # 1f3c8 <dlopen@plt+0x2db8>
    afc4:	xor    BYTE PTR [rip+0x143fe],0x1e        # 1f3c9 <dlopen@plt+0x2db9>
    afcb:	xor    BYTE PTR [rip+0x143f8],0x1e        # 1f3ca <dlopen@plt+0x2dba>
    afd2:	xor    BYTE PTR [rip+0x143f2],0x1e        # 1f3cb <dlopen@plt+0x2dbb>
    afd9:	ret
    afda:	int3
    afdb:	int3
    afdc:	int3
    afdd:	int3
    afde:	int3
    afdf:	int3

000000000000afe0 <decrypt.8ec2a7c912f3e00c@@Base>:
    afe0:	xor    BYTE PTR [rip+0x143c1],0xd5        # 1f3a8 <dlopen@plt+0x2d98>
    afe7:	xor    BYTE PTR [rip+0x143bb],0xd5        # 1f3a9 <dlopen@plt+0x2d99>
    afee:	xor    BYTE PTR [rip+0x143b5],0xd5        # 1f3aa <dlopen@plt+0x2d9a>
    aff5:	xor    BYTE PTR [rip+0x143af],0xd5        # 1f3ab <dlopen@plt+0x2d9b>
    affc:	xor    BYTE PTR [rip+0x143a9],0xd5        # 1f3ac <dlopen@plt+0x2d9c>
    b003:	xor    BYTE PTR [rip+0x143a3],0xd5        # 1f3ad <dlopen@plt+0x2d9d>
    b00a:	xor    BYTE PTR [rip+0x1439d],0xd5        # 1f3ae <dlopen@plt+0x2d9e>
    b011:	xor    BYTE PTR [rip+0x14397],0xd5        # 1f3af <dlopen@plt+0x2d9f>
    b018:	ret
    b019:	int3
    b01a:	int3
    b01b:	int3
    b01c:	int3
    b01d:	int3
    b01e:	int3
    b01f:	int3

000000000000b020 <decrypt.ff7c5e0264c5004e@@Base>:
    b020:	movaps xmm0,XMMWORD PTR [rip+0x14369]        # 1f390 <dlopen@plt+0x2d80>
    b027:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc202]        # 7230 <decrypt.cb877afcdd0c01fb@@Base-0x36a0>
    b02e:	movaps XMMWORD PTR [rip+0x1435b],xmm0        # 1f390 <dlopen@plt+0x2d80>
    b035:	xor    BYTE PTR [rip+0x14364],0xf8        # 1f3a0 <dlopen@plt+0x2d90>
    b03c:	xor    BYTE PTR [rip+0x1435e],0xf8        # 1f3a1 <dlopen@plt+0x2d91>
    b043:	xor    BYTE PTR [rip+0x14358],0xf8        # 1f3a2 <dlopen@plt+0x2d92>
    b04a:	xor    BYTE PTR [rip+0x14352],0xf8        # 1f3a3 <dlopen@plt+0x2d93>
    b051:	xor    BYTE PTR [rip+0x1434c],0xf8        # 1f3a4 <dlopen@plt+0x2d94>
    b058:	xor    BYTE PTR [rip+0x14346],0xf8        # 1f3a5 <dlopen@plt+0x2d95>
    b05f:	xor    BYTE PTR [rip+0x14340],0xf8        # 1f3a6 <dlopen@plt+0x2d96>
    b066:	xor    BYTE PTR [rip+0x1433a],0xf8        # 1f3a7 <dlopen@plt+0x2d97>
    b06d:	ret
    b06e:	int3
    b06f:	int3

000000000000b070 <decrypt.4d3913d85fc869da@@Base>:
    b070:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffffbeb9]        # 6f30 <decrypt.cb877afcdd0c01fb@@Base-0x39a0>
    b077:	movaps xmm1,XMMWORD PTR [rip+0x142e2]        # 1f360 <dlopen@plt+0x2d50>
    b07e:	xorps  xmm1,xmm0
    b081:	movaps XMMWORD PTR [rip+0x142d8],xmm1        # 1f360 <dlopen@plt+0x2d50>
    b088:	xorps  xmm0,XMMWORD PTR [rip+0x142e1]        # 1f370 <dlopen@plt+0x2d60>
    b08f:	movaps XMMWORD PTR [rip+0x142da],xmm0        # 1f370 <dlopen@plt+0x2d60>
    b096:	xor    BYTE PTR [rip+0x142e3],0xfc        # 1f380 <dlopen@plt+0x2d70>
    b09d:	xor    BYTE PTR [rip+0x142dd],0xfc        # 1f381 <dlopen@plt+0x2d71>
    b0a4:	xor    BYTE PTR [rip+0x142d7],0xfc        # 1f382 <dlopen@plt+0x2d72>
    b0ab:	xor    BYTE PTR [rip+0x142d1],0xfc        # 1f383 <dlopen@plt+0x2d73>
    b0b2:	xor    BYTE PTR [rip+0x142cb],0xfc        # 1f384 <dlopen@plt+0x2d74>
    b0b9:	xor    BYTE PTR [rip+0x142c5],0xfc        # 1f385 <dlopen@plt+0x2d75>
    b0c0:	xor    BYTE PTR [rip+0x142bf],0xfc        # 1f386 <dlopen@plt+0x2d76>
    b0c7:	ret
    b0c8:	int3
    b0c9:	int3
    b0ca:	int3
    b0cb:	int3
    b0cc:	int3
    b0cd:	int3
    b0ce:	int3
    b0cf:	int3

000000000000b0d0 <decrypt.122d35a9abb08c93@@Base>:
    b0d0:	movaps xmm0,XMMWORD PTR [rip+0x14269]        # 1f340 <dlopen@plt+0x2d30>
    b0d7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffbe62]        # 6f40 <decrypt.cb877afcdd0c01fb@@Base-0x3990>
    b0de:	movaps XMMWORD PTR [rip+0x1425b],xmm0        # 1f340 <dlopen@plt+0x2d30>
    b0e5:	xor    BYTE PTR [rip+0x14264],0x1f        # 1f350 <dlopen@plt+0x2d40>
    b0ec:	xor    BYTE PTR [rip+0x1425e],0x1f        # 1f351 <dlopen@plt+0x2d41>
    b0f3:	xor    BYTE PTR [rip+0x14258],0x1f        # 1f352 <dlopen@plt+0x2d42>
    b0fa:	xor    BYTE PTR [rip+0x14252],0x1f        # 1f353 <dlopen@plt+0x2d43>
    b101:	xor    BYTE PTR [rip+0x1424c],0x1f        # 1f354 <dlopen@plt+0x2d44>
    b108:	xor    BYTE PTR [rip+0x14246],0x1f        # 1f355 <dlopen@plt+0x2d45>
    b10f:	xor    BYTE PTR [rip+0x14240],0x1f        # 1f356 <dlopen@plt+0x2d46>
    b116:	xor    BYTE PTR [rip+0x1423a],0x1f        # 1f357 <dlopen@plt+0x2d47>
    b11d:	xor    BYTE PTR [rip+0x14234],0x1f        # 1f358 <dlopen@plt+0x2d48>
    b124:	xor    BYTE PTR [rip+0x1422e],0x1f        # 1f359 <dlopen@plt+0x2d49>
    b12b:	ret
    b12c:	int3
    b12d:	int3
    b12e:	int3
    b12f:	int3

000000000000b130 <decrypt.1e584d5fc07b201f@@Base>:
    b130:	movaps xmm0,XMMWORD PTR [rip+0x141e9]        # 1f320 <dlopen@plt+0x2d10>
    b137:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffc052]        # 7190 <decrypt.cb877afcdd0c01fb@@Base-0x3740>
    b13e:	movaps XMMWORD PTR [rip+0x141db],xmm0        # 1f320 <dlopen@plt+0x2d10>
    b145:	xor    BYTE PTR [rip+0x141e4],0xd6        # 1f330 <dlopen@plt+0x2d20>
    b14c:	xor    BYTE PTR [rip+0x141de],0xd6        # 1f331 <dlopen@plt+0x2d21>
    b153:	xor    BYTE PTR [rip+0x141d8],0xd6        # 1f332 <dlopen@plt+0x2d22>
    b15a:	ret
    b15b:	int3
    b15c:	int3
    b15d:	int3
    b15e:	int3
    b15f:	int3

000000000000b160 <decrypt.89dded8eaf1b4b12@@Base>:
    b160:	xor    BYTE PTR [rip+0x141af],0x86        # 1f316 <dlopen@plt+0x2d06>
    b167:	xor    BYTE PTR [rip+0x141a9],0x86        # 1f317 <dlopen@plt+0x2d07>
    b16e:	xor    BYTE PTR [rip+0x141a3],0x86        # 1f318 <dlopen@plt+0x2d08>
    b175:	xor    BYTE PTR [rip+0x1419d],0x86        # 1f319 <dlopen@plt+0x2d09>
    b17c:	xor    BYTE PTR [rip+0x14197],0x86        # 1f31a <dlopen@plt+0x2d0a>
    b183:	xor    BYTE PTR [rip+0x14191],0x86        # 1f31b <dlopen@plt+0x2d0b>
    b18a:	xor    BYTE PTR [rip+0x1418b],0x86        # 1f31c <dlopen@plt+0x2d0c>
    b191:	xor    BYTE PTR [rip+0x14185],0x86        # 1f31d <dlopen@plt+0x2d0d>
    b198:	xor    BYTE PTR [rip+0x1417f],0x86        # 1f31e <dlopen@plt+0x2d0e>
    b19f:	ret

000000000000b1a0 <decrypt.9b767d7a920c2e6d@@Base>:
    b1a0:	movaps xmm0,XMMWORD PTR [rip+0x14159]        # 1f300 <dlopen@plt+0x2cf0>
    b1a7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffffbcb2]        # 6e60 <decrypt.cb877afcdd0c01fb@@Base-0x3a70>
    b1ae:	movaps XMMWORD PTR [rip+0x1414b],xmm0        # 1f300 <dlopen@plt+0x2cf0>
    b1b5:	xor    BYTE PTR [rip+0x14154],0xa7        # 1f310 <dlopen@plt+0x2d00>
    b1bc:	xor    BYTE PTR [rip+0x1414e],0xa7        # 1f311 <dlopen@plt+0x2d01>
    b1c3:	xor    BYTE PTR [rip+0x14148],0xa7        # 1f312 <dlopen@plt+0x2d02>
    b1ca:	xor    BYTE PTR [rip+0x14142],0xa7        # 1f313 <dlopen@plt+0x2d03>
    b1d1:	xor    BYTE PTR [rip+0x1413c],0xa7        # 1f314 <dlopen@plt+0x2d04>
    b1d8:	xor    BYTE PTR [rip+0x14136],0xa7        # 1f315 <dlopen@plt+0x2d05>
    b1df:	ret

000000000000b1e0 <decrypt.a5b2bb660f2f28f@@Base>:
    b1e0:	xor    BYTE PTR [rip+0x140ff],0xb0        # 1f2e6 <dlopen@plt+0x2cd6>
    b1e7:	xor    BYTE PTR [rip+0x140f9],0xb0        # 1f2e7 <dlopen@plt+0x2cd7>
    b1ee:	xor    BYTE PTR [rip+0x140f3],0xb0        # 1f2e8 <dlopen@plt+0x2cd8>
    b1f5:	xor    BYTE PTR [rip+0x140ed],0xb0        # 1f2e9 <dlopen@plt+0x2cd9>
    b1fc:	xor    BYTE PTR [rip+0x140e7],0xb0        # 1f2ea <dlopen@plt+0x2cda>
    b203:	xor    BYTE PTR [rip+0x140e1],0xb0        # 1f2eb <dlopen@plt+0x2cdb>
    b20a:	xor    BYTE PTR [rip+0x140db],0xb0        # 1f2ec <dlopen@plt+0x2cdc>
    b211:	xor    BYTE PTR [rip+0x140d5],0xb0        # 1f2ed <dlopen@plt+0x2cdd>
    b218:	xor    BYTE PTR [rip+0x140cf],0xb0        # 1f2ee <dlopen@plt+0x2cde>
    b21f:	xor    BYTE PTR [rip+0x140c9],0xb0        # 1f2ef <dlopen@plt+0x2cdf>
    b226:	xor    BYTE PTR [rip+0x140c3],0xb0        # 1f2f0 <dlopen@plt+0x2ce0>
    b22d:	xor    BYTE PTR [rip+0x140bd],0xb0        # 1f2f1 <dlopen@plt+0x2ce1>
    b234:	xor    BYTE PTR [rip+0x140b7],0xb0        # 1f2f2 <dlopen@plt+0x2ce2>
    b23b:	xor    BYTE PTR [rip+0x140b1],0xb0        # 1f2f3 <dlopen@plt+0x2ce3>
    b242:	ret
    b243:	int3
    b244:	int3
    b245:	int3
    b246:	int3
    b247:	int3
    b248:	int3
    b249:	int3
    b24a:	int3
    b24b:	int3
    b24c:	int3
    b24d:	int3
    b24e:	int3
    b24f:	int3

000000000000b250 <zygisk_companion_entry@@Base>:
    b250:	push   rbp
    b251:	push   r15
    b253:	push   r14
    b255:	push   r13
    b257:	push   r12
    b259:	push   rbx
    b25a:	sub    rsp,0x1038
    b261:	mov    DWORD PTR [rsp+0x10],edi
    b265:	lea    r13,[rip+0x141a4]        # 1f410 <dlopen@plt+0x2e00>
    b26c:	lea    r14,[rip+0x156fd]        # 20970 <dlopen@plt+0x4360>
    b273:	lea    r12,[rip+0x14176]        # 1f3f0 <dlopen@plt+0x2de0>
    b27a:	mov    eax,0x8e852e9b
    b27f:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    b281:	cmp    DWORD PTR [rsp+0x2c],0x0
    b286:	mov    eax,0x7e2ae4a
    b28b:	mov    ecx,0x8e852e9b
    b290:	cmove  eax,ecx
    b293:	cs nop WORD PTR [rax+rax*1+0x0]
    b29d:	nop    DWORD PTR [rax]
    b2a0:	cmp    eax,0x1957649c
    b2a5:	jle    b2e0 <zygisk_companion_entry@@Base+0x90>
    b2a7:	cmp    eax,0x39a80431
    b2ac:	jle    b320 <zygisk_companion_entry@@Base+0xd0>
    b2ae:	cmp    eax,0x5d94e712
    b2b3:	jg     b496 <zygisk_companion_entry@@Base+0x246>
    b2b9:	cmp    eax,0x39a80432
    b2be:	je     b281 <zygisk_companion_entry@@Base+0x31>
    b2c0:	cmp    eax,0x3a75e922
    b2c5:	jne    b2a0 <zygisk_companion_entry@@Base+0x50>
    b2c7:	mov    eax,0x39a80432
    b2cc:	mov    DWORD PTR [rsp+0x2c],0x0
    b2d4:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    b2d6:	cs nop WORD PTR [rax+rax*1+0x0]
    b2e0:	cmp    eax,0xfec934e7
    b2e5:	jle    b3e0 <zygisk_companion_entry@@Base+0x190>
    b2eb:	cmp    eax,0x7e2ae49
    b2f0:	jg     b4c5 <zygisk_companion_entry@@Base+0x275>
    b2f6:	cmp    eax,0xfec934e8
    b2fb:	je     b4e9 <zygisk_companion_entry@@Base+0x299>
    b301:	cmp    eax,0x7bbb62c
    b306:	jne    b2a0 <zygisk_companion_entry@@Base+0x50>
    b308:	cmp    DWORD PTR [rsp+0x24],0x0
    b30d:	mov    eax,0x5d94e713
    b312:	mov    ecx,0x1957649d
    b317:	cmove  eax,ecx
    b31a:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    b31c:	nop    DWORD PTR [rax+0x0]
    b320:	cmp    eax,0x1957649d
    b325:	je     b500 <zygisk_companion_entry@@Base+0x2b0>
    b32b:	cmp    eax,0x1a54de59
    b330:	je     b51b <zygisk_companion_entry@@Base+0x2cb>
    b336:	cmp    eax,0x1e73f09a
    b33b:	jne    b2a0 <zygisk_companion_entry@@Base+0x50>
    b341:	lea    rax,[rsp+0x18]
    b346:	mov    QWORD PTR [rsp+0x30],rax
    b34b:	mov    rax,QWORD PTR [rsp+0x30]
    b350:	mov    rsi,QWORD PTR [rsp+0x30]
    b355:	mov    edx,0x4
    b35a:	mov    edi,DWORD PTR [rsp+0x10]
    b35e:	call   10070 <decrypt.9964d1f98681760d@@Base+0x300>
    b363:	test   eax,eax
    b365:	setne  BYTE PTR [rsp+0xc]
    b36a:	mov    ecx,0x3b15a2b3
    b36f:	mov    eax,DWORD PTR [rsp+0x18]
    b373:	cs nop WORD PTR [rax+rax*1+0x0]
    b37d:	nop    DWORD PTR [rax]
    b380:	cmp    ecx,0x402eae0e
    b386:	jg     b3b0 <zygisk_companion_entry@@Base+0x160>
    b388:	cmp    ecx,0x1e6be81d
    b38e:	je     b995 <zygisk_companion_entry@@Base+0x745>
    b394:	cmp    ecx,0x3b15a2b3
    b39a:	jne    b380 <zygisk_companion_entry@@Base+0x130>
    b39c:	cmp    BYTE PTR [rsp+0xc],0x0
    b3a1:	mov    ecx,0x469f8c66
    b3a6:	mov    edx,0x402eae0f
    b3ab:	cmovne ecx,edx
    b3ae:	jmp    b380 <zygisk_companion_entry@@Base+0x130>
    b3b0:	cmp    ecx,0x402eae0f
    b3b6:	je     b3ca <zygisk_companion_entry@@Base+0x17a>
    b3b8:	cmp    ecx,0x469f8c66
    b3be:	jne    b380 <zygisk_companion_entry@@Base+0x130>
    b3c0:	mov    ecx,0x1e6be81d
    b3c5:	mov    r8d,eax
    b3c8:	jmp    b380 <zygisk_companion_entry@@Base+0x130>
    b3ca:	mov    ecx,0x1e6be81d
    b3cf:	mov    r8d,0xffffffff
    b3d5:	jmp    b380 <zygisk_companion_entry@@Base+0x130>
    b3d7:	nop    WORD PTR [rax+rax*1+0x0]
    b3e0:	cmp    eax,0x8e852e9b
    b3e5:	je     ba17 <zygisk_companion_entry@@Base+0x7c7>
    b3eb:	cmp    eax,0xe1cea117
    b3f0:	je     baa5 <zygisk_companion_entry@@Base+0x855>
    b3f6:	cmp    eax,0xe9b916e8
    b3fb:	jne    b2a0 <zygisk_companion_entry@@Base+0x50>
    b401:	mov    eax,DWORD PTR [rip+0x1406d]        # 1f474 <dlopen@plt+0x2e64>
    b407:	mov    DWORD PTR [rsp+0x18],eax
    b40b:	test   eax,eax
    b40d:	sets   BYTE PTR [rsp+0xc]
    b412:	mov    eax,0xa7ca22a6
    b417:	nop    WORD PTR [rax+rax*1+0x0]
    b420:	cmp    eax,0x5371310
    b425:	jg     b450 <zygisk_companion_entry@@Base+0x200>
    b427:	cmp    eax,0x8069a993
    b42c:	je     b47d <zygisk_companion_entry@@Base+0x22d>
    b42e:	cmp    eax,0xa7ca22a6
    b433:	jne    b420 <zygisk_companion_entry@@Base+0x1d0>
    b435:	cmp    BYTE PTR [rsp+0xc],0x0
    b43a:	mov    eax,0x6dad1b23
    b43f:	mov    ecx,0x8069a993
    b444:	cmovne eax,ecx
    b447:	jmp    b420 <zygisk_companion_entry@@Base+0x1d0>
    b449:	nop    DWORD PTR [rax+0x0]
    b450:	cmp    eax,0x5371311
    b455:	je     babe <zygisk_companion_entry@@Base+0x86e>
    b45b:	cmp    eax,0x6dad1b23
    b460:	jne    b420 <zygisk_companion_entry@@Base+0x1d0>
    b462:	mov    edx,0x18
    b467:	mov    edi,DWORD PTR [rsp+0x10]
    b46b:	lea    rsi,[rsp+0x30]
    b470:	lea    rcx,[rsp+0x18]
    b475:	mov    r8d,0x1
    b47b:	jmp    b48a <zygisk_companion_entry@@Base+0x23a>
    b47d:	mov    edi,DWORD PTR [rsp+0x10]
    b481:	xor    esi,esi
    b483:	xor    edx,edx
    b485:	xor    ecx,ecx
    b487:	xor    r8d,r8d
    b48a:	call   16210 <decrypt.2a206a6f55fa2af6@@Base+0x70>
    b48f:	mov    eax,0x5371311
    b494:	jmp    b420 <zygisk_companion_entry@@Base+0x1d0>
    b496:	cmp    eax,0x5d94e713
    b49b:	je     bb23 <zygisk_companion_entry@@Base+0x8d3>
    b4a1:	cmp    eax,0x6d0d3c26
    b4a6:	jne    b2a0 <zygisk_companion_entry@@Base+0x50>
    b4ac:	mov    eax,DWORD PTR [rsp+0x24]
    b4b0:	cmp    eax,0x2
    b4b3:	mov    eax,0x18c95280
    b4b8:	mov    ecx,0xe1cea117
    b4bd:	cmovl  eax,ecx
    b4c0:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    b4c5:	cmp    eax,0x18c95280
    b4ca:	jne    bb54 <zygisk_companion_entry@@Base+0x904>
    b4d0:	mov    eax,DWORD PTR [rsp+0x24]
    b4d4:	cmp    eax,0x2
    b4d7:	mov    eax,0x5d94e713
    b4dc:	mov    ecx,0x1e73f09a
    b4e1:	cmove  eax,ecx
    b4e4:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    b4e9:	cmp    DWORD PTR [rsp+0x24],0x0
    b4ee:	mov    eax,0x6d0d3c26
    b4f3:	mov    ecx,0x7bbb62c
    b4f8:	cmovle eax,ecx
    b4fb:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    b500:	mov    edi,DWORD PTR [rsp+0x10]
    b504:	call   1c370 <close@plt>
    b509:	mov    eax,0x39a80432
    b50e:	mov    DWORD PTR [rsp+0x2c],0x1
    b516:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    b51b:	mov    rdi,r13
    b51e:	xor    esi,esi
    b520:	call   1c380 <__open_2@plt>
    b525:	mov    DWORD PTR [rsp+0x20],eax
    b529:	mov    eax,DWORD PTR [rsp+0x20]
    b52d:	cmp    eax,0xffffffff
    b530:	sete   BYTE PTR [rsp+0x16]
    b535:	mov    eax,0xc8bee5f9
    b53a:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b53c:	call   1c350 <__errno@plt>
    b541:	mov    ebp,DWORD PTR [rax]
    b543:	mov    edi,ebp
    b545:	call   1c390 <strerror@plt>
    b54a:	mov    edi,0x6
    b54f:	mov    rsi,r12
    b552:	lea    rdx,[rip+0x13e57]        # 1f3b0 <dlopen@plt+0x2da0>
    b559:	mov    rcx,r13
    b55c:	mov    r8d,ebp
    b55f:	mov    r9,rax
    b562:	xor    eax,eax
    b564:	call   1c180 <__android_log_print@plt>
    b569:	mov    eax,0x50626b6a
    b56e:	xchg   ax,ax
    b570:	cmp    eax,0x357551e6
    b575:	jg     b5b0 <zygisk_companion_entry@@Base+0x360>
    b577:	cmp    eax,0xe3bc924f
    b57c:	jg     b620 <zygisk_companion_entry@@Base+0x3d0>
    b582:	cmp    eax,0xc07e5dba
    b587:	je     b6a6 <zygisk_companion_entry@@Base+0x456>
    b58d:	cmp    eax,0xc8bee5f9
    b592:	je     b6e0 <zygisk_companion_entry@@Base+0x490>
    b598:	cmp    eax,0xdfbd27d6
    b59d:	jne    b570 <zygisk_companion_entry@@Base+0x320>
    b59f:	mov    edi,DWORD PTR [rsp+0x20]
    b5a3:	call   1c370 <close@plt>
    b5a8:	mov    eax,0x357551e7
    b5ad:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b5af:	nop
    b5b0:	cmp    eax,0x50626b69
    b5b5:	jle    b66e <zygisk_companion_entry@@Base+0x41e>
    b5bb:	cmp    eax,0x50626b6a
    b5c0:	je     b6f7 <zygisk_companion_entry@@Base+0x4a7>
    b5c6:	cmp    eax,0x73492ffd
    b5cb:	je     b710 <zygisk_companion_entry@@Base+0x4c0>
    b5d1:	cmp    eax,0x75c95ea6
    b5d6:	jne    b570 <zygisk_companion_entry@@Base+0x320>
    b5d8:	mov    rsi,QWORD PTR [rip+0x15559]        # 20b38 <dlopen@plt+0x4528>
    b5df:	mov    r8d,DWORD PTR [rsp+0x28]
    b5e4:	xor    edi,edi
    b5e6:	mov    edx,0x2
    b5eb:	mov    ecx,0x1
    b5f0:	xor    r9d,r9d
    b5f3:	call   1c3a0 <mmap@plt>
    b5f8:	mov    QWORD PTR [rsp+0x18],rax
    b5fd:	mov    rax,QWORD PTR [rsp+0x18]
    b602:	cmp    rax,0xffffffffffffffff
    b606:	mov    eax,0x37626898
    b60b:	mov    ecx,0xe3bc9250
    b610:	cmove  eax,ecx
    b613:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b618:	nop    DWORD PTR [rax+rax*1+0x0]
    b620:	cmp    eax,0xe3bc9250
    b625:	je     b736 <zygisk_companion_entry@@Base+0x4e6>
    b62b:	cmp    eax,0x17fe9a41
    b630:	je     b53c <zygisk_companion_entry@@Base+0x2ec>
    b636:	cmp    eax,0x1ac41823
    b63b:	jne    b570 <zygisk_companion_entry@@Base+0x320>
    b641:	mov    edi,DWORD PTR [rsp+0x20]
    b645:	xor    esi,esi
    b647:	mov    edx,0x2
    b64c:	call   1c3b0 <lseek@plt>
    b651:	mov    QWORD PTR [rip+0x154e0],rax        # 20b38 <dlopen@plt+0x4528>
    b658:	cmp    rax,0xffffffffffffffff
    b65c:	mov    eax,0xc07e5dba
    b661:	mov    ecx,0x17fe9a41
    b666:	cmove  eax,ecx
    b669:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b66e:	cmp    eax,0x37626898
    b673:	je     b829 <zygisk_companion_entry@@Base+0x5d9>
    b679:	cmp    eax,0x4184e2c6
    b67e:	jne    b979 <zygisk_companion_entry@@Base+0x729>
    b684:	call   1c350 <__errno@plt>
    b689:	mov    ebp,DWORD PTR [rax]
    b68b:	mov    edi,ebp
    b68d:	call   1c390 <strerror@plt>
    b692:	mov    edi,0x6
    b697:	mov    rsi,r12
    b69a:	lea    rdx,[rip+0x13d2f]        # 1f3d0 <dlopen@plt+0x2dc0>
    b6a1:	jmp    b559 <zygisk_companion_entry@@Base+0x309>
    b6a6:	mov    edi,DWORD PTR [rsp+0x20]
    b6aa:	xor    esi,esi
    b6ac:	xor    edx,edx
    b6ae:	call   1c3b0 <lseek@plt>
    b6b3:	mov    r15,QWORD PTR [rip+0x1547e]        # 20b38 <dlopen@plt+0x4528>
    b6ba:	call   1bef0 <decrypt.b4878c0300a5f7c@@Base+0x50>
    b6bf:	mov    rax,QWORD PTR [rip+0x15d92]        # 21458 <dlopen@plt+0x4e48>
    b6c6:	mov    QWORD PTR [rsp+0x30],rax
    b6cb:	cmp    QWORD PTR [rsp+0x30],0x0
    b6d1:	setne  BYTE PTR [rsp+0x17]
    b6d6:	mov    eax,0x6e3d00fd
    b6db:	jmp    b890 <zygisk_companion_entry@@Base+0x640>
    b6e0:	cmp    BYTE PTR [rsp+0x16],0x0
    b6e5:	mov    eax,0x1ac41823
    b6ea:	mov    ecx,0x4184e2c6
    b6ef:	cmovne eax,ecx
    b6f2:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b6f7:	mov    eax,DWORD PTR [rsp+0x20]
    b6fb:	cmp    eax,0xffffffff
    b6fe:	mov    eax,0xdfbd27d6
    b703:	mov    ecx,0x357551e7
    b708:	cmove  eax,ecx
    b70b:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b710:	mov    ecx,DWORD PTR [rip+0x13d5e]        # 1f474 <dlopen@plt+0x2e64>
    b716:	mov    edi,0x4
    b71b:	mov    rsi,r12
    b71e:	lea    rdx,[rip+0x13c6b]        # 1f390 <dlopen@plt+0x2d80>
    b725:	xor    eax,eax
    b727:	call   1c180 <__android_log_print@plt>
    b72c:	mov    eax,0x50626b6a
    b731:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b736:	mov    ebp,DWORD PTR [rip+0x13d38]        # 1f474 <dlopen@plt+0x2e64>
    b73c:	call   1bef0 <decrypt.b4878c0300a5f7c@@Base+0x50>
    b741:	cmp    QWORD PTR [rip+0x15d0f],0x0        # 21458 <dlopen@plt+0x4e48>
    b749:	setne  BYTE PTR [rsp+0xc]
    b74e:	mov    ecx,0xae5d5735
    b753:	mov    eax,ecx
    b755:	cs nop WORD PTR [rax+rax*1+0x0]
    b75f:	nop
    b760:	mov    ecx,0x69f620ee
    b765:	cmp    eax,0xd1eed343
    b76a:	jle    b790 <zygisk_companion_entry@@Base+0x540>
    b76c:	cmp    eax,0xd1eed344
    b771:	je     b753 <zygisk_companion_entry@@Base+0x503>
    b773:	cmp    eax,0x2b146eef
    b778:	je     b7a7 <zygisk_companion_entry@@Base+0x557>
    b77a:	cmp    eax,0x69f620ee
    b77f:	jne    b760 <zygisk_companion_entry@@Base+0x510>
    b781:	jmp    b94a <zygisk_companion_entry@@Base+0x6fa>
    b786:	cs nop WORD PTR [rax+rax*1+0x0]
    b790:	cmp    eax,0x8e8cf809
    b795:	je     b7d7 <zygisk_companion_entry@@Base+0x587>
    b797:	cmp    eax,0xae5d5735
    b79c:	je     b801 <zygisk_companion_entry@@Base+0x5b1>
    b79e:	cmp    eax,0xcef23730
    b7a3:	jne    b760 <zygisk_companion_entry@@Base+0x510>
    b7a5:	jmp    b820 <zygisk_companion_entry@@Base+0x5d0>
    b7a7:	call   1c350 <__errno@plt>
    b7ac:	mov    ebx,DWORD PTR [rax]
    b7ae:	mov    edi,ebx
    b7b0:	call   1c390 <strerror@plt>
    b7b5:	mov    edi,0x6
    b7ba:	mov    rsi,r14
    b7bd:	lea    rdx,[rip+0x1514c]        # 20910 <dlopen@plt+0x4300>
    b7c4:	mov    ecx,ebx
    b7c6:	mov    r8,rax
    b7c9:	xor    eax,eax
    b7cb:	call   1c180 <__android_log_print@plt>
    b7d0:	mov    eax,0xcef23730
    b7d5:	jmp    b760 <zygisk_companion_entry@@Base+0x510>
    b7d7:	mov    edi,ebp
    b7d9:	mov    esi,0x1
    b7de:	call   QWORD PTR [rip+0x15c84]        # 21468 <dlopen@plt+0x4e58>
    b7e4:	mov    DWORD PTR [rsp+0x30],eax
    b7e8:	mov    eax,DWORD PTR [rsp+0x30]
    b7ec:	cmp    eax,0xffffffff
    b7ef:	mov    eax,0xcef23730
    b7f4:	mov    ecx,0x2b146eef
    b7f9:	cmove  eax,ecx
    b7fc:	jmp    b760 <zygisk_companion_entry@@Base+0x510>
    b801:	cmp    BYTE PTR [rsp+0xc],0x0
    b806:	mov    eax,0xd1eed344
    b80b:	mov    ecx,0x8e8cf809
    b810:	cmovne eax,ecx
    b813:	jmp    b760 <zygisk_companion_entry@@Base+0x510>
    b818:	nop    DWORD PTR [rax+rax*1+0x0]
    b820:	mov    eax,DWORD PTR [rsp+0x30]
    b824:	jmp    b753 <zygisk_companion_entry@@Base+0x503>
    b829:	mov    rdx,QWORD PTR [rip+0x15308]        # 20b38 <dlopen@plt+0x4528>
    b830:	mov    edi,DWORD PTR [rsp+0x20]
    b834:	mov    rsi,QWORD PTR [rsp+0x18]
    b839:	call   10070 <decrypt.9964d1f98681760d@@Base+0x300>
    b83e:	mov    rsi,QWORD PTR [rip+0x152f3]        # 20b38 <dlopen@plt+0x4528>
    b845:	mov    rdi,QWORD PTR [rsp+0x18]
    b84a:	call   1c3c0 <munmap@plt>
    b84f:	mov    eax,0xe3bc9250
    b854:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b859:	call   1c350 <__errno@plt>
    b85e:	mov    ebp,DWORD PTR [rax]
    b860:	mov    edi,ebp
    b862:	call   1c390 <strerror@plt>
    b867:	mov    edi,0x6
    b86c:	mov    rsi,r14
    b86f:	lea    rdx,[rip+0x150ca]        # 20940 <dlopen@plt+0x4330>
    b876:	lea    rcx,[rip+0x13b2b]        # 1f3a8 <dlopen@plt+0x2d98>
    b87d:	mov    r8d,ebp
    b880:	mov    r9,rax
    b883:	xor    eax,eax
    b885:	call   1c180 <__android_log_print@plt>
    b88a:	mov    eax,0xadb14ca1
    b88f:	nop
    b890:	cmp    eax,0xdee594a8
    b895:	jle    b8e0 <zygisk_companion_entry@@Base+0x690>
    b897:	cmp    eax,0x6c8a6cfb
    b89c:	jg     b900 <zygisk_companion_entry@@Base+0x6b0>
    b89e:	cmp    eax,0xdee594a9
    b8a3:	je     b954 <zygisk_companion_entry@@Base+0x704>
    b8a9:	cmp    eax,0x72abf22
    b8ae:	jne    b890 <zygisk_companion_entry@@Base+0x640>
    b8b0:	mov    rax,QWORD PTR [rsp+0x30]
    b8b5:	lea    rdi,[rip+0x13aec]        # 1f3a8 <dlopen@plt+0x2d98>
    b8bc:	mov    rsi,r15
    b8bf:	call   rax
    b8c1:	mov    DWORD PTR [rsp+0xc],eax
    b8c5:	cmp    DWORD PTR [rsp+0xc],0x0
    b8ca:	mov    eax,0x6c8a6cfc
    b8cf:	mov    ecx,0xb912ddd0
    b8d4:	cmovns eax,ecx
    b8d7:	jmp    b890 <zygisk_companion_entry@@Base+0x640>
    b8d9:	nop    DWORD PTR [rax+0x0]
    b8e0:	cmp    eax,0x81312963
    b8e5:	je     b92d <zygisk_companion_entry@@Base+0x6dd>
    b8e7:	cmp    eax,0xadb14ca1
    b8ec:	je     b93c <zygisk_companion_entry@@Base+0x6ec>
    b8ee:	cmp    eax,0xb912ddd0
    b8f3:	jne    b890 <zygisk_companion_entry@@Base+0x640>
    b8f5:	jmp    b88a <zygisk_companion_entry@@Base+0x63a>
    b8f7:	nop    WORD PTR [rax+rax*1+0x0]
    b900:	cmp    eax,0x6c8a6cfc
    b905:	je     b859 <zygisk_companion_entry@@Base+0x609>
    b90b:	cmp    eax,0x6e3d00fd
    b910:	jne    b890 <zygisk_companion_entry@@Base+0x640>
    b916:	cmp    BYTE PTR [rsp+0x17],0x0
    b91b:	mov    eax,0x81312963
    b920:	mov    ecx,0x72abf22
    b925:	cmovne eax,ecx
    b928:	jmp    b890 <zygisk_companion_entry@@Base+0x640>
    b92d:	mov    eax,0xdee594a9
    b932:	mov    ebx,0xffffffff
    b937:	jmp    b890 <zygisk_companion_entry@@Base+0x640>
    b93c:	mov    eax,0xdee594a9
    b941:	mov    ebx,DWORD PTR [rsp+0xc]
    b945:	jmp    b890 <zygisk_companion_entry@@Base+0x640>
    b94a:	mov    eax,0x73492ffd
    b94f:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b954:	mov    DWORD PTR [rsp+0x28],ebx
    b958:	mov    eax,DWORD PTR [rsp+0x28]
    b95c:	mov    DWORD PTR [rip+0x13b12],eax        # 1f474 <dlopen@plt+0x2e64>
    b962:	cmp    DWORD PTR [rsp+0x28],0x0
    b967:	mov    eax,0x73492ffd
    b96c:	mov    ecx,0x75c95ea6
    b971:	cmovns eax,ecx
    b974:	jmp    b570 <zygisk_companion_entry@@Base+0x320>
    b979:	cmp    eax,0x357551e7
    b97e:	jne    b570 <zygisk_companion_entry@@Base+0x320>
    b984:	mov    BYTE PTR [rip+0x151a5],0x1        # 20b30 <dlopen@plt+0x4520>
    b98b:	mov    eax,0xe9b916e8
    b990:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    b995:	mov    rax,QWORD PTR [rsp+0x30]
    b99a:	lea    rbx,[rsp+0x30]
    b99f:	mov    rdi,rbx
    b9a2:	xor    eax,eax
    b9a4:	call   fb10 <zygisk_module_entry@@Base+0x3f90>
    b9a9:	mov    rdi,rbx
    b9ac:	xor    esi,esi
    b9ae:	call   1c3d0 <access@plt>
    b9b3:	xor    ecx,ecx
    b9b5:	test   eax,eax
    b9b7:	sete   cl
    b9ba:	cmp    DWORD PTR [rsp+0x10],0x0
    b9bf:	mov    DWORD PTR [rsp+0x18],ecx
    b9c3:	sets   BYTE PTR [rsp+0xc]
    b9c8:	mov    eax,0x4635061
    b9cd:	nop    DWORD PTR [rax]
    b9d0:	cmp    eax,0x91342d06
    b9d5:	je     b9fd <zygisk_companion_entry@@Base+0x7ad>
    b9d7:	cmp    eax,0xbcd83cc2
    b9dc:	je     bb2d <zygisk_companion_entry@@Base+0x8dd>
    b9e2:	cmp    eax,0x4635061
    b9e7:	jne    b9d0 <zygisk_companion_entry@@Base+0x780>
    b9e9:	cmp    BYTE PTR [rsp+0xc],0x0
    b9ee:	mov    eax,0x91342d06
    b9f3:	mov    ecx,0xbcd83cc2
    b9f8:	cmovne eax,ecx
    b9fb:	jmp    b9d0 <zygisk_companion_entry@@Base+0x780>
    b9fd:	mov    edx,0x4
    ba02:	mov    edi,DWORD PTR [rsp+0x10]
    ba06:	lea    rsi,[rsp+0x18]
    ba0b:	call   102e0 <decrypt.9964d1f98681760d@@Base+0x570>
    ba10:	mov    eax,0xbcd83cc2
    ba15:	jmp    b9d0 <zygisk_companion_entry@@Base+0x780>
    ba17:	lea    rax,[rsp+0x18]
    ba1c:	mov    QWORD PTR [rsp+0x30],rax
    ba21:	mov    rax,QWORD PTR [rsp+0x30]
    ba26:	mov    rsi,QWORD PTR [rsp+0x30]
    ba2b:	mov    edx,0x4
    ba30:	mov    edi,DWORD PTR [rsp+0x10]
    ba34:	call   10070 <decrypt.9964d1f98681760d@@Base+0x300>
    ba39:	test   eax,eax
    ba3b:	setne  BYTE PTR [rsp+0xc]
    ba40:	mov    edx,0x3b15a2b3
    ba45:	mov    eax,DWORD PTR [rsp+0x18]
    ba49:	nop    DWORD PTR [rax+0x0]
    ba50:	cmp    edx,0x402eae0e
    ba56:	jg     ba80 <zygisk_companion_entry@@Base+0x830>
    ba58:	cmp    edx,0x1e6be81d
    ba5e:	je     bb37 <zygisk_companion_entry@@Base+0x8e7>
    ba64:	cmp    edx,0x3b15a2b3
    ba6a:	jne    ba50 <zygisk_companion_entry@@Base+0x800>
    ba6c:	cmp    BYTE PTR [rsp+0xc],0x0
    ba71:	mov    edx,0x469f8c66
    ba76:	mov    esi,0x402eae0f
    ba7b:	cmovne edx,esi
    ba7e:	jmp    ba50 <zygisk_companion_entry@@Base+0x800>
    ba80:	cmp    edx,0x402eae0f
    ba86:	je     ba99 <zygisk_companion_entry@@Base+0x849>
    ba88:	cmp    edx,0x469f8c66
    ba8e:	jne    ba50 <zygisk_companion_entry@@Base+0x800>
    ba90:	mov    edx,0x1e6be81d
    ba95:	mov    ecx,eax
    ba97:	jmp    ba50 <zygisk_companion_entry@@Base+0x800>
    ba99:	mov    edx,0x1e6be81d
    ba9e:	mov    ecx,0xffffffff
    baa3:	jmp    ba50 <zygisk_companion_entry@@Base+0x800>
    baa5:	cmp    BYTE PTR [rip+0x15084],0x0        # 20b30 <dlopen@plt+0x4520>
    baac:	mov    eax,0x1a54de59
    bab1:	mov    ecx,0xe9b916e8
    bab6:	cmovne eax,ecx
    bab9:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    babe:	cmp    DWORD PTR [rsp+0x10],0x0
    bac3:	mov    eax,DWORD PTR [rip+0x1506f]        # 20b38 <dlopen@plt+0x4528>
    bac9:	mov    DWORD PTR [rsp+0x30],eax
    bacd:	sets   BYTE PTR [rsp+0x18]
    bad2:	mov    eax,0x4635061
    bad7:	nop    WORD PTR [rax+rax*1+0x0]
    bae0:	cmp    eax,0x91342d06
    bae5:	je     bb09 <zygisk_companion_entry@@Base+0x8b9>
    bae7:	cmp    eax,0xbcd83cc2
    baec:	je     bb4a <zygisk_companion_entry@@Base+0x8fa>
    baee:	cmp    eax,0x4635061
    baf3:	jne    bae0 <zygisk_companion_entry@@Base+0x890>
    baf5:	cmp    BYTE PTR [rsp+0x18],0x0
    bafa:	mov    eax,0x91342d06
    baff:	mov    ecx,0xbcd83cc2
    bb04:	cmovne eax,ecx
    bb07:	jmp    bae0 <zygisk_companion_entry@@Base+0x890>
    bb09:	mov    edx,0x4
    bb0e:	mov    edi,DWORD PTR [rsp+0x10]
    bb12:	lea    rsi,[rsp+0x30]
    bb17:	call   102e0 <decrypt.9964d1f98681760d@@Base+0x570>
    bb1c:	mov    eax,0xbcd83cc2
    bb21:	jmp    bae0 <zygisk_companion_entry@@Base+0x890>
    bb23:	mov    eax,0x3a75e922
    bb28:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    bb2d:	mov    eax,0x3a75e922
    bb32:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    bb37:	mov    rax,QWORD PTR [rsp+0x30]
    bb3c:	mov    DWORD PTR [rsp+0x24],ecx
    bb40:	mov    eax,0xfec934e8
    bb45:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    bb4a:	mov    eax,0x3a75e922
    bb4f:	jmp    b2a0 <zygisk_companion_entry@@Base+0x50>
    bb54:	cmp    eax,0x7e2ae4a
    bb59:	jne    b2a0 <zygisk_companion_entry@@Base+0x50>
    bb5f:	add    rsp,0x1038
    bb66:	pop    rbx
    bb67:	pop    r12
    bb69:	pop    r13
    bb6b:	pop    r14
    bb6d:	pop    r15
    bb6f:	pop    rbp
    bb70:	ret
    bb71:	int3
    bb72:	int3
    bb73:	int3
    bb74:	int3
    bb75:	int3
    bb76:	int3
    bb77:	int3
    bb78:	int3
    bb79:	int3
    bb7a:	int3
    bb7b:	int3
    bb7c:	int3
    bb7d:	int3
    bb7e:	int3
    bb7f:	int3

000000000000bb80 <zygisk_module_entry@@Base>:
    bb80:	push   r15
    bb82:	push   r14
    bb84:	push   rbx
    bb85:	sub    rsp,0x10
    bb89:	mov    r14,rsi
    bb8c:	mov    r15,rdi
    bb8f:	mov    edi,0x220
    bb94:	call   1c1a0 <malloc@plt>
    bb99:	mov    rbx,rax
    bb9c:	mov    edx,0x220
    bba1:	mov    rdi,rax
    bba4:	xor    esi,esi
    bba6:	call   1c3e0 <memset@plt>
    bbab:	lea    rax,[rip+0x11a86]        # 1d638 <dlopen@plt+0x1028>
    bbb2:	mov    QWORD PTR [rbx],rax
    bbb5:	lea    rax,[rbx+0x19]
    bbb9:	lea    rcx,[rbx+0x118]
    bbc0:	xorps  xmm0,xmm0
    bbc3:	movups XMMWORD PTR [rbx+0x8],xmm0
    bbc7:	mov    BYTE PTR [rbx+0x18],0x0
    bbcb:	mov    QWORD PTR [rsp+0x8],rcx
    bbd0:	lea    r10,[rbx+0x119]
    bbd7:	mov    rsi,rbx
    bbda:	add    rsi,0x218
    bbe1:	mov    edi,0xf2832d04
    bbe6:	mov    r8d,0x105c13c4
    bbec:	mov    r9d,0x140513f2
    bbf2:	cs nop WORD PTR [rax+rax*1+0x0]
    bbfc:	nop    DWORD PTR [rax+0x0]
    bc00:	cmp    edi,0x105c13c3
    bc06:	jg     bc30 <zygisk_module_entry@@Base+0xb0>
    bc08:	cmp    edi,0xab257ca3
    bc0e:	je     bc51 <zygisk_module_entry@@Base+0xd1>
    bc10:	cmp    edi,0xf2832d04
    bc16:	jne    bc00 <zygisk_module_entry@@Base+0x80>
    bc18:	mov    BYTE PTR [rax],0x0
    bc1b:	add    rax,0x1
    bc1f:	cmp    rax,QWORD PTR [rsp+0x8]
    bc24:	mov    edi,0xf2832d04
    bc29:	cmove  edi,r9d
    bc2d:	jmp    bc00 <zygisk_module_entry@@Base+0x80>
    bc2f:	nop
    bc30:	cmp    edi,0x105c13c4
    bc36:	je     bc67 <zygisk_module_entry@@Base+0xe7>
    bc38:	cmp    edi,0x140513f2
    bc3e:	jne    bc00 <zygisk_module_entry@@Base+0x80>
    bc40:	mov    BYTE PTR [rcx],0x0
    bc43:	mov    QWORD PTR [rsp],rsi
    bc47:	mov    edi,0xab257ca3
    bc4c:	mov    rdx,r10
    bc4f:	jmp    bc00 <zygisk_module_entry@@Base+0x80>
    bc51:	mov    BYTE PTR [rdx],0x0
    bc54:	add    rdx,0x1
    bc58:	cmp    rdx,QWORD PTR [rsp]
    bc5c:	mov    edi,0xab257ca3
    bc61:	cmove  edi,r8d
    bc65:	jmp    bc00 <zygisk_module_entry@@Base+0x80>
    bc67:	mov    QWORD PTR [rbx+0x218],0x0
    bc72:	mov    QWORD PTR [rsp],rbx
    bc76:	mov    rbx,QWORD PTR [r15+0x8]
    bc7a:	mov    edi,0x30
    bc7f:	call   1c1a0 <malloc@plt>
    bc84:	mov    rcx,QWORD PTR [rsp]
    bc88:	mov    QWORD PTR [rax],0x2
    bc8f:	mov    QWORD PTR [rax+0x8],rcx
    bc93:	lea    rcx,[rip+0xb6]        # bd50 <zygisk_module_entry@@Base+0x1d0>
    bc9a:	mov    QWORD PTR [rax+0x10],rcx
    bc9e:	lea    rcx,[rip+0xbb]        # bd60 <zygisk_module_entry@@Base+0x1e0>
    bca5:	mov    QWORD PTR [rax+0x18],rcx
    bca9:	lea    rcx,[rip+0xc0]        # bd70 <zygisk_module_entry@@Base+0x1f0>
    bcb0:	mov    QWORD PTR [rax+0x20],rcx
    bcb4:	lea    rcx,[rip+0xc5]        # bd80 <zygisk_module_entry@@Base+0x200>
    bcbb:	mov    QWORD PTR [rax+0x28],rcx
    bcbf:	mov    rdi,r15
    bcc2:	mov    rsi,rax
    bcc5:	call   rbx
    bcc7:	mov    BYTE PTR [rsp+0x8],al
    bccb:	mov    eax,0xb02a6191
    bcd0:	mov    ebx,0xc8605271
    bcd5:	jmp    bd00 <zygisk_module_entry@@Base+0x180>
    bcd7:	mov    edi,0x8
    bcdc:	call   1c1a0 <malloc@plt>
    bce1:	mov    QWORD PTR [rax],r15
    bce4:	mov    rcx,QWORD PTR [rsp]
    bce8:	mov    rcx,QWORD PTR [rcx]
    bceb:	mov    rdi,QWORD PTR [rsp]
    bcef:	mov    rsi,rax
    bcf2:	mov    rdx,r14
    bcf5:	call   QWORD PTR [rcx]
    bcf7:	mov    eax,0x16a808c3
    bcfc:	nop    DWORD PTR [rax+0x0]
    bd00:	cmp    eax,0xc8605270
    bd05:	jle    bd20 <zygisk_module_entry@@Base+0x1a0>
    bd07:	cmp    eax,0xc8605271
    bd0c:	je     bcd7 <zygisk_module_entry@@Base+0x157>
    bd0e:	cmp    eax,0x16a808c3
    bd13:	jne    bd00 <zygisk_module_entry@@Base+0x180>
    bd15:	jmp    bd3d <zygisk_module_entry@@Base+0x1bd>
    bd17:	nop    WORD PTR [rax+rax*1+0x0]
    bd20:	cmp    eax,0x90a612ea
    bd25:	je     bcf7 <zygisk_module_entry@@Base+0x177>
    bd27:	cmp    eax,0xb02a6191
    bd2c:	jne    bd00 <zygisk_module_entry@@Base+0x180>
    bd2e:	cmp    BYTE PTR [rsp+0x8],0x0
    bd33:	mov    eax,0x90a612ea
    bd38:	cmovne eax,ebx
    bd3b:	jmp    bd00 <zygisk_module_entry@@Base+0x180>
    bd3d:	add    rsp,0x10
    bd41:	pop    rbx
    bd42:	pop    r14
    bd44:	pop    r15
    bd46:	ret
    bd47:	int3
    bd48:	int3
    bd49:	int3
    bd4a:	int3
    bd4b:	int3
    bd4c:	int3
    bd4d:	int3
    bd4e:	int3
    bd4f:	int3
    bd50:	mov    rax,QWORD PTR [rdi]
    bd53:	mov    rax,QWORD PTR [rax+0x8]
    bd57:	jmp    rax
    bd59:	int3
    bd5a:	int3
    bd5b:	int3
    bd5c:	int3
    bd5d:	int3
    bd5e:	int3
    bd5f:	int3
    bd60:	mov    rax,QWORD PTR [rdi]
    bd63:	mov    rax,QWORD PTR [rax+0x10]
    bd67:	jmp    rax
    bd69:	int3
    bd6a:	int3
    bd6b:	int3
    bd6c:	int3
    bd6d:	int3
    bd6e:	int3
    bd6f:	int3
    bd70:	mov    rax,QWORD PTR [rdi]
    bd73:	mov    rax,QWORD PTR [rax+0x18]
    bd77:	jmp    rax
    bd79:	int3
    bd7a:	int3
    bd7b:	int3
    bd7c:	int3
    bd7d:	int3
    bd7e:	int3
    bd7f:	int3
    bd80:	mov    rax,QWORD PTR [rdi]
    bd83:	mov    rax,QWORD PTR [rax+0x20]
    bd87:	jmp    rax
    bd89:	int3
    bd8a:	int3
    bd8b:	int3
    bd8c:	int3
    bd8d:	int3
    bd8e:	int3
    bd8f:	int3
    bd90:	mov    QWORD PTR [rdi+0x8],rsi
    bd94:	mov    QWORD PTR [rdi+0x10],rdx
    bd98:	ret
    bd99:	int3
    bd9a:	int3
    bd9b:	int3
    bd9c:	int3
    bd9d:	int3
    bd9e:	int3
    bd9f:	int3
    bda0:	push   rbp
    bda1:	push   r15
    bda3:	push   r14
    bda5:	push   r13
    bda7:	push   r12
    bda9:	push   rbx
    bdaa:	sub    rsp,0xc8
    bdb1:	mov    rbp,rdi
    bdb4:	mov    rax,QWORD PTR [rdi+0x8]
    bdb8:	mov    rax,QWORD PTR [rax]
    bdbb:	mov    QWORD PTR [rsp+0x58],rax
    bdc0:	mov    rax,QWORD PTR [rsp+0x58]
    bdc5:	mov    rax,QWORD PTR [rax+0x30]
    bdc9:	mov    QWORD PTR [rsp+0x28],rax
    bdce:	cmp    QWORD PTR [rsp+0x28],0x0
    bdd4:	setne  BYTE PTR [rsp+0x8]
    bdd9:	mov    r14,rsi
    bddc:	mov    ecx,0x4ce5edd9
    bde1:	mov    ebx,0x854390a6
    bde6:	cs nop WORD PTR [rax+rax*1+0x0]
    bdf0:	cmp    ecx,0x854390a6
    bdf6:	je     be1c <zygisk_module_entry@@Base+0x29c>
    bdf8:	cmp    ecx,0xa38504ac
    bdfe:	je     be32 <zygisk_module_entry@@Base+0x2b2>
    be00:	cmp    ecx,0x4ce5edd9
    be06:	jne    bdf0 <zygisk_module_entry@@Base+0x270>
    be08:	cmp    BYTE PTR [rsp+0x8],0x0
    be0d:	mov    ecx,0xa38504ac
    be12:	cmovne ecx,ebx
    be15:	mov    eax,0xffffffff
    be1a:	jmp    bdf0 <zygisk_module_entry@@Base+0x270>
    be1c:	mov    rax,QWORD PTR [rsp+0x58]
    be21:	mov    rdi,QWORD PTR [rax]
    be24:	mov    rax,QWORD PTR [rsp+0x28]
    be29:	call   rax
    be2b:	mov    ecx,0xa38504ac
    be30:	jmp    bdf0 <zygisk_module_entry@@Base+0x270>
    be32:	mov    DWORD PTR [rsp+0x48],eax
    be36:	cmp    eax,0xffffffff
    be39:	sete   BYTE PTR [rsp+0x28]
    be3e:	mov    eax,0xc1bfdad3
    be43:	lea    r12,[rip+0x135a6]        # 1f3f0 <dlopen@plt+0x2de0>
    be4a:	lea    r15,[rip+0x1350f]        # 1f360 <dlopen@plt+0x2d50>
    be51:	mov    ebx,0x71acf4c
    be56:	cs nop WORD PTR [rax+rax*1+0x0]
    be60:	cmp    eax,0xb893c554
    be65:	je     be9d <zygisk_module_entry@@Base+0x31d>
    be67:	cmp    eax,0x71acf4c
    be6c:	je     be84 <zygisk_module_entry@@Base+0x304>
    be6e:	cmp    eax,0xc1bfdad3
    be73:	jne    be60 <zygisk_module_entry@@Base+0x2e0>
    be75:	cmp    BYTE PTR [rsp+0x28],0x0
    be7a:	mov    eax,0xb893c554
    be7f:	cmovne eax,ebx
    be82:	jmp    be60 <zygisk_module_entry@@Base+0x2e0>
    be84:	mov    edi,0x6
    be89:	mov    rsi,r12
    be8c:	mov    rdx,r15
    be8f:	xor    eax,eax
    be91:	call   1c180 <__android_log_print@plt>
    be96:	mov    eax,0xb893c554
    be9b:	jmp    be60 <zygisk_module_entry@@Base+0x2e0>
    be9d:	lea    rbx,[rsp+0x48]
    bea2:	mov    rdi,rbx
    bea5:	call   f430 <zygisk_module_entry@@Base+0x38b0>
    beaa:	mov    QWORD PTR [rbp+0x218],rax
    beb1:	mov    rax,QWORD PTR [r14]
    beb4:	mov    r15d,DWORD PTR [rax]
    beb7:	mov    QWORD PTR [rsp+0x58],rbx
    bebc:	mov    rax,QWORD PTR [rsp+0x58]
    bec1:	mov    eax,DWORD PTR [rax]
    bec3:	mov    DWORD PTR [rsp+0x18],eax
    bec7:	mov    eax,DWORD PTR [rsp+0x18]
    becb:	cmp    eax,0xffffffff
    bece:	sete   BYTE PTR [rsp+0x50]
    bed3:	mov    eax,0x42ff964d
    bed8:	mov    r13d,0xbcd83cc2
    bede:	xchg   ax,ax
    bee0:	cmp    eax,0xde89d915
    bee5:	jg     bf00 <zygisk_module_entry@@Base+0x380>
    bee7:	cmp    eax,0x9a39632b
    beec:	je     bf26 <zygisk_module_entry@@Base+0x3a6>
    beee:	cmp    eax,0xa4f99e2f
    bef3:	jne    bee0 <zygisk_module_entry@@Base+0x360>
    bef5:	mov    eax,0xde89d916
    befa:	xor    r12d,r12d
    befd:	jmp    bee0 <zygisk_module_entry@@Base+0x360>
    beff:	nop
    bf00:	cmp    eax,0xde89d916
    bf05:	je     c08a <zygisk_module_entry@@Base+0x50a>
    bf0b:	cmp    eax,0x42ff964d
    bf10:	jne    bee0 <zygisk_module_entry@@Base+0x360>
    bf12:	cmp    BYTE PTR [rsp+0x50],0x0
    bf17:	mov    eax,0x9a39632b
    bf1c:	mov    ecx,0xa4f99e2f
    bf21:	cmovne eax,ecx
    bf24:	jmp    bee0 <zygisk_module_entry@@Base+0x360>
    bf26:	mov    ebx,DWORD PTR [rsp+0x18]
    bf2a:	mov    DWORD PTR [rsp+0x28],0x2
    bf32:	test   ebx,ebx
    bf34:	sets   BYTE PTR [rsp+0x8]
    bf39:	mov    eax,0x4635061
    bf3e:	xchg   ax,ax
    bf40:	cmp    eax,0x91342d06
    bf45:	je     bf65 <zygisk_module_entry@@Base+0x3e5>
    bf47:	cmp    eax,0xbcd83cc2
    bf4c:	je     bf7d <zygisk_module_entry@@Base+0x3fd>
    bf4e:	cmp    eax,0x4635061
    bf53:	jne    bf40 <zygisk_module_entry@@Base+0x3c0>
    bf55:	cmp    BYTE PTR [rsp+0x8],0x0
    bf5a:	mov    eax,0x91342d06
    bf5f:	cmovne eax,r13d
    bf63:	jmp    bf40 <zygisk_module_entry@@Base+0x3c0>
    bf65:	mov    edx,0x4
    bf6a:	mov    edi,ebx
    bf6c:	lea    rsi,[rsp+0x28]
    bf71:	call   102e0 <decrypt.9964d1f98681760d@@Base+0x570>
    bf76:	mov    eax,0xbcd83cc2
    bf7b:	jmp    bf40 <zygisk_module_entry@@Base+0x3c0>
    bf7d:	mov    rax,QWORD PTR [rsp+0x58]
    bf82:	mov    ebx,DWORD PTR [rax]
    bf84:	mov    DWORD PTR [rsp+0x28],r15d
    bf89:	test   ebx,ebx
    bf8b:	sets   BYTE PTR [rsp+0x8]
    bf90:	mov    eax,0x4635061
    bf95:	cs nop WORD PTR [rax+rax*1+0x0]
    bf9f:	nop
    bfa0:	cmp    eax,0x91342d06
    bfa5:	je     bfc5 <zygisk_module_entry@@Base+0x445>
    bfa7:	cmp    eax,0xbcd83cc2
    bfac:	je     bfdd <zygisk_module_entry@@Base+0x45d>
    bfae:	cmp    eax,0x4635061
    bfb3:	jne    bfa0 <zygisk_module_entry@@Base+0x420>
    bfb5:	cmp    BYTE PTR [rsp+0x8],0x0
    bfba:	mov    eax,0x91342d06
    bfbf:	cmovne eax,r13d
    bfc3:	jmp    bfa0 <zygisk_module_entry@@Base+0x420>
    bfc5:	mov    edx,0x4
    bfca:	mov    edi,ebx
    bfcc:	lea    rsi,[rsp+0x28]
    bfd1:	call   102e0 <decrypt.9964d1f98681760d@@Base+0x570>
    bfd6:	mov    eax,0xbcd83cc2
    bfdb:	jmp    bfa0 <zygisk_module_entry@@Base+0x420>
    bfdd:	mov    rax,QWORD PTR [rsp+0x58]
    bfe2:	mov    edi,DWORD PTR [rax]
    bfe4:	lea    rax,[rsp+0x8]
    bfe9:	mov    QWORD PTR [rsp+0x28],rax
    bfee:	mov    rax,QWORD PTR [rsp+0x28]
    bff3:	mov    rsi,QWORD PTR [rsp+0x28]
    bff8:	mov    edx,0x4
    bffd:	call   10070 <decrypt.9964d1f98681760d@@Base+0x300>
    c002:	test   eax,eax
    c004:	setne  BYTE PTR [rsp+0x20]
    c009:	mov    edx,0x3b15a2b3
    c00e:	mov    eax,DWORD PTR [rsp+0x8]
    c012:	cs nop WORD PTR [rax+rax*1+0x0]
    c01c:	nop    DWORD PTR [rax+0x0]
    c020:	cmp    edx,0x402eae0e
    c026:	jg     c050 <zygisk_module_entry@@Base+0x4d0>
    c028:	cmp    edx,0x1e6be81d
    c02e:	je     c075 <zygisk_module_entry@@Base+0x4f5>
    c030:	cmp    edx,0x3b15a2b3
    c036:	jne    c020 <zygisk_module_entry@@Base+0x4a0>
    c038:	cmp    BYTE PTR [rsp+0x20],0x0
    c03d:	mov    edx,0x469f8c66
    c042:	mov    esi,0x402eae0f
    c047:	cmovne edx,esi
    c04a:	jmp    c020 <zygisk_module_entry@@Base+0x4a0>
    c04c:	nop    DWORD PTR [rax+0x0]
    c050:	cmp    edx,0x402eae0f
    c056:	je     c069 <zygisk_module_entry@@Base+0x4e9>
    c058:	cmp    edx,0x469f8c66
    c05e:	jne    c020 <zygisk_module_entry@@Base+0x4a0>
    c060:	mov    edx,0x1e6be81d
    c065:	mov    ecx,eax
    c067:	jmp    c020 <zygisk_module_entry@@Base+0x4a0>
    c069:	mov    edx,0x1e6be81d
    c06e:	mov    ecx,0xffffffff
    c073:	jmp    c020 <zygisk_module_entry@@Base+0x4a0>
    c075:	mov    rax,QWORD PTR [rsp+0x28]
    c07a:	test   ecx,ecx
    c07c:	setne  r12b
    c080:	mov    eax,0xde89d916
    c085:	jmp    bee0 <zygisk_module_entry@@Base+0x360>
    c08a:	mov    rbx,QWORD PTR [rbp+0x10]
    c08e:	mov    rax,QWORD PTR [r14+0x10]
    c092:	mov    QWORD PTR [rsp+0x80],rax
    c09a:	mov    rax,QWORD PTR [r14+0x30]
    c09e:	mov    r13,QWORD PTR [rax]
    c0a1:	mov    rax,QWORD PTR [r14+0x40]
    c0a5:	mov    r14,QWORD PTR [rax]
    c0a8:	lea    r15,[rbp+0x118]
    c0af:	add    rbp,0x18
    c0b3:	mov    rdi,rbx
    c0b6:	call   124f0 <decrypt.b4aadfab661ad7df@@Base+0x80>
    c0bb:	mov    QWORD PTR [rsp+0x88],0xffffffffffffffff
    c0c7:	mov    rcx,QWORD PTR [rsp+0x88]
    c0cf:	mov    edx,0x100
    c0d4:	mov    QWORD PTR [rsp+0xa8],r15
    c0dc:	mov    rdi,r15
    c0df:	xor    esi,esi
    c0e1:	call   1c3f0 <__memset_chk@plt>
    c0e6:	mov    QWORD PTR [rsp+0xb8],r13
    c0ee:	test   r13,r13
    c0f1:	setne  BYTE PTR [rsp+0x12]
    c0f6:	test   r12b,0x1
    c0fa:	mov    r12d,0x3704e2a8
    c100:	mov    eax,0x2005929a
    c105:	cmove  r12d,eax
    c109:	mov    QWORD PTR [rsp+0xb0],r14
    c111:	test   r14,r14
    c114:	mov    eax,0xb138b75b
    c119:	mov    ecx,0xba56b71d
    c11e:	cmove  ecx,eax
    c121:	mov    DWORD PTR [rsp+0x78],ecx
    c125:	mov    eax,0xd3ae709b
    c12a:	lea    r13,[rsp+0x7c]
    c12f:	mov    r14d,0xb67ea7b8
    c135:	mov    QWORD PTR [rsp+0x40],rcx
    c13a:	mov    QWORD PTR [rsp+0xa0],rbp
    c142:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c144:	mov    rax,QWORD PTR [rsp+0x18]
    c149:	mov    eax,0x2005929a
    c14e:	xchg   ax,ax
    c150:	mov    ecx,eax
    c152:	cmp    eax,0xcd5b2da6
    c157:	jle    c1b0 <zygisk_module_entry@@Base+0x630>
    c159:	cmp    ecx,0x3704e2a7
    c15f:	jg     c200 <zygisk_module_entry@@Base+0x680>
    c165:	cmp    ecx,0xfaab9687
    c16b:	jg     c29c <zygisk_module_entry@@Base+0x71c>
    c171:	mov    eax,r12d
    c174:	cmp    ecx,0xcd5b2da7
    c17a:	je     c150 <zygisk_module_entry@@Base+0x5d0>
    c17c:	cmp    ecx,0xd3ae709b
    c182:	je     c378 <zygisk_module_entry@@Base+0x7f8>
    c188:	mov    eax,ecx
    c18a:	cmp    ecx,0xe45ce697
    c190:	jne    c150 <zygisk_module_entry@@Base+0x5d0>
    c192:	mov    rax,QWORD PTR [rsp+0x40]
    c197:	add    eax,0x1
    c19a:	mov    QWORD PTR [rsp+0x40],rax
    c19f:	mov    eax,0x60f03f18
    c1a4:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c1a6:	cs nop WORD PTR [rax+rax*1+0x0]
    c1b0:	cmp    ecx,0xae0ec1a4
    c1b6:	jg     c240 <zygisk_module_entry@@Base+0x6c0>
    c1bc:	cmp    ecx,0xa77cee9a
    c1c2:	jle    c2c1 <zygisk_module_entry@@Base+0x741>
    c1c8:	cmp    ecx,0xa77cee9b
    c1ce:	je     c144 <zygisk_module_entry@@Base+0x5c4>
    c1d4:	cmp    ecx,0xa80e504f
    c1da:	je     c38f <zygisk_module_entry@@Base+0x80f>
    c1e0:	mov    eax,ecx
    c1e2:	cmp    ecx,0xabd3d6fb
    c1e8:	jne    c150 <zygisk_module_entry@@Base+0x5d0>
    c1ee:	mov    eax,0xae0ec1a5
    c1f3:	mov    r15b,0x1
    c1f6:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c1fb:	nop    DWORD PTR [rax+rax*1+0x0]
    c200:	cmp    ecx,0x60f03f17
    c206:	jle    c303 <zygisk_module_entry@@Base+0x783>
    c20c:	cmp    ecx,0x60f03f18
    c212:	je     c3a9 <zygisk_module_entry@@Base+0x829>
    c218:	cmp    ecx,0x76cfbae4
    c21e:	je     c3c4 <zygisk_module_entry@@Base+0x844>
    c224:	mov    eax,ecx
    c226:	cmp    ecx,0x7a7c1e69
    c22c:	jne    c150 <zygisk_module_entry@@Base+0x5d0>
    c232:	mov    BYTE PTR [rbp+0x0],0x0
    c236:	mov    eax,0xb67ea7b8
    c23b:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c240:	cmp    ecx,0xb67ea7b7
    c246:	jle    c344 <zygisk_module_entry@@Base+0x7c4>
    c24c:	cmp    ecx,0xb67ea7b8
    c252:	je     c3e7 <zygisk_module_entry@@Base+0x867>
    c258:	cmp    ecx,0xba56b71d
    c25e:	je     c45c <zygisk_module_entry@@Base+0x8dc>
    c264:	mov    eax,ecx
    c266:	cmp    ecx,0xc222b521
    c26c:	jne    c150 <zygisk_module_entry@@Base+0x5d0>
    c272:	mov    rdi,QWORD PTR [rsp+0x68]
    c277:	lea    rsi,[rip+0x13032]        # 1f2b0 <dlopen@plt+0x2ca0>
    c27e:	mov    rdx,r13
    c281:	mov    rcx,rbp
    c284:	xor    eax,eax
    c286:	call   1c2c0 <sscanf@plt>
    c28b:	cmp    eax,0x2
    c28e:	mov    eax,0x41dc8b79
    c293:	cmove  eax,r14d
    c297:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c29c:	cmp    ecx,0xfaab9688
    c2a2:	je     c4c3 <zygisk_module_entry@@Base+0x943>
    c2a8:	cmp    ecx,0x2ac45230
    c2ae:	jne    c6d1 <zygisk_module_entry@@Base+0xb51>
    c2b4:	mov    eax,0xae0ec1a5
    c2b9:	xor    r15d,r15d
    c2bc:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c2c1:	cmp    ecx,0x837869dd
    c2c7:	je     c569 <zygisk_module_entry@@Base+0x9e9>
    c2cd:	mov    eax,ecx
    c2cf:	cmp    ecx,0x9e04df55
    c2d5:	jne    c150 <zygisk_module_entry@@Base+0x5d0>
    c2db:	mov    rax,QWORD PTR [rsp+0x80]
    c2e3:	mov    rax,QWORD PTR [rax]
    c2e6:	mov    QWORD PTR [rsp+0x70],rax
    c2eb:	cmp    QWORD PTR [rsp+0x70],0x0
    c2f1:	mov    eax,0xcd5b2da7
    c2f6:	mov    ecx,0x2005929a
    c2fb:	cmove  eax,ecx
    c2fe:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c303:	cmp    ecx,0x3704e2a8
    c309:	je     c5cd <zygisk_module_entry@@Base+0xa4d>
    c30f:	mov    eax,ecx
    c311:	cmp    ecx,0x41dc8b79
    c317:	jne    c150 <zygisk_module_entry@@Base+0x5d0>
    c31d:	mov    rdi,QWORD PTR [rsp+0x68]
    c322:	lea    rsi,[rip+0x12f77]        # 1f2a0 <dlopen@plt+0x2c90>
    c329:	mov    rdx,rbp
    c32c:	xor    eax,eax
    c32e:	call   1c2c0 <sscanf@plt>
    c333:	cmp    eax,0x1
    c336:	mov    eax,0x7a7c1e69
    c33b:	cmove  eax,r14d
    c33f:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c344:	cmp    ecx,0xae0ec1a5
    c34a:	je     c623 <zygisk_module_entry@@Base+0xaa3>
    c350:	mov    eax,ecx
    c352:	cmp    ecx,0xb138b75b
    c358:	jne    c150 <zygisk_module_entry@@Base+0x5d0>
    c35e:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
    c363:	cmp    eax,0x1d
    c366:	mov    eax,0x2005929a
    c36b:	mov    ecx,0x9e04df55
    c370:	cmovg  eax,ecx
    c373:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c378:	cmp    BYTE PTR [rsp+0x12],0x0
    c37d:	mov    eax,0x837869dd
    c382:	mov    ecx,0xfaab9688
    c387:	cmovne eax,ecx
    c38a:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c38f:	mov    rax,QWORD PTR [rsp+0x50]
    c394:	mov    rcx,QWORD PTR [rsp+0x80]
    c39c:	mov    QWORD PTR [rcx],rax
    c39f:	mov    eax,0xa77cee9b
    c3a4:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c3a9:	mov    rax,QWORD PTR [rsp+0x40]
    c3ae:	cmp    eax,DWORD PTR [rsp+0x14]
    c3b2:	mov    eax,0x2ac45230
    c3b7:	mov    ecx,0x76cfbae4
    c3bc:	cmovl  eax,ecx
    c3bf:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c3c4:	movsxd rax,DWORD PTR [rsp+0x40]
    c3c9:	mov    rcx,QWORD PTR [rsp+0x20]
    c3ce:	cmp    DWORD PTR [rcx+rax*4],0x436
    c3d5:	mov    eax,0xe45ce697
    c3da:	mov    ecx,0xabd3d6fb
    c3df:	cmove  eax,ecx
    c3e2:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c3e7:	mov    rax,QWORD PTR [rsp+0x98]
    c3ef:	mov    rax,QWORD PTR [rsp+0x68]
    c3f4:	mov    QWORD PTR [rsp+0x28],rax
    c3f9:	cmp    QWORD PTR [rsp+0x28],0x0
    c3ff:	setne  BYTE PTR [rsp+0x8]
    c404:	mov    eax,0x34559cc3
    c409:	nop    DWORD PTR [rax+0x0]
    c410:	cmp    eax,0x166d64cb
    c415:	je     c6a7 <zygisk_module_entry@@Base+0xb27>
    c41b:	cmp    eax,0x50ad0610
    c420:	je     c43d <zygisk_module_entry@@Base+0x8bd>
    c422:	cmp    eax,0x34559cc3
    c427:	jne    c410 <zygisk_module_entry@@Base+0x890>
    c429:	cmp    BYTE PTR [rsp+0x8],0x0
    c42e:	mov    eax,0x166d64cb
    c433:	mov    ecx,0x50ad0610
    c438:	cmovne eax,ecx
    c43b:	jmp    c410 <zygisk_module_entry@@Base+0x890>
    c43d:	mov    rdi,QWORD PTR [rsp+0x58]
    c442:	mov    rsi,QWORD PTR [rsp+0x60]
    c447:	mov    rdx,QWORD PTR [rsp+0x28]
    c44c:	mov    rax,QWORD PTR [rdi]
    c44f:	call   QWORD PTR [rax+0x550]
    c455:	mov    eax,0x166d64cb
    c45a:	jmp    c410 <zygisk_module_entry@@Base+0x890>
    c45c:	lea    rdi,[rsp+0x58]
    c461:	mov    QWORD PTR [rsp+0x90],rdi
    c469:	mov    rax,QWORD PTR [rsp+0x90]
    c471:	mov    rsi,rbx
    c474:	mov    rdx,QWORD PTR [rsp+0xb0]
    c47c:	call   ab80 <decrypt.ede4d84b1e2999a4@@Base+0x60>
    c481:	mov    QWORD PTR [rsp+0x98],r13
    c489:	mov    rax,QWORD PTR [rsp+0x98]
    c491:	mov    DWORD PTR [rsp+0x7c],0x0
    c499:	mov    rdi,QWORD PTR [rsp+0x68]
    c49e:	lea    rsi,[rip+0x12e2b]        # 1f2d0 <dlopen@plt+0x2cc0>
    c4a5:	mov    rdx,r13
    c4a8:	mov    rcx,rbp
    c4ab:	xor    eax,eax
    c4ad:	call   1c2c0 <sscanf@plt>
    c4b2:	cmp    eax,0x2
    c4b5:	mov    eax,0xc222b521
    c4ba:	cmove  eax,r14d
    c4be:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c4c3:	lea    rdi,[rsp+0x28]
    c4c8:	mov    rsi,rbx
    c4cb:	mov    rdx,QWORD PTR [rsp+0xb8]
    c4d3:	call   ab80 <decrypt.ede4d84b1e2999a4@@Base+0x60>
    c4d8:	mov    rbp,QWORD PTR [rsp+0x38]
    c4dd:	mov    rsi,QWORD PTR [rsp+0x88]
    c4e5:	mov    rdi,QWORD PTR [rsp+0xa8]
    c4ed:	mov    rcx,rbp
    c4f0:	xor    eax,eax
    c4f2:	call   ad70 <decrypt.ede4d84b1e2999a4@@Base+0x250>
    c4f7:	mov    QWORD PTR [rsp+0x8],rbp
    c4fc:	cmp    QWORD PTR [rsp+0x8],0x0
    c502:	setne  BYTE PTR [rsp+0x13]
    c507:	mov    rbp,QWORD PTR [rsp+0x28]
    c50c:	mov    r14,QWORD PTR [rsp+0x30]
    c511:	mov    eax,0x34559cc3
    c516:	cs nop WORD PTR [rax+rax*1+0x0]
    c520:	cmp    eax,0x166d64cb
    c525:	je     c6b9 <zygisk_module_entry@@Base+0xb39>
    c52b:	cmp    eax,0x50ad0610
    c530:	je     c54d <zygisk_module_entry@@Base+0x9cd>
    c532:	cmp    eax,0x34559cc3
    c537:	jne    c520 <zygisk_module_entry@@Base+0x9a0>
    c539:	cmp    BYTE PTR [rsp+0x13],0x0
    c53e:	mov    eax,0x166d64cb
    c543:	mov    ecx,0x50ad0610
    c548:	cmovne eax,ecx
    c54b:	jmp    c520 <zygisk_module_entry@@Base+0x9a0>
    c54d:	mov    rdx,QWORD PTR [rsp+0x8]
    c552:	mov    rax,QWORD PTR [rbp+0x0]
    c556:	mov    rdi,rbp
    c559:	mov    rsi,r14
    c55c:	call   QWORD PTR [rax+0x550]
    c562:	mov    eax,0x166d64cb
    c567:	jmp    c520 <zygisk_module_entry@@Base+0x9a0>
    c569:	xorps  xmm0,xmm0
    c56c:	movups XMMWORD PTR [rbp+0xf0],xmm0
    c573:	movups XMMWORD PTR [rbp+0xe0],xmm0
    c57a:	movups XMMWORD PTR [rbp+0xd0],xmm0
    c581:	movups XMMWORD PTR [rbp+0xc0],xmm0
    c588:	movups XMMWORD PTR [rbp+0xb0],xmm0
    c58f:	movups XMMWORD PTR [rbp+0xa0],xmm0
    c596:	movups XMMWORD PTR [rbp+0x90],xmm0
    c59d:	movups XMMWORD PTR [rbp+0x80],xmm0
    c5a4:	movups XMMWORD PTR [rbp+0x70],xmm0
    c5a8:	movups XMMWORD PTR [rbp+0x60],xmm0
    c5ac:	movups XMMWORD PTR [rbp+0x50],xmm0
    c5b0:	movups XMMWORD PTR [rbp+0x40],xmm0
    c5b4:	movups XMMWORD PTR [rbp+0x30],xmm0
    c5b8:	movups XMMWORD PTR [rbp+0x20],xmm0
    c5bc:	movups XMMWORD PTR [rbp+0x10],xmm0
    c5c0:	movups XMMWORD PTR [rbp+0x0],xmm0
    c5c4:	mov    eax,DWORD PTR [rsp+0x78]
    c5c8:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c5cd:	mov    rsi,QWORD PTR [rsp+0x70]
    c5d2:	mov    rax,QWORD PTR [rbx]
    c5d5:	mov    rdi,rbx
    c5d8:	call   QWORD PTR [rax+0x558]
    c5de:	mov    DWORD PTR [rsp+0x14],eax
    c5e2:	mov    esi,DWORD PTR [rsp+0x14]
    c5e6:	add    esi,0x1
    c5e9:	mov    rax,QWORD PTR [rbx]
    c5ec:	mov    rdi,rbx
    c5ef:	call   QWORD PTR [rax+0x598]
    c5f5:	mov    QWORD PTR [rsp+0x50],rax
    c5fa:	mov    rsi,QWORD PTR [rsp+0x70]
    c5ff:	mov    rax,QWORD PTR [rbx]
    c602:	xor    ecx,ecx
    c604:	mov    QWORD PTR [rsp+0x40],rcx
    c609:	mov    rdi,rbx
    c60c:	xor    edx,edx
    c60e:	call   QWORD PTR [rax+0x5d8]
    c614:	mov    QWORD PTR [rsp+0x20],rax
    c619:	mov    eax,0x60f03f18
    c61e:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c623:	mov    ecx,DWORD PTR [rsp+0x14]
    c627:	mov    rsi,QWORD PTR [rsp+0x50]
    c62c:	mov    r8,QWORD PTR [rsp+0x20]
    c631:	mov    rax,QWORD PTR [rbx]
    c634:	mov    rdi,rbx
    c637:	xor    edx,edx
    c639:	call   QWORD PTR [rax+0x698]
    c63f:	mov    rsi,QWORD PTR [rsp+0x70]
    c644:	mov    rdx,QWORD PTR [rsp+0x20]
    c649:	mov    rax,QWORD PTR [rbx]
    c64c:	mov    rdi,rbx
    c64f:	mov    ecx,0x2
    c654:	call   QWORD PTR [rax+0x618]
    c65a:	lea    r8,[rsp+0xc4]
    c662:	mov    QWORD PTR [rsp+0x18],r8
    c667:	mov    rax,QWORD PTR [rsp+0x18]
    c66c:	mov    rax,QWORD PTR [rsp+0x18]
    c671:	mov    DWORD PTR [rax],0x436
    c677:	mov    edx,DWORD PTR [rsp+0x14]
    c67b:	mov    rsi,QWORD PTR [rsp+0x50]
    c680:	mov    rax,QWORD PTR [rbx]
    c683:	mov    rdi,rbx
    c686:	mov    ecx,0x1
    c68b:	call   QWORD PTR [rax+0x698]
    c691:	test   r15b,0x1
    c695:	mov    eax,0xa77cee9b
    c69a:	mov    ecx,0xa80e504f
    c69f:	cmove  eax,ecx
    c6a2:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c6a7:	mov    rax,QWORD PTR [rsp+0x90]
    c6af:	mov    eax,0xb138b75b
    c6b4:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c6b9:	mov    eax,0x837869dd
    c6be:	mov    r14d,0xb67ea7b8
    c6c4:	mov    rbp,QWORD PTR [rsp+0xa0]
    c6cc:	jmp    c150 <zygisk_module_entry@@Base+0x5d0>
    c6d1:	mov    eax,ecx
    c6d3:	cmp    ecx,0x2005929a
    c6d9:	jne    c150 <zygisk_module_entry@@Base+0x5d0>
    c6df:	lea    rax,[rsp+0x48]
    c6e4:	mov    QWORD PTR [rsp+0x28],rax
    c6e9:	mov    rax,QWORD PTR [rsp+0x28]
    c6ee:	mov    eax,DWORD PTR [rax]
    c6f0:	mov    DWORD PTR [rsp+0x8],eax
    c6f4:	mov    eax,DWORD PTR [rsp+0x8]
    c6f8:	cmp    eax,0xffffffff
    c6fb:	setne  BYTE PTR [rsp+0x20]
    c700:	mov    eax,0x2cc0503a
    c705:	lea    r14,[rsp+0x58]
    c70a:	mov    r15d,0xbcd83cc2
    c710:	mov    ebx,0xdbeabcc6
    c715:	cs nop WORD PTR [rax+rax*1+0x0]
    c71f:	nop
    c720:	cmp    eax,0xdbeabcc6
    c725:	je     c748 <zygisk_module_entry@@Base+0xbc8>
    c727:	cmp    eax,0x249d539a
    c72c:	je     c7b1 <zygisk_module_entry@@Base+0xc31>
    c732:	cmp    eax,0x2cc0503a
    c737:	jne    c720 <zygisk_module_entry@@Base+0xba0>
    c739:	cmp    BYTE PTR [rsp+0x20],0x0
    c73e:	mov    eax,0x249d539a
    c743:	cmovne eax,ebx
    c746:	jmp    c720 <zygisk_module_entry@@Base+0xba0>
    c748:	mov    ebp,DWORD PTR [rsp+0x8]
    c74c:	mov    DWORD PTR [rsp+0x58],0x0
    c754:	test   ebp,ebp
    c756:	sets   BYTE PTR [rsp+0x18]
    c75b:	mov    eax,0x4635061
    c760:	cmp    eax,0x91342d06
    c765:	je     c785 <zygisk_module_entry@@Base+0xc05>
    c767:	cmp    eax,0xbcd83cc2
    c76c:	je     c79b <zygisk_module_entry@@Base+0xc1b>
    c76e:	cmp    eax,0x4635061
    c773:	jne    c760 <zygisk_module_entry@@Base+0xbe0>
    c775:	cmp    BYTE PTR [rsp+0x18],0x0
    c77a:	mov    eax,0x91342d06
    c77f:	cmovne eax,r15d
    c783:	jmp    c760 <zygisk_module_entry@@Base+0xbe0>
    c785:	mov    edx,0x4
    c78a:	mov    edi,ebp
    c78c:	mov    rsi,r14
    c78f:	call   102e0 <decrypt.9964d1f98681760d@@Base+0x570>
    c794:	mov    eax,0xbcd83cc2
    c799:	jmp    c760 <zygisk_module_entry@@Base+0xbe0>
    c79b:	mov    rax,QWORD PTR [rsp+0x28]
    c7a0:	mov    edi,DWORD PTR [rax]
    c7a2:	call   1c370 <close@plt>
    c7a7:	mov    eax,0x249d539a
    c7ac:	jmp    c720 <zygisk_module_entry@@Base+0xba0>
    c7b1:	add    rsp,0xc8
    c7b8:	pop    rbx
    c7b9:	pop    r12
    c7bb:	pop    r13
    c7bd:	pop    r14
    c7bf:	pop    r15
    c7c1:	pop    rbp
    c7c2:	ret
    c7c3:	int3
    c7c4:	int3
    c7c5:	int3
    c7c6:	int3
    c7c7:	int3
    c7c8:	int3
    c7c9:	int3
    c7ca:	int3
    c7cb:	int3
    c7cc:	int3
    c7cd:	int3
    c7ce:	int3
    c7cf:	int3
    c7d0:	push   rbp
    c7d1:	push   r15
    c7d3:	push   r14
    c7d5:	push   r13
    c7d7:	push   r12
    c7d9:	push   rbx
    c7da:	sub    rsp,0x148
    c7e1:	mov    r15,QWORD PTR [rdi+0x10]
    c7e5:	mov    rax,QWORD PTR [rdi+0x218]
    c7ec:	mov    QWORD PTR [rsp+0x50],rax
    c7f1:	mov    rax,QWORD PTR [rsi]
    c7f4:	mov    rcx,QWORD PTR [rsi+0x20]
    c7f8:	movsxd rax,DWORD PTR [rax]
    c7fb:	mov    rdx,QWORD PTR [rsi+0x48]
    c7ff:	cmp    DWORD PTR [rcx],0x0
    c802:	mov    ecx,0x5590f861
    c807:	mov    esi,0x39d3858c
    c80c:	cmove  esi,ecx
    c80f:	mov    DWORD PTR [rsp+0xb0],esi
    c816:	mov    QWORD PTR [rsp+0xf8],rdx
    c81e:	test   rdx,rdx
    c821:	setne  BYTE PTR [rsp+0x3f]
    c826:	lea    rcx,[rdi+0x118]
    c82d:	mov    QWORD PTR [rsp+0xf0],rcx
    c835:	mov    QWORD PTR [rsp+0xe0],rdi
    c83d:	lea    rcx,[rdi+0x18]
    c841:	mov    QWORD PTR [rsp+0xa0],rcx
    c849:	imul   rcx,rax,0x14f8b589
    c850:	mov    rax,rcx
    c853:	sar    rax,0x2d
    c857:	shr    rcx,0x3f
    c85b:	add    ecx,eax
    c85d:	mov    QWORD PTR [rsp+0xe8],rcx
    c865:	mov    eax,0x2bef54f9
    c86a:	lea    r12,[rip+0x1401f]        # 20890 <dlopen@plt+0x4280>
    c871:	lea    rbp,[rip+0x13738]        # 1ffb0 <dlopen@plt+0x39a0>
    c878:	mov    DWORD PTR [rsp+0x4c],ecx
    c87c:	mov    DWORD PTR [rsp+0x74],ecx
    c880:	mov    DWORD PTR [rsp+0x70],ecx
    c884:	mov    DWORD PTR [rsp+0x8c],ecx
    c88b:	mov    DWORD PTR [rsp+0x5c],ecx
    c88f:	mov    DWORD PTR [rsp+0x58],ecx
    c893:	mov    DWORD PTR [rsp+0x88],ecx
    c89a:	mov    DWORD PTR [rsp+0x84],ecx
    c8a1:	mov    DWORD PTR [rsp+0x80],ecx
    c8a8:	mov    DWORD PTR [rsp+0x7c],ecx
    c8ac:	mov    DWORD PTR [rsp+0x78],ecx
    c8b0:	mov    DWORD PTR [rsp+0x34],ecx
    c8b4:	mov    DWORD PTR [rsp+0x30],ecx
    c8b8:	mov    DWORD PTR [rsp+0x2c],ecx
    c8bc:	mov    DWORD PTR [rsp+0x28],ecx
    c8c0:	mov    DWORD PTR [rsp+0x24],ecx
    c8c4:	mov    DWORD PTR [rsp+0x20],ecx
    c8c8:	mov    DWORD PTR [rsp+0x90],ecx
    c8cf:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    c8d1:	mov    eax,DWORD PTR [rsp+0x4c]
    c8d5:	and    al,0x1
    c8d7:	mov    BYTE PTR [rsp+0x15],al
    c8db:	mov    eax,0xa714e373
    c8e0:	mov    ecx,eax
    c8e2:	cmp    eax,0x714b20a
    c8e7:	jle    c980 <zygisk_module_entry@@Base+0xe00>
    c8ed:	cmp    ecx,0x431d3a5b
    c8f3:	jle    ca00 <zygisk_module_entry@@Base+0xe80>
    c8f9:	cmp    ecx,0x5be4eaf3
    c8ff:	jle    cace <zygisk_module_entry@@Base+0xf4e>
    c905:	cmp    ecx,0x715c7148
    c90b:	jg     cc62 <zygisk_module_entry@@Base+0x10e2>
    c911:	cmp    ecx,0x5be4eaf4
    c917:	je     ceed <zygisk_module_entry@@Base+0x136d>
    c91d:	cmp    ecx,0x5dcd4731
    c923:	je     cf61 <zygisk_module_entry@@Base+0x13e1>
    c929:	mov    eax,ecx
    c92b:	cmp    ecx,0x683ac665
    c931:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    c933:	add    DWORD PTR [rsp+0x94],0x1
    c93b:	mov    eax,0xcfae29fe
    c940:	mov    cl,BYTE PTR [rsp+0x1b]
    c944:	mov    DWORD PTR [rsp+0x34],ecx
    c948:	mov    cl,BYTE PTR [rsp+0x1a]
    c94c:	mov    DWORD PTR [rsp+0x30],ecx
    c950:	mov    cl,BYTE PTR [rsp+0x19]
    c954:	mov    DWORD PTR [rsp+0x2c],ecx
    c958:	mov    cl,BYTE PTR [rsp+0x18]
    c95c:	mov    DWORD PTR [rsp+0x28],ecx
    c960:	mov    cl,BYTE PTR [rsp+0x17]
    c964:	mov    DWORD PTR [rsp+0x24],ecx
    c968:	mov    cl,BYTE PTR [rsp+0x16]
    c96c:	mov    DWORD PTR [rsp+0x20],ecx
    c970:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    c975:	cs nop WORD PTR [rax+rax*1+0x0]
    c97f:	nop
    c980:	cmp    ecx,0xa714e372
    c986:	jle    ca70 <zygisk_module_entry@@Base+0xef0>
    c98c:	cmp    ecx,0xe502a36d
    c992:	jg     cb0f <zygisk_module_entry@@Base+0xf8f>
    c998:	cmp    ecx,0xd2b3ad89
    c99e:	jle    ccb8 <zygisk_module_entry@@Base+0x1138>
    c9a4:	mov    eax,DWORD PTR [rsp+0xb0]
    c9ab:	cmp    ecx,0xd2b3ad8a
    c9b1:	je     c8e0 <zygisk_module_entry@@Base+0xd60>
    c9b7:	cmp    ecx,0xe1be2be7
    c9bd:	je     cf80 <zygisk_module_entry@@Base+0x1400>
    c9c3:	mov    eax,ecx
    c9c5:	cmp    ecx,0xe4cf2c76
    c9cb:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    c9d1:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
    c9d6:	cmp    eax,0x1d
    c9d9:	mov    eax,0xe502a36e
    c9de:	mov    ecx,0xe1be2be7
    c9e3:	cmovg  eax,ecx
    c9e6:	mov    ecx,DWORD PTR [rsp+0x78]
    c9ea:	mov    DWORD PTR [rsp+0x8c],ecx
    c9f1:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    c9f6:	cs nop WORD PTR [rax+rax*1+0x0]
    ca00:	cmp    ecx,0x1c1a4c47
    ca06:	jg     cba1 <zygisk_module_entry@@Base+0x1021>
    ca0c:	cmp    ecx,0xb24a676
    ca12:	jle    ccf0 <zygisk_module_entry@@Base+0x1170>
    ca18:	cmp    ecx,0xb24a677
    ca1e:	je     cf95 <zygisk_module_entry@@Base+0x1415>
    ca24:	cmp    ecx,0x12b26d9e
    ca2a:	je     cfc4 <zygisk_module_entry@@Base+0x1444>
    ca30:	mov    eax,ecx
    ca32:	cmp    ecx,0x17d7d94d
    ca38:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    ca3e:	mov    rdi,QWORD PTR [rsp+0x98]
    ca46:	lea    rsi,[rip+0x12813]        # 1f260 <dlopen@plt+0x2c50>
    ca4d:	call   1c300 <strcmp@plt>
    ca52:	test   eax,eax
    ca54:	mov    eax,0x8b4594cb
    ca59:	mov    ecx,0x8e86378e
    ca5e:	cmove  eax,ecx
    ca61:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    ca66:	cs nop WORD PTR [rax+rax*1+0x0]
    ca70:	cmp    ecx,0x8e86378d
    ca76:	jg     cbed <zygisk_module_entry@@Base+0x106d>
    ca7c:	cmp    ecx,0x8b4594ca
    ca82:	jle    cdd2 <zygisk_module_entry@@Base+0x1252>
    ca88:	cmp    ecx,0x8b4594cb
    ca8e:	je     d002 <zygisk_module_entry@@Base+0x1482>
    ca94:	cmp    ecx,0x8ce53184
    ca9a:	je     d02a <zygisk_module_entry@@Base+0x14aa>
    caa0:	mov    eax,ecx
    caa2:	cmp    ecx,0x8e799bc4
    caa8:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    caae:	cmp    BYTE PTR [rsp+0x1e],0x0
    cab3:	mov    eax,0x8c1cf85
    cab8:	mov    ecx,0x8f5d6dbf
    cabd:	cmovne eax,ecx
    cac0:	cmp    QWORD PTR [rsp+0x50],0x0
    cac6:	cmove  eax,ecx
    cac9:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    cace:	cmp    ecx,0x4c850c29
    cad4:	jle    ce03 <zygisk_module_entry@@Base+0x1283>
    cada:	cmp    ecx,0x4c850c2a
    cae0:	je     d03f <zygisk_module_entry@@Base+0x14bf>
    cae6:	cmp    ecx,0x4e3aefa3
    caec:	je     d051 <zygisk_module_entry@@Base+0x14d1>
    caf2:	mov    eax,ecx
    caf4:	cmp    ecx,0x5590f861
    cafa:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    cb00:	mov    eax,0xa714e373
    cb05:	mov    BYTE PTR [rsp+0x15],0x1
    cb0a:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    cb0f:	cmp    ecx,0xed28519f
    cb15:	jle    ce3f <zygisk_module_entry@@Base+0x12bf>
    cb1b:	cmp    ecx,0xed2851a0
    cb21:	je     d079 <zygisk_module_entry@@Base+0x14f9>
    cb27:	cmp    ecx,0xf562505c
    cb2d:	je     d7f9 <zygisk_module_entry@@Base+0x1c79>
    cb33:	mov    eax,ecx
    cb35:	cmp    ecx,0xf93315e4
    cb3b:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    cb41:	mov    rsi,QWORD PTR [rsp+0xa8]
    cb49:	mov    rax,QWORD PTR [r15]
    cb4c:	mov    rdi,r15
    cb4f:	call   QWORD PTR [rax+0x558]
    cb55:	mov    DWORD PTR [rsp+0xb4],eax
    cb5c:	mov    eax,0xcfae29fe
    cb61:	mov    DWORD PTR [rsp+0x94],0x0
    cb6c:	mov    DWORD PTR [rsp+0x34],0x0
    cb74:	mov    DWORD PTR [rsp+0x30],0x0
    cb7c:	mov    DWORD PTR [rsp+0x2c],0x0
    cb84:	mov    DWORD PTR [rsp+0x28],0x0
    cb8c:	mov    DWORD PTR [rsp+0x24],0x0
    cb94:	mov    DWORD PTR [rsp+0x20],0x0
    cb9c:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    cba1:	cmp    ecx,0x2d3f539c
    cba7:	jle    ce73 <zygisk_module_entry@@Base+0x12f3>
    cbad:	cmp    ecx,0x2d3f539d
    cbb3:	je     d875 <zygisk_module_entry@@Base+0x1cf5>
    cbb9:	cmp    ecx,0x35cf5661
    cbbf:	je     dde1 <zygisk_module_entry@@Base+0x2261>
    cbc5:	mov    eax,ecx
    cbc7:	cmp    ecx,0x39d3858c
    cbcd:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    cbd3:	test   BYTE PTR [rsp+0x90],0x1
    cbdb:	mov    eax,0x5be4eaf4
    cbe0:	mov    ecx,0x5590f861
    cbe5:	cmovne eax,ecx
    cbe8:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    cbed:	cmp    ecx,0x9fc5f47e
    cbf3:	jle    ceaf <zygisk_module_entry@@Base+0x132f>
    cbf9:	cmp    ecx,0x9fc5f47f
    cbff:	je     de00 <zygisk_module_entry@@Base+0x2280>
    cc05:	cmp    ecx,0xa030e915
    cc0b:	je     de14 <zygisk_module_entry@@Base+0x2294>
    cc11:	mov    eax,ecx
    cc13:	cmp    ecx,0xa488e5fc
    cc19:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    cc1f:	mov    eax,0xea1062e8
    cc24:	mov    ecx,DWORD PTR [rsp+0x34]
    cc28:	mov    DWORD PTR [rsp+0x58],ecx
    cc2c:	mov    ecx,DWORD PTR [rsp+0x30]
    cc30:	mov    DWORD PTR [rsp+0x88],ecx
    cc37:	mov    ecx,DWORD PTR [rsp+0x2c]
    cc3b:	mov    DWORD PTR [rsp+0x84],ecx
    cc42:	mov    ecx,DWORD PTR [rsp+0x28]
    cc46:	mov    DWORD PTR [rsp+0x80],ecx
    cc4d:	mov    ecx,DWORD PTR [rsp+0x24]
    cc51:	mov    DWORD PTR [rsp+0x7c],ecx
    cc55:	mov    ecx,DWORD PTR [rsp+0x20]
    cc59:	mov    DWORD PTR [rsp+0x78],ecx
    cc5d:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    cc62:	cmp    ecx,0x715c7149
    cc68:	je     de3c <zygisk_module_entry@@Base+0x22bc>
    cc6e:	cmp    ecx,0x795a86be
    cc74:	je     c8d1 <zygisk_module_entry@@Base+0xd51>
    cc7a:	mov    eax,ecx
    cc7c:	cmp    ecx,0x79836b0d
    cc82:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    cc88:	mov    rdi,QWORD PTR [rsp+0x98]
    cc90:	lea    rsi,[rip+0x12539]        # 1f1d0 <dlopen@plt+0x2bc0>
    cc97:	call   1c300 <strcmp@plt>
    cc9c:	test   eax,eax
    cc9e:	mov    eax,0xf562505c
    cca3:	mov    ecx,0xb24a677
    cca8:	cmove  eax,ecx
    ccab:	mov    ecx,DWORD PTR [rsp+0x34]
    ccaf:	mov    BYTE PTR [rsp+0x12],cl
    ccb3:	jmp    de0a <zygisk_module_entry@@Base+0x228a>
    ccb8:	cmp    ecx,0xb602df83
    ccbe:	je     de63 <zygisk_module_entry@@Base+0x22e3>
    ccc4:	cmp    ecx,0xcfae29fe
    ccca:	jne    e47e <zygisk_module_entry@@Base+0x28fe>
    ccd0:	mov    eax,DWORD PTR [rsp+0x94]
    ccd7:	cmp    eax,DWORD PTR [rsp+0xb4]
    ccde:	mov    eax,0xa488e5fc
    cce3:	mov    ecx,0x12b26d9e
    cce8:	cmovl  eax,ecx
    cceb:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    ccf0:	cmp    ecx,0x714b20b
    ccf6:	je     dec3 <zygisk_module_entry@@Base+0x2343>
    ccfc:	mov    eax,ecx
    ccfe:	cmp    ecx,0x8c1cf85
    cd04:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    cd0a:	mov    rax,QWORD PTR [rsp+0x50]
    cd0f:	mov    rax,QWORD PTR [rax+0x28]
    cd13:	mov    QWORD PTR [rsp+0x40],rax
    cd18:	cmp    QWORD PTR [rsp+0x40],0x0
    cd1e:	setne  BYTE PTR [rsp+0x68]
    cd23:	mov    eax,0x50f158ad
    cd28:	nop    DWORD PTR [rax+rax*1+0x0]
    cd30:	cmp    eax,0x2d4e5ca8
    cd35:	jle    cd60 <zygisk_module_entry@@Base+0x11e0>
    cd37:	cmp    eax,0x2d4e5ca9
    cd3c:	je     cd73 <zygisk_module_entry@@Base+0x11f3>
    cd3e:	cmp    eax,0x5b839a8b
    cd43:	je     cd8b <zygisk_module_entry@@Base+0x120b>
    cd45:	cmp    eax,0x50f158ad
    cd4a:	jne    cd30 <zygisk_module_entry@@Base+0x11b0>
    cd4c:	cmp    BYTE PTR [rsp+0x68],0x0
    cd51:	mov    eax,0x2ed1664
    cd56:	mov    ecx,0x2d4e5ca9
    cd5b:	cmovne eax,ecx
    cd5e:	jmp    cd30 <zygisk_module_entry@@Base+0x11b0>
    cd60:	cmp    eax,0x2ed1664
    cd65:	je     cda6 <zygisk_module_entry@@Base+0x1226>
    cd67:	cmp    eax,0x23513177
    cd6c:	jne    cd30 <zygisk_module_entry@@Base+0x11b0>
    cd6e:	jmp    dee2 <zygisk_module_entry@@Base+0x2362>
    cd73:	mov    rsi,QWORD PTR [rsp+0x40]
    cd78:	mov    rax,QWORD PTR [r15]
    cd7b:	mov    rdi,r15
    cd7e:	call   QWORD PTR [rax+0xb0]
    cd84:	mov    eax,0x2ed1664
    cd89:	jmp    cd30 <zygisk_module_entry@@Base+0x11b0>
    cd8b:	mov    rsi,QWORD PTR [rsp+0x100]
    cd93:	mov    rax,QWORD PTR [r15]
    cd96:	mov    rdi,r15
    cd99:	call   QWORD PTR [rax+0xb0]
    cd9f:	mov    eax,0x23513177
    cda4:	jmp    cd30 <zygisk_module_entry@@Base+0x11b0>
    cda6:	mov    rax,QWORD PTR [rsp+0x50]
    cdab:	mov    rax,QWORD PTR [rax+0x38]
    cdaf:	mov    QWORD PTR [rsp+0x100],rax
    cdb7:	cmp    QWORD PTR [rsp+0x100],0x0
    cdc0:	mov    eax,0x5b839a8b
    cdc5:	mov    ecx,0x23513177
    cdca:	cmove  eax,ecx
    cdcd:	jmp    cd30 <zygisk_module_entry@@Base+0x11b0>
    cdd2:	cmp    ecx,0x892d2011
    cdd8:	je     deec <zygisk_module_entry@@Base+0x236c>
    cdde:	mov    eax,ecx
    cde0:	cmp    ecx,0x89728d1f
    cde6:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    cdec:	cmp    BYTE PTR [rsp+0x1d],0x0
    cdf1:	mov    eax,0x8e799bc4
    cdf6:	mov    ecx,0x8f5d6dbf
    cdfb:	cmovne eax,ecx
    cdfe:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    ce03:	cmp    ecx,0x431d3a5c
    ce09:	je     df26 <zygisk_module_entry@@Base+0x23a6>
    ce0f:	mov    eax,ecx
    ce11:	cmp    ecx,0x46424b90
    ce17:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    ce1d:	test   BYTE PTR [rsp+0x58],0x1
    ce22:	mov    eax,0xe4cf2c76
    ce27:	mov    ecx,0x4c850c2a
    ce2c:	cmove  eax,ecx
    ce2f:	mov    ecx,DWORD PTR [rsp+0x80]
    ce36:	mov    DWORD PTR [rsp+0x5c],ecx
    ce3a:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    ce3f:	cmp    ecx,0xe502a36e
    ce45:	je     df52 <zygisk_module_entry@@Base+0x23d2>
    ce4b:	mov    eax,ecx
    ce4d:	cmp    ecx,0xea1062e8
    ce53:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    ce59:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
    ce5e:	cmp    eax,0x1c
    ce61:	mov    eax,0x46424b90
    ce66:	mov    ecx,0x4c850c2a
    ce6b:	cmovg  eax,ecx
    ce6e:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    ce73:	cmp    ecx,0x1c1a4c48
    ce79:	je     df7c <zygisk_module_entry@@Base+0x23fc>
    ce7f:	mov    eax,ecx
    ce81:	cmp    ecx,0x2bef54f9
    ce87:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    ce8d:	cmp    BYTE PTR [rsp+0x3f],0x0
    ce92:	mov    eax,0xd2b3ad8a
    ce97:	mov    ecx,0x714b20b
    ce9c:	cmovne eax,ecx
    ce9f:	mov    DWORD PTR [rsp+0x90],0x0
    ceaa:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    ceaf:	cmp    ecx,0x8e86378e
    ceb5:	je     dfb3 <zygisk_module_entry@@Base+0x2433>
    cebb:	mov    eax,ecx
    cebd:	cmp    ecx,0x8f5d6dbf
    cec3:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    cec9:	mov    eax,DWORD PTR [rsp+0x8c]
    ced0:	and    al,0x1
    ced2:	mov    BYTE PTR [rsp+0x1f],al
    ced6:	cmp    BYTE PTR [rsp+0x1f],0x0
    cedb:	mov    eax,0x35cf5661
    cee0:	mov    ecx,0xed2851a0
    cee5:	cmovne eax,ecx
    cee8:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    ceed:	mov    rdi,r15
    cef0:	mov    rsi,QWORD PTR [rsp+0xa0]
    cef8:	mov    rdx,QWORD PTR [rsp+0xf0]
    cf00:	call   13690 <decrypt.b4aadfab661ad7df@@Base+0x1220>
    cf05:	mov    QWORD PTR [rsp+0xa8],rax
    cf0d:	cmp    QWORD PTR [rsp+0xa8],0x0
    cf16:	mov    eax,0xf93315e4
    cf1b:	mov    ecx,0xea1062e8
    cf20:	cmove  eax,ecx
    cf23:	mov    DWORD PTR [rsp+0x58],0x0
    cf2b:	mov    DWORD PTR [rsp+0x88],0x0
    cf36:	mov    DWORD PTR [rsp+0x84],0x0
    cf41:	mov    DWORD PTR [rsp+0x80],0x0
    cf4c:	mov    DWORD PTR [rsp+0x7c],0x0
    cf54:	mov    DWORD PTR [rsp+0x78],0x0
    cf5c:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    cf61:	mov    eax,0xf562505c
    cf66:	mov    BYTE PTR [rsp+0x10],0x1
    cf6b:	mov    ecx,DWORD PTR [rsp+0x34]
    cf6f:	mov    BYTE PTR [rsp+0x12],cl
    cf73:	mov    ecx,DWORD PTR [rsp+0x30]
    cf77:	mov    BYTE PTR [rsp+0x11],cl
    cf7b:	jmp    de56 <zygisk_module_entry@@Base+0x22d6>
    cf80:	mov    eax,0xe502a36e
    cf85:	mov    DWORD PTR [rsp+0x8c],0x0
    cf90:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    cf95:	mov    eax,0xf562505c
    cf9a:	mov    BYTE PTR [rsp+0xe],0x1
    cf9f:	mov    ecx,DWORD PTR [rsp+0x34]
    cfa3:	mov    BYTE PTR [rsp+0x12],cl
    cfa7:	mov    ecx,DWORD PTR [rsp+0x30]
    cfab:	mov    BYTE PTR [rsp+0x11],cl
    cfaf:	mov    ecx,DWORD PTR [rsp+0x2c]
    cfb3:	mov    BYTE PTR [rsp+0x10],cl
    cfb7:	mov    ecx,DWORD PTR [rsp+0x28]
    cfbb:	mov    BYTE PTR [rsp+0xf],cl
    cfbf:	jmp    dfdd <zygisk_module_entry@@Base+0x245d>
    cfc4:	mov    rsi,QWORD PTR [rsp+0xa8]
    cfcc:	mov    rax,QWORD PTR [r15]
    cfcf:	mov    rdi,r15
    cfd2:	mov    edx,DWORD PTR [rsp+0x94]
    cfd9:	call   QWORD PTR [rax+0x568]
    cfdf:	mov    QWORD PTR [rsp+0xb8],rax
    cfe7:	cmp    QWORD PTR [rsp+0xb8],0x0
    cff0:	mov    eax,0xb602df83
    cff5:	mov    ecx,0x892d2011
    cffa:	cmove  eax,ecx
    cffd:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    d002:	mov    rdi,QWORD PTR [rsp+0x98]
    d00a:	lea    rsi,[rip+0x1222f]        # 1f240 <dlopen@plt+0x2c30>
    d011:	call   1c300 <strcmp@plt>
    d016:	test   eax,eax
    d018:	mov    eax,0xa030e915
    d01d:	mov    ecx,0x5dcd4731
    d022:	cmove  eax,ecx
    d025:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    d02a:	cmp    QWORD PTR [rsp+0x50],0x0
    d030:	sete   BYTE PTR [rsp+0x13]
    d035:	mov    eax,0xeecece5c
    d03a:	jmp    e010 <zygisk_module_entry@@Base+0x2490>
    d03f:	mov    eax,0xe4cf2c76
    d044:	mov    DWORD PTR [rsp+0x5c],0x0
    d04c:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    d051:	mov    rdi,QWORD PTR [rsp+0x98]
    d059:	lea    rsi,[rip+0x121a0]        # 1f200 <dlopen@plt+0x2bf0>
    d060:	call   1c300 <strcmp@plt>
    d065:	test   eax,eax
    d067:	mov    eax,0x79836b0d
    d06c:	mov    ecx,0x9fc5f47f
    d071:	cmove  eax,ecx
    d074:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    d079:	mov    eax,DWORD PTR [rsp+0x58]
    d07d:	and    al,0x1
    d07f:	movzx  eax,al
    d082:	mov    DWORD PTR [rsp+0x38],eax
    d086:	movzx  eax,BYTE PTR [rsp+0x1f]
    d08b:	mov    DWORD PTR [rsp+0x4c],eax
    d08f:	mov    eax,DWORD PTR [rsp+0x5c]
    d093:	and    al,0x1
    d095:	movzx  r14d,al
    d099:	mov    BYTE PTR [rsp+0x40],0x1
    d09e:	mov    eax,0x105bffed
    d0a3:	cs nop WORD PTR [rax+rax*1+0x0]
    d0ad:	nop    DWORD PTR [rax]
    d0b0:	cmp    eax,0x187fb870
    d0b5:	jle    d700 <zygisk_module_entry@@Base+0x1b80>
    d0bb:	cmp    eax,0x187fb871
    d0c0:	je     d7a5 <zygisk_module_entry@@Base+0x1c25>
    d0c6:	cmp    eax,0x274c65e2
    d0cb:	je     e418 <zygisk_module_entry@@Base+0x2898>
    d0d1:	cmp    eax,0x34438a11
    d0d6:	jne    d0b0 <zygisk_module_entry@@Base+0x1530>
    d0d8:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
    d0dd:	cmp    eax,0x17
    d0e0:	setg   BYTE PTR [rsp+0x100]
    d0e8:	mov    ecx,0x395886b7
    d0ed:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d0ef:	call   7b80 <decrypt.cb877afcdd0c01fb@@Base-0x2d50>
    d0f4:	mov    ecx,0x9d9b82d3
    d0f9:	nop    DWORD PTR [rax+0x0]
    d100:	cmp    ecx,0xed9ff505
    d106:	jle    d160 <zygisk_module_entry@@Base+0x15e0>
    d108:	cmp    ecx,0x51da91b9
    d10e:	jg     d1d0 <zygisk_module_entry@@Base+0x1650>
    d114:	cmp    ecx,0x223289bf
    d11a:	jle    d290 <zygisk_module_entry@@Base+0x1710>
    d120:	cmp    ecx,0x3f104dab
    d126:	jg     d3a5 <zygisk_module_entry@@Base+0x1825>
    d12c:	cmp    ecx,0x223289c0
    d132:	je     d475 <zygisk_module_entry@@Base+0x18f5>
    d138:	cmp    ecx,0x395886b7
    d13e:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d140:	cmp    BYTE PTR [rsp+0x100],0x0
    d148:	mov    ecx,0xd1e83b26
    d14d:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d14f:	mov    ecx,0xb4cfd345
    d154:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d156:	cs nop WORD PTR [rax+rax*1+0x0]
    d160:	cmp    ecx,0xc8a0d366
    d166:	jle    d240 <zygisk_module_entry@@Base+0x16c0>
    d16c:	cmp    ecx,0xd3b7dfe5
    d172:	jle    d2e8 <zygisk_module_entry@@Base+0x1768>
    d178:	cmp    ecx,0xe6ce4f5c
    d17e:	jg     d3dd <zygisk_module_entry@@Base+0x185d>
    d184:	cmp    ecx,0xd3b7dfe6
    d18a:	je     d4a9 <zygisk_module_entry@@Base+0x1929>
    d190:	cmp    ecx,0xd5e457d8
    d196:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d19c:	mov    rdi,r13
    d19f:	lea    rsi,[rip+0x12d88]        # 1ff2e <dlopen@plt+0x391e>
    d1a6:	lea    rdx,[rip+0x75e3]        # 14790 <decrypt.7607de0dc2205b73@@Base+0x70>
    d1ad:	lea    rcx,[rip+0x13a2c]        # 20be0 <dlopen@plt+0x45d0>
    d1b4:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d1b9:	mov    ecx,0x51da91ba
    d1be:	test   eax,eax
    d1c0:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d1c6:	mov    ecx,0xe6ce4f5d
    d1cb:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d1d0:	cmp    ecx,0x69c6718c
    d1d6:	jle    d31d <zygisk_module_entry@@Base+0x179d>
    d1dc:	cmp    ecx,0x7843da78
    d1e2:	jg     d411 <zygisk_module_entry@@Base+0x1891>
    d1e8:	cmp    ecx,0x69c6718d
    d1ee:	je     d4dd <zygisk_module_entry@@Base+0x195d>
    d1f4:	cmp    ecx,0x74b18cf6
    d1fa:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d200:	mov    rdi,r13
    d203:	lea    rsi,[rip+0x12bd7]        # 1fde1 <dlopen@plt+0x37d1>
    d20a:	lea    rdx,[rip+0x827f]        # 15490 <decrypt.7607de0dc2205b73@@Base+0xd70>
    d211:	lea    rcx,[rip+0x13a00]        # 20c18 <dlopen@plt+0x4608>
    d218:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d21d:	mov    ecx,0xc9e406d9
    d222:	test   eax,eax
    d224:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d22a:	mov    ecx,0x80b310e1
    d22f:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d234:	cs nop WORD PTR [rax+rax*1+0x0]
    d23e:	xchg   ax,ax
    d240:	cmp    ecx,0xb4cfd344
    d246:	jg     d361 <zygisk_module_entry@@Base+0x17e1>
    d24c:	cmp    ecx,0x9d9b82d2
    d252:	jg     d449 <zygisk_module_entry@@Base+0x18c9>
    d258:	cmp    ecx,0x80b310e1
    d25e:	je     d511 <zygisk_module_entry@@Base+0x1991>
    d264:	cmp    ecx,0x93079a66
    d26a:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d270:	mov    edi,0x6
    d275:	mov    rsi,rbp
    d278:	lea    rdx,[rip+0x12b71]        # 1fdf0 <dlopen@plt+0x37e0>
    d27f:	xor    eax,eax
    d281:	call   1c180 <__android_log_print@plt>
    d286:	mov    ecx,0x74b18cf6
    d28b:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d290:	cmp    ecx,0xed9ff506
    d296:	je     d531 <zygisk_module_entry@@Base+0x19b1>
    d29c:	cmp    ecx,0x136474d2
    d2a2:	je     d551 <zygisk_module_entry@@Base+0x19d1>
    d2a8:	cmp    ecx,0x1e0ea2f9
    d2ae:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d2b4:	mov    rdi,r13
    d2b7:	lea    rsi,[rip+0x12b51]        # 1fe0f <dlopen@plt+0x37ff>
    d2be:	lea    rdx,[rip+0x800b]        # 152d0 <decrypt.7607de0dc2205b73@@Base+0xbb0>
    d2c5:	lea    rcx,[rip+0x13944]        # 20c10 <dlopen@plt+0x4600>
    d2cc:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d2d1:	mov    ecx,0x74b18cf6
    d2d6:	test   eax,eax
    d2d8:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d2de:	mov    ecx,0x93079a66
    d2e3:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d2e8:	cmp    ecx,0xc8a0d367
    d2ee:	je     d571 <zygisk_module_entry@@Base+0x19f1>
    d2f4:	cmp    ecx,0xc9e406d9
    d2fa:	je     d5b9 <zygisk_module_entry@@Base+0x1a39>
    d300:	cmp    ecx,0xd1e83b26
    d306:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d30c:	mov    ecx,0xed310e7f
    d311:	lea    r13,[rip+0x12c28]        # 1ff40 <dlopen@plt+0x3930>
    d318:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d31d:	cmp    ecx,0x51da91ba
    d323:	je     d5ed <zygisk_module_entry@@Base+0x1a6d>
    d329:	cmp    ecx,0x576cf0e6
    d32f:	je     d0ef <zygisk_module_entry@@Base+0x156f>
    d335:	cmp    ecx,0x5a897934
    d33b:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d341:	mov    edi,0x6
    d346:	mov    rsi,rbp
    d349:	lea    rdx,[rip+0x12b00]        # 1fe50 <dlopen@plt+0x3840>
    d350:	xor    eax,eax
    d352:	call   1c180 <__android_log_print@plt>
    d357:	mov    ecx,0x69c6718d
    d35c:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d361:	cmp    ecx,0xb4cfd345
    d367:	je     d621 <zygisk_module_entry@@Base+0x1aa1>
    d36d:	cmp    ecx,0xb83c920a
    d373:	je     d632 <zygisk_module_entry@@Base+0x1ab2>
    d379:	cmp    ecx,0xc18e851c
    d37f:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d385:	mov    edi,0x6
    d38a:	mov    rsi,rbp
    d38d:	lea    rdx,[rip+0x1296c]        # 1fd00 <dlopen@plt+0x36f0>
    d394:	xor    eax,eax
    d396:	call   1c180 <__android_log_print@plt>
    d39b:	mov    ecx,0x9d9b82d3
    d3a0:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d3a5:	cmp    ecx,0x3f104dac
    d3ab:	je     d652 <zygisk_module_entry@@Base+0x1ad2>
    d3b1:	cmp    ecx,0x4acb6961
    d3b7:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d3bd:	mov    edi,0x6
    d3c2:	mov    rsi,rbp
    d3c5:	lea    rdx,[rip+0x12a54]        # 1fe20 <dlopen@plt+0x3810>
    d3cc:	xor    eax,eax
    d3ce:	call   1c180 <__android_log_print@plt>
    d3d3:	mov    ecx,0x1e0ea2f9
    d3d8:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d3dd:	cmp    ecx,0xe6ce4f5d
    d3e3:	je     d686 <zygisk_module_entry@@Base+0x1b06>
    d3e9:	cmp    ecx,0xed310e7f
    d3ef:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d3f5:	cmp    DWORD PTR [rip+0x137d8],0x0        # 20bd4 <dlopen@plt+0x45c4>
    d3fc:	mov    ecx,0xc9e406d9
    d401:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d407:	mov    ecx,0xd5e457d8
    d40c:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d411:	cmp    ecx,0x7843da79
    d417:	je     d6a6 <zygisk_module_entry@@Base+0x1b26>
    d41d:	cmp    ecx,0x7c0d3fec
    d423:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d429:	mov    edi,0x6
    d42e:	mov    rsi,rbp
    d431:	lea    rdx,[rip+0x12928]        # 1fd60 <dlopen@plt+0x3750>
    d438:	xor    eax,eax
    d43a:	call   1c180 <__android_log_print@plt>
    d43f:	mov    ecx,0xc8a0d367
    d444:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d449:	cmp    ecx,0xacf9f9a3
    d44f:	jne    d6da <zygisk_module_entry@@Base+0x1b5a>
    d455:	mov    edi,0x6
    d45a:	mov    rsi,rbp
    d45d:	lea    rdx,[rip+0x1292c]        # 1fd90 <dlopen@plt+0x3780>
    d464:	xor    eax,eax
    d466:	call   1c180 <__android_log_print@plt>
    d46b:	mov    ecx,0x223289c0
    d470:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d475:	mov    rdi,r13
    d478:	lea    rsi,[rip+0x12903]        # 1fd82 <dlopen@plt+0x3772>
    d47f:	lea    rdx,[rip+0x847a]        # 15900 <decrypt.7607de0dc2205b73@@Base+0x11e0>
    d486:	lea    rcx,[rip+0x1379b]        # 20c28 <dlopen@plt+0x4618>
    d48d:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d492:	mov    ecx,0xc8a0d367
    d497:	test   eax,eax
    d499:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d49f:	mov    ecx,0x7c0d3fec
    d4a4:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d4a9:	mov    rdi,r13
    d4ac:	lea    rsi,[rip+0x129ef]        # 1fea2 <dlopen@plt+0x3892>
    d4b3:	lea    rdx,[rip+0x7896]        # 14d50 <decrypt.7607de0dc2205b73@@Base+0x630>
    d4ba:	lea    rcx,[rip+0x13737]        # 20bf8 <dlopen@plt+0x45e8>
    d4c1:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d4c6:	mov    ecx,0x3f104dac
    d4cb:	test   eax,eax
    d4cd:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d4d3:	mov    ecx,0xb83c920a
    d4d8:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d4dd:	mov    rdi,r13
    d4e0:	lea    rsi,[rip+0x1295a]        # 1fe41 <dlopen@plt+0x3831>
    d4e7:	lea    rdx,[rip+0x7c22]        # 15110 <decrypt.7607de0dc2205b73@@Base+0x9f0>
    d4ee:	lea    rcx,[rip+0x13713]        # 20c08 <dlopen@plt+0x45f8>
    d4f5:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d4fa:	mov    ecx,0x1e0ea2f9
    d4ff:	test   eax,eax
    d501:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d507:	mov    ecx,0x4acb6961
    d50c:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d511:	mov    edi,0x6
    d516:	mov    rsi,rbp
    d519:	lea    rdx,[rip+0x128a0]        # 1fdc0 <dlopen@plt+0x37b0>
    d520:	xor    eax,eax
    d522:	call   1c180 <__android_log_print@plt>
    d527:	mov    ecx,0xc9e406d9
    d52c:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d531:	mov    edi,0x6
    d536:	mov    rsi,rbp
    d539:	lea    rdx,[rip+0x12970]        # 1feb0 <dlopen@plt+0x38a0>
    d540:	xor    eax,eax
    d542:	call   1c180 <__android_log_print@plt>
    d547:	mov    ecx,0xd3b7dfe6
    d54c:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d551:	mov    edi,0x6
    d556:	mov    rsi,rbp
    d559:	lea    rdx,[rip+0x12980]        # 1fee0 <dlopen@plt+0x38d0>
    d560:	xor    eax,eax
    d562:	call   1c180 <__android_log_print@plt>
    d567:	mov    ecx,0x7843da79
    d56c:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d571:	lea    rdi,[rip+0x127cf]        # 1fd47 <dlopen@plt+0x3737>
    d578:	xor    esi,esi
    d57a:	call   7b60 <decrypt.cb877afcdd0c01fb@@Base-0x2d70>
    d57f:	lea    rdi,[rip+0x127b4]        # 1fd3a <dlopen@plt+0x372a>
    d586:	xor    esi,esi
    d588:	call   7b60 <decrypt.cb877afcdd0c01fb@@Base-0x2d70>
    d58d:	lea    rdi,[rip+0x1278c]        # 1fd20 <dlopen@plt+0x3710>
    d594:	xor    esi,esi
    d596:	call   7b60 <decrypt.cb877afcdd0c01fb@@Base-0x2d70>
    d59b:	xor    edi,edi
    d59d:	call   7b70 <decrypt.cb877afcdd0c01fb@@Base-0x2d60>
    d5a2:	mov    ecx,0x576cf0e6
    d5a7:	test   eax,eax
    d5a9:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d5af:	mov    ecx,0xc18e851c
    d5b4:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d5b9:	mov    rdi,r13
    d5bc:	lea    rsi,[rip+0x127ed]        # 1fdb0 <dlopen@plt+0x37a0>
    d5c3:	lea    rdx,[rip+0x8086]        # 15650 <decrypt.7607de0dc2205b73@@Base+0xf30>
    d5ca:	lea    rcx,[rip+0x1364f]        # 20c20 <dlopen@plt+0x4610>
    d5d1:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d5d6:	mov    ecx,0x223289c0
    d5db:	test   eax,eax
    d5dd:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d5e3:	mov    ecx,0xacf9f9a3
    d5e8:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d5ed:	mov    rdi,r13
    d5f0:	lea    rsi,[rip+0x12909]        # 1ff00 <dlopen@plt+0x38f0>
    d5f7:	lea    rdx,[rip+0x7382]        # 14980 <decrypt.7607de0dc2205b73@@Base+0x260>
    d5fe:	lea    rcx,[rip+0x135e3]        # 20be8 <dlopen@plt+0x45d8>
    d605:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d60a:	mov    ecx,0x7843da79
    d60f:	test   eax,eax
    d611:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d617:	mov    ecx,0x136474d2
    d61c:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d621:	mov    ecx,0xed310e7f
    d626:	lea    r13,[rip+0x12906]        # 1ff33 <dlopen@plt+0x3923>
    d62d:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d632:	mov    edi,0x6
    d637:	mov    rsi,rbp
    d63a:	lea    rdx,[rip+0x1283f]        # 1fe80 <dlopen@plt+0x3870>
    d641:	xor    eax,eax
    d643:	call   1c180 <__android_log_print@plt>
    d648:	mov    ecx,0x3f104dac
    d64d:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d652:	mov    rdi,r13
    d655:	lea    rsi,[rip+0x12813]        # 1fe6f <dlopen@plt+0x385f>
    d65c:	lea    rdx,[rip+0x78dd]        # 14f40 <decrypt.7607de0dc2205b73@@Base+0x820>
    d663:	lea    rcx,[rip+0x13596]        # 20c00 <dlopen@plt+0x45f0>
    d66a:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d66f:	mov    ecx,0x69c6718d
    d674:	test   eax,eax
    d676:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d67c:	mov    ecx,0x5a897934
    d681:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d686:	mov    edi,0x6
    d68b:	mov    rsi,rbp
    d68e:	lea    rdx,[rip+0x1287b]        # 1ff10 <dlopen@plt+0x3900>
    d695:	xor    eax,eax
    d697:	call   1c180 <__android_log_print@plt>
    d69c:	mov    ecx,0x51da91ba
    d6a1:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d6a6:	mov    rdi,r13
    d6a9:	lea    rsi,[rip+0x12820]        # 1fed0 <dlopen@plt+0x38c0>
    d6b0:	lea    rdx,[rip+0x74b9]        # 14b70 <decrypt.7607de0dc2205b73@@Base+0x450>
    d6b7:	lea    rcx,[rip+0x13532]        # 20bf0 <dlopen@plt+0x45e0>
    d6be:	call   7b50 <decrypt.cb877afcdd0c01fb@@Base-0x2d80>
    d6c3:	mov    ecx,0xd3b7dfe6
    d6c8:	test   eax,eax
    d6ca:	je     d100 <zygisk_module_entry@@Base+0x1580>
    d6d0:	mov    ecx,0xed9ff506
    d6d5:	jmp    d100 <zygisk_module_entry@@Base+0x1580>
    d6da:	cmp    ecx,0x9d9b82d3
    d6e0:	jne    d100 <zygisk_module_entry@@Base+0x1580>
    d6e6:	mov    edi,0x2
    d6eb:	mov    rsi,rbp
    d6ee:	lea    rdx,[rip+0x125eb]        # 1fce0 <dlopen@plt+0x36d0>
    d6f5:	jmp    d7b4 <zygisk_module_entry@@Base+0x1c34>
    d6fa:	nop    WORD PTR [rax+rax*1+0x0]
    d700:	cmp    eax,0xc24d071d
    d705:	je     d7c5 <zygisk_module_entry@@Base+0x1c45>
    d70b:	cmp    eax,0x105bffed
    d710:	je     d7e2 <zygisk_module_entry@@Base+0x1c62>
    d716:	cmp    eax,0x18043176
    d71b:	jne    d0b0 <zygisk_module_entry@@Base+0x1530>
    d721:	mov    rax,QWORD PTR [r15]
    d724:	mov    rdi,r15
    d727:	lea    rsi,[rip+0x13492]        # 20bc0 <dlopen@plt+0x45b0>
    d72e:	call   QWORD PTR [rax+0x6d8]
    d734:	mov    rbx,QWORD PTR [rsp+0xa0]
    d73c:	mov    rdi,rbx
    d73f:	call   1c1b0 <strdup@plt>
    d744:	mov    QWORD PTR [rip+0x1347d],rax        # 20bc8 <dlopen@plt+0x45b8>
    d74b:	mov    eax,DWORD PTR [rsp+0x38]
    d74f:	mov    DWORD PTR [rip+0x1347b],eax        # 20bd0 <dlopen@plt+0x45c0>
    d755:	mov    eax,DWORD PTR [rsp+0x4c]
    d759:	mov    DWORD PTR [rip+0x13475],eax        # 20bd4 <dlopen@plt+0x45c4>
    d75f:	mov    DWORD PTR [rip+0x13472],r14d        # 20bd8 <dlopen@plt+0x45c8>
    d766:	mov    edi,0x2
    d76b:	mov    rsi,rbp
    d76e:	lea    rdx,[rip+0x1281b]        # 1ff90 <dlopen@plt+0x3980>
    d775:	mov    rcx,rbx
    d778:	mov    r8,QWORD PTR [rsp+0xe8]
    d780:	xor    eax,eax
    d782:	call   1c180 <__android_log_print@plt>
    d787:	mov    eax,DWORD PTR [rip+0x1344b]        # 20bd8 <dlopen@plt+0x45c8>
    d78d:	or     eax,DWORD PTR [rip+0x13441]        # 20bd4 <dlopen@plt+0x45c4>
    d793:	mov    eax,0x34438a11
    d798:	mov    ecx,0x187fb871
    d79d:	cmove  eax,ecx
    d7a0:	jmp    d0b0 <zygisk_module_entry@@Base+0x1530>
    d7a5:	mov    edi,0x2
    d7aa:	mov    rsi,rbp
    d7ad:	lea    rdx,[rip+0x127ac]        # 1ff60 <dlopen@plt+0x3950>
    d7b4:	xor    eax,eax
    d7b6:	call   1c180 <__android_log_print@plt>
    d7bb:	mov    eax,0x274c65e2
    d7c0:	jmp    d0b0 <zygisk_module_entry@@Base+0x1530>
    d7c5:	mov    rax,QWORD PTR [rsp+0xa0]
    d7cd:	cmp    BYTE PTR [rax],0x0
    d7d0:	mov    eax,0x18043176
    d7d5:	mov    ecx,0x274c65e2
    d7da:	cmove  eax,ecx
    d7dd:	jmp    d0b0 <zygisk_module_entry@@Base+0x1530>
    d7e2:	cmp    BYTE PTR [rsp+0x40],0x0
    d7e7:	mov    eax,0x274c65e2
    d7ec:	mov    ecx,0xc24d071d
    d7f1:	cmovne eax,ecx
    d7f4:	jmp    d0b0 <zygisk_module_entry@@Base+0x1530>
    d7f9:	mov    rax,QWORD PTR [rsp+0xd8]
    d801:	mov    QWORD PTR [rsp+0x100],rax
    d809:	cmp    QWORD PTR [rsp+0x100],0x0
    d812:	setne  BYTE PTR [rsp+0x40]
    d817:	mov    eax,0x34559cc3
    d81c:	nop    DWORD PTR [rax+0x0]
    d820:	cmp    eax,0x166d64cb
    d825:	je     e42a <zygisk_module_entry@@Base+0x28aa>
    d82b:	cmp    eax,0x50ad0610
    d830:	je     d84d <zygisk_module_entry@@Base+0x1ccd>
    d832:	cmp    eax,0x34559cc3
    d837:	jne    d820 <zygisk_module_entry@@Base+0x1ca0>
    d839:	cmp    BYTE PTR [rsp+0x40],0x0
    d83e:	mov    eax,0x166d64cb
    d843:	mov    ecx,0x50ad0610
    d848:	cmovne eax,ecx
    d84b:	jmp    d820 <zygisk_module_entry@@Base+0x1ca0>
    d84d:	mov    rdi,QWORD PTR [rsp+0xc8]
    d855:	mov    rsi,QWORD PTR [rsp+0xd0]
    d85d:	mov    rdx,QWORD PTR [rsp+0x100]
    d865:	mov    rax,QWORD PTR [rdi]
    d868:	call   QWORD PTR [rax+0x550]
    d86e:	mov    eax,0x166d64cb
    d873:	jmp    d820 <zygisk_module_entry@@Base+0x1ca0>
    d875:	cmp    QWORD PTR [rsp+0x50],0x0
    d87b:	sete   BYTE PTR [rsp+0x13]
    d880:	test   BYTE PTR [rsp+0x7c],0x1
    d885:	mov    ecx,0x46741200
    d88a:	mov    eax,0xda4cf5ab
    d88f:	cmove  ecx,eax
    d892:	mov    DWORD PTR [rsp+0x38],ecx
    d896:	mov    eax,0x88dbe816
    d89b:	jmp    d980 <zygisk_module_entry@@Base+0x1e00>
    d8a0:	mov    rax,QWORD PTR [r15]
    d8a3:	mov    rdi,r15
    d8a6:	lea    rsi,[rsp+0x100]
    d8ae:	call   QWORD PTR [rax+0x6d8]
    d8b4:	mov    rax,QWORD PTR [rsp+0x100]
    d8bc:	mov    rcx,QWORD PTR [rax]
    d8bf:	mov    QWORD PTR [rip+0x133ba],rcx        # 20c80 <dlopen@plt+0x4670>
    d8c6:	mov    rcx,QWORD PTR [rax]
    d8c9:	movups xmm0,XMMWORD PTR [rcx]
    d8cc:	movups xmm1,XMMWORD PTR [rcx+0x10]
    d8d0:	movups xmm2,XMMWORD PTR [rcx+0x20]
    d8d4:	movups xmm3,XMMWORD PTR [rcx+0x30]
    d8d8:	movups XMMWORD PTR [rip+0x133d9],xmm3        # 20cb8 <dlopen@plt+0x46a8>
    d8df:	movups XMMWORD PTR [rip+0x133c2],xmm2        # 20ca8 <dlopen@plt+0x4698>
    d8e6:	movups XMMWORD PTR [rip+0x133ab],xmm1        # 20c98 <dlopen@plt+0x4688>
    d8ed:	movups XMMWORD PTR [rip+0x13394],xmm0        # 20c88 <dlopen@plt+0x4678>
    d8f4:	lea    rcx,[rip+0xc5d5]        # 19ed0 <decrypt.4356b9105359e62@@Base+0x110>
    d8fb:	mov    QWORD PTR [rip+0x133b6],rcx        # 20cb8 <dlopen@plt+0x46a8>
    d902:	lea    rcx,[rip+0xc687]        # 19f90 <decrypt.4356b9105359e62@@Base+0x1d0>
    d909:	mov    QWORD PTR [rip+0x13398],rcx        # 20ca8 <dlopen@plt+0x4698>
    d910:	lea    rcx,[rip+0x13371]        # 20c88 <dlopen@plt+0x4678>
    d917:	mov    QWORD PTR [rax],rcx
    d91a:	mov    rsi,QWORD PTR [r15]
    d91d:	mov    QWORD PTR [rip+0x133a4],rsi        # 20cc8 <dlopen@plt+0x46b8>
    d924:	mov    edx,0x748
    d929:	lea    rbx,[rip+0x133a0]        # 20cd0 <dlopen@plt+0x46c0>
    d930:	mov    rdi,rbx
    d933:	call   1c400 <memcpy@plt>
    d938:	lea    rax,[rip+0xc701]        # 1a040 <decrypt.4356b9105359e62@@Base+0x280>
    d93f:	mov    QWORD PTR [rip+0x13492],rax        # 20dd8 <dlopen@plt+0x47c8>
    d946:	lea    rax,[rip+0xc953]        # 1a2a0 <decrypt.4356b9105359e62@@Base+0x4e0>
    d94d:	mov    QWORD PTR [rip+0x13a34],rax        # 21388 <dlopen@plt+0x4d78>
    d954:	lea    rax,[rip+0xcbb5]        # 1a510 <decrypt.4356b9105359e62@@Base+0x750>
    d95b:	mov    QWORD PTR [rip+0x134fe],rax        # 20e60 <dlopen@plt+0x4850>
    d962:	lea    rax,[rip+0xd397]        # 1ad00 <decrypt.4356b9105359e62@@Base+0xf40>
    d969:	mov    QWORD PTR [rip+0x13478],rax        # 20de8 <dlopen@plt+0x47d8>
    d970:	mov    QWORD PTR [r15],rbx
    d973:	mov    eax,0xda4cf5ab
    d978:	nop    DWORD PTR [rax+rax*1+0x0]
    d980:	cmp    eax,0xda4cf5aa
    d985:	jg     d9c0 <zygisk_module_entry@@Base+0x1e40>
    d987:	cmp    eax,0xad647c74
    d98c:	jg     da00 <zygisk_module_entry@@Base+0x1e80>
    d98e:	cmp    eax,0x88dbe816
    d993:	je     dd92 <zygisk_module_entry@@Base+0x2212>
    d999:	cmp    eax,0xa7516785
    d99e:	jne    d980 <zygisk_module_entry@@Base+0x1e00>
    d9a0:	mov    edi,0x6
    d9a5:	lea    rsi,[rip+0x12d54]        # 20700 <dlopen@plt+0x40f0>
    d9ac:	lea    rdx,[rip+0x12d0d]        # 206c0 <dlopen@plt+0x40b0>
    d9b3:	jmp    da29 <zygisk_module_entry@@Base+0x1ea9>
    d9b5:	cs nop WORD PTR [rax+rax*1+0x0]
    d9bf:	nop
    d9c0:	cmp    eax,0x467411ff
    d9c5:	jle    da3a <zygisk_module_entry@@Base+0x1eba>
    d9c7:	cmp    eax,0x46741200
    d9cc:	je     d8a0 <zygisk_module_entry@@Base+0x1d20>
    d9d2:	cmp    eax,0x6e9d61a3
    d9d7:	jne    d980 <zygisk_module_entry@@Base+0x1e00>
    d9d9:	mov    edi,0x2
    d9de:	lea    rsi,[rip+0x12d1b]        # 20700 <dlopen@plt+0x40f0>
    d9e5:	lea    rdx,[rip+0x12cb4]        # 206a0 <dlopen@plt+0x4090>
    d9ec:	xor    eax,eax
    d9ee:	call   1c180 <__android_log_print@plt>
    d9f3:	mov    eax,DWORD PTR [rsp+0x38]
    d9f7:	jmp    d980 <zygisk_module_entry@@Base+0x1e00>
    d9f9:	nop    DWORD PTR [rax+0x0]
    da00:	cmp    eax,0xad647c75
    da05:	je     dda9 <zygisk_module_entry@@Base+0x2229>
    da0b:	cmp    eax,0xcc1d6091
    da10:	jne    d980 <zygisk_module_entry@@Base+0x1e00>
    da16:	mov    edi,0x6
    da1b:	lea    rsi,[rip+0x12cde]        # 20700 <dlopen@plt+0x40f0>
    da22:	lea    rdx,[rip+0x12ccc]        # 206f5 <dlopen@plt+0x40e5>
    da29:	xor    eax,eax
    da2b:	call   1c180 <__android_log_print@plt>
    da30:	mov    eax,0xda4cf5ab
    da35:	jmp    d980 <zygisk_module_entry@@Base+0x1e00>
    da3a:	cmp    eax,0x4846309
    da3f:	jne    ddc4 <zygisk_module_entry@@Base+0x2244>
    da45:	mov    edi,0x2
    da4a:	lea    rbx,[rip+0x12caf]        # 20700 <dlopen@plt+0x40f0>
    da51:	mov    rsi,rbx
    da54:	lea    rdx,[rip+0x12c85]        # 206e0 <dlopen@plt+0x40d0>
    da5b:	xor    eax,eax
    da5d:	call   1c180 <__android_log_print@plt>
    da62:	mov    edi,0x2
    da67:	mov    rsi,rbx
    da6a:	lea    rdx,[rip+0x12c61]        # 206d2 <dlopen@plt+0x40c2>
    da71:	xor    eax,eax
    da73:	call   1c180 <__android_log_print@plt>
    da78:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
    da7d:	cmp    eax,0x19
    da80:	setg   BYTE PTR [rsp+0x14]
    da85:	mov    eax,0xa2c56d3a
    da8a:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    da8c:	mov    rax,QWORD PTR [rsp+0x40]
    da91:	mov    eax,0xc816580d
    da96:	mov    r14d,r12d
    da99:	nop    DWORD PTR [rax+0x0]
    daa0:	cmp    eax,0xa33cdf1
    daa5:	jg     dae0 <zygisk_module_entry@@Base+0x1f60>
    daa7:	cmp    eax,0xd1cc89ab
    daac:	jg     db20 <zygisk_module_entry@@Base+0x1fa0>
    daae:	cmp    eax,0x818a6f37
    dab3:	je     dba3 <zygisk_module_entry@@Base+0x2023>
    dab9:	cmp    eax,0xa2c56d3a
    dabe:	je     dbee <zygisk_module_entry@@Base+0x206e>
    dac4:	cmp    eax,0xc816580d
    dac9:	jne    daa0 <zygisk_module_entry@@Base+0x1f20>
    dacb:	mov    eax,0xa33cdf2
    dad0:	mov    r13d,r14d
    dad3:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    dad5:	cs nop WORD PTR [rax+rax*1+0x0]
    dadf:	nop
    dae0:	cmp    eax,0x4dd06ca5
    dae5:	jle    db80 <zygisk_module_entry@@Base+0x2000>
    daeb:	cmp    eax,0x4dd06ca6
    daf0:	je     dc05 <zygisk_module_entry@@Base+0x2085>
    daf6:	cmp    eax,0x5a8b7862
    dafb:	je     dcab <zygisk_module_entry@@Base+0x212b>
    db01:	cmp    eax,0x66096667
    db06:	jne    daa0 <zygisk_module_entry@@Base+0x1f20>
    db08:	mov    eax,0xa33cdf2
    db0d:	xor    r13d,r13d
    db10:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    db12:	cs nop WORD PTR [rax+rax*1+0x0]
    db1c:	nop    DWORD PTR [rax+0x0]
    db20:	cmp    eax,0xd1cc89ac
    db25:	je     dcfd <zygisk_module_entry@@Base+0x217d>
    db2b:	cmp    eax,0xe18287ee
    db30:	je     da8c <zygisk_module_entry@@Base+0x1f0c>
    db36:	cmp    eax,0xe36d49e0
    db3b:	jne    daa0 <zygisk_module_entry@@Base+0x1f20>
    db41:	xor    r12d,r12d
    db44:	mov    edi,0x6
    db49:	lea    rsi,[rip+0x12bb0]        # 20700 <dlopen@plt+0x40f0>
    db50:	lea    rdx,[rip+0x12a39]        # 20590 <dlopen@plt+0x3f80>
    db57:	xor    eax,eax
    db59:	call   1c180 <__android_log_print@plt>
    db5e:	mov    rax,QWORD PTR [r15]
    db61:	mov    rdi,r15
    db64:	call   QWORD PTR [rax+0x80]
    db6a:	mov    rax,QWORD PTR [r15]
    db6d:	mov    rdi,r15
    db70:	call   QWORD PTR [rax+0x88]
    db76:	mov    eax,0xe18287ee
    db7b:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    db80:	cmp    eax,0x3105460e
    db85:	je     dd3c <zygisk_module_entry@@Base+0x21bc>
    db8b:	cmp    eax,0x40cfec61
    db90:	jne    dd63 <zygisk_module_entry@@Base+0x21e3>
    db96:	mov    eax,0xe18287ee
    db9b:	mov    r12b,0x1
    db9e:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    dba3:	mov    rbx,QWORD PTR [rsp+0x50]
    dba8:	mov    rdi,rbx
    dbab:	mov    rsi,r15
    dbae:	call   10ff0 <decrypt.9b9a9e2b0a436510@@Base+0x70>
    dbb3:	mov    rdi,rbx
    dbb6:	mov    rsi,r15
    dbb9:	lea    rdx,[rip+0x12ab0]        # 20670 <dlopen@plt+0x4060>
    dbc0:	call   11b00 <decrypt.9b9a9e2b0a436510@@Base+0xb80>
    dbc5:	mov    QWORD PTR [rsp+0x60],rax
    dbca:	mov    rax,QWORD PTR [rsp+0x60]
    dbcf:	mov    QWORD PTR [rip+0x130a2],rax        # 20c78 <dlopen@plt+0x4668>
    dbd6:	cmp    QWORD PTR [rsp+0x60],0x0
    dbdc:	mov    eax,0x5a8b7862
    dbe1:	mov    ecx,0x3105460e
    dbe6:	cmove  eax,ecx
    dbe9:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    dbee:	cmp    BYTE PTR [rsp+0x14],0x0
    dbf3:	mov    eax,0x66096667
    dbf8:	mov    ecx,0x818a6f37
    dbfd:	cmovne eax,ecx
    dc00:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    dc05:	mov    rax,QWORD PTR [r15]
    dc08:	mov    rdi,r15
    dc0b:	lea    rsi,[rip+0x129be]        # 205d0 <dlopen@plt+0x3fc0>
    dc12:	call   QWORD PTR [rax+0x30]
    dc15:	mov    rbp,QWORD PTR [r15]
    dc18:	mov    rdi,r15
    dc1b:	mov    esi,0x1
    dc20:	mov    rdx,rax
    dc23:	xor    ecx,ecx
    dc25:	call   QWORD PTR [rbp+0x560]
    dc2b:	mov    rbp,rax
    dc2e:	lea    rbx,[rsp+0x100]
    dc36:	mov    QWORD PTR [rsp+0x40],rbx
    dc3b:	mov    rax,QWORD PTR [rsp+0x40]
    dc40:	mov    rdi,rbx
    dc43:	mov    ecx,0x59
    dc48:	xor    eax,eax
    dc4a:	call   19e30 <decrypt.4356b9105359e62@@Base+0x70>
    dc4f:	mov    rax,QWORD PTR [r15]
    dc52:	mov    rdi,r15
    dc55:	mov    rsi,rbx
    dc58:	call   QWORD PTR [rax+0x538]
    dc5e:	mov    rbx,QWORD PTR [r15]
    dc61:	mov    rdi,r15
    dc64:	mov    rsi,rbp
    dc67:	xor    edx,edx
    dc69:	mov    rcx,rax
    dc6c:	call   QWORD PTR [rbx+0x570]
    dc72:	mov    rsi,QWORD PTR [rip+0x12fff]        # 20c78 <dlopen@plt+0x4668>
    dc79:	mov    rdx,QWORD PTR [rsp+0x68]
    dc7e:	mov    rdi,r15
    dc81:	mov    rcx,rbp
    dc84:	xor    eax,eax
    dc86:	call   f3a0 <zygisk_module_entry@@Base+0x3820>
    dc8b:	mov    rax,QWORD PTR [r15]
    dc8e:	mov    rdi,r15
    dc91:	call   QWORD PTR [rax+0x720]
    dc97:	test   al,al
    dc99:	mov    eax,0xe36d49e0
    dc9e:	mov    ecx,0x40cfec61
    dca3:	cmove  eax,ecx
    dca6:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    dcab:	mov    rsi,QWORD PTR [rsp+0x60]
    dcb0:	mov    rax,QWORD PTR [r15]
    dcb3:	mov    rdi,r15
    dcb6:	call   QWORD PTR [rax+0xa8]
    dcbc:	mov    QWORD PTR [rip+0x12fb5],rax        # 20c78 <dlopen@plt+0x4668>
    dcc3:	mov    rbp,QWORD PTR [r15]
    dcc6:	mov    rdi,r15
    dcc9:	mov    rsi,rax
    dccc:	lea    rdx,[rip+0x12954]        # 20627 <dlopen@plt+0x4017>
    dcd3:	lea    rcx,[rip+0x12936]        # 20610 <dlopen@plt+0x4000>
    dcda:	call   QWORD PTR [rbp+0x388]
    dce0:	mov    QWORD PTR [rsp+0x68],rax
    dce5:	cmp    QWORD PTR [rsp+0x68],0x0
    dceb:	mov    eax,0x4dd06ca6
    dcf0:	mov    ecx,0xd1cc89ac
    dcf5:	cmove  eax,ecx
    dcf8:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    dcfd:	xor    r14d,r14d
    dd00:	mov    edi,0x6
    dd05:	lea    rsi,[rip+0x129f4]        # 20700 <dlopen@plt+0x40f0>
    dd0c:	lea    rdx,[rip+0x128dd]        # 205f0 <dlopen@plt+0x3fe0>
    dd13:	xor    eax,eax
    dd15:	call   1c180 <__android_log_print@plt>
    dd1a:	mov    rax,QWORD PTR [r15]
    dd1d:	mov    rdi,r15
    dd20:	call   QWORD PTR [rax+0x80]
    dd26:	mov    rax,QWORD PTR [r15]
    dd29:	mov    rdi,r15
    dd2c:	call   QWORD PTR [rax+0x88]
    dd32:	mov    eax,0xc816580d
    dd37:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    dd3c:	xor    r13d,r13d
    dd3f:	mov    edi,0x6
    dd44:	lea    rsi,[rip+0x129b5]        # 20700 <dlopen@plt+0x40f0>
    dd4b:	lea    rdx,[rip+0x128de]        # 20630 <dlopen@plt+0x4020>
    dd52:	xor    eax,eax
    dd54:	call   1c180 <__android_log_print@plt>
    dd59:	mov    eax,0xa33cdf2
    dd5e:	jmp    daa0 <zygisk_module_entry@@Base+0x1f20>
    dd63:	cmp    eax,0xa33cdf2
    dd68:	jne    daa0 <zygisk_module_entry@@Base+0x1f20>
    dd6e:	test   r13b,0x1
    dd72:	mov    eax,0xa7516785
    dd77:	mov    ecx,0x6e9d61a3
    dd7c:	cmovne eax,ecx
    dd7f:	lea    r12,[rip+0x12b0a]        # 20890 <dlopen@plt+0x4280>
    dd86:	lea    rbp,[rip+0x12223]        # 1ffb0 <dlopen@plt+0x39a0>
    dd8d:	jmp    d980 <zygisk_module_entry@@Base+0x1e00>
    dd92:	cmp    BYTE PTR [rsp+0x13],0x0
    dd97:	mov    eax,0xad647c75
    dd9c:	mov    ecx,0xcc1d6091
    dda1:	cmovne eax,ecx
    dda4:	jmp    d980 <zygisk_module_entry@@Base+0x1e00>
    dda9:	mov    rax,QWORD PTR [rsp+0x50]
    ddae:	cmp    QWORD PTR [rax],0x0
    ddb2:	mov    eax,0x4846309
    ddb7:	mov    ecx,0xcc1d6091
    ddbc:	cmove  eax,ecx
    ddbf:	jmp    d980 <zygisk_module_entry@@Base+0x1e00>
    ddc4:	cmp    eax,0xda4cf5ab
    ddc9:	jne    d980 <zygisk_module_entry@@Base+0x1e00>
    ddcf:	mov    eax,0x431d3a5c
    ddd4:	mov    DWORD PTR [rsp+0x70],0x0
    dddc:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    dde1:	test   BYTE PTR [rsp+0x5c],0x1
    dde6:	mov    eax,0xed2851a0
    ddeb:	mov    ecx,0x795a86be
    ddf0:	cmove  eax,ecx
    ddf3:	mov    ecx,DWORD PTR [rsp+0x74]
    ddf7:	mov    DWORD PTR [rsp+0x4c],ecx
    ddfb:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    de00:	mov    eax,0xf562505c
    de05:	mov    BYTE PTR [rsp+0x12],0x1
    de0a:	mov    ecx,DWORD PTR [rsp+0x30]
    de0e:	mov    BYTE PTR [rsp+0x11],cl
    de12:	jmp    de4e <zygisk_module_entry@@Base+0x22ce>
    de14:	mov    rdi,QWORD PTR [rsp+0x98]
    de1c:	lea    rsi,[rip+0x113fd]        # 1f220 <dlopen@plt+0x2c10>
    de23:	call   1c300 <strcmp@plt>
    de28:	test   eax,eax
    de2a:	mov    eax,0x4e3aefa3
    de2f:	mov    ecx,0x715c7149
    de34:	cmove  eax,ecx
    de37:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    de3c:	mov    eax,0xf562505c
    de41:	mov    BYTE PTR [rsp+0x11],0x1
    de46:	mov    ecx,DWORD PTR [rsp+0x34]
    de4a:	mov    BYTE PTR [rsp+0x12],cl
    de4e:	mov    ecx,DWORD PTR [rsp+0x2c]
    de52:	mov    BYTE PTR [rsp+0x10],cl
    de56:	mov    ecx,DWORD PTR [rsp+0x28]
    de5a:	mov    BYTE PTR [rsp+0xf],cl
    de5e:	jmp    dfd5 <zygisk_module_entry@@Base+0x2455>
    de63:	lea    rdi,[rsp+0xc8]
    de6b:	mov    QWORD PTR [rsp+0xc0],rdi
    de73:	mov    rax,QWORD PTR [rsp+0xc0]
    de7b:	mov    rdx,QWORD PTR [rsp+0xb8]
    de83:	mov    rsi,r15
    de86:	call   ab80 <decrypt.ede4d84b1e2999a4@@Base+0x60>
    de8b:	mov    rax,QWORD PTR [rsp+0xd8]
    de93:	mov    QWORD PTR [rsp+0x98],rax
    de9b:	mov    rdi,QWORD PTR [rsp+0x98]
    dea3:	lea    rsi,[rip+0x113d6]        # 1f280 <dlopen@plt+0x2c70>
    deaa:	call   1c300 <strcmp@plt>
    deaf:	test   eax,eax
    deb1:	mov    eax,0x17d7d94d
    deb6:	mov    ecx,0x1c1a4c48
    debb:	cmove  eax,ecx
    debe:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    dec3:	mov    rax,QWORD PTR [rsp+0xf8]
    decb:	cmp    BYTE PTR [rax],0x0
    dece:	setne  al
    ded1:	mov    DWORD PTR [rsp+0x90],eax
    ded8:	mov    eax,0xd2b3ad8a
    dedd:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    dee2:	mov    eax,0x8f5d6dbf
    dee7:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    deec:	mov    eax,0x683ac665
    def1:	mov    ecx,DWORD PTR [rsp+0x34]
    def5:	mov    BYTE PTR [rsp+0x1b],cl
    def9:	mov    ecx,DWORD PTR [rsp+0x30]
    defd:	mov    BYTE PTR [rsp+0x1a],cl
    df01:	mov    ecx,DWORD PTR [rsp+0x2c]
    df05:	mov    BYTE PTR [rsp+0x19],cl
    df09:	mov    ecx,DWORD PTR [rsp+0x28]
    df0d:	mov    BYTE PTR [rsp+0x18],cl
    df11:	mov    ecx,DWORD PTR [rsp+0x24]
    df15:	mov    BYTE PTR [rsp+0x17],cl
    df19:	mov    ecx,DWORD PTR [rsp+0x20]
    df1d:	mov    BYTE PTR [rsp+0x16],cl
    df21:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    df26:	mov    eax,DWORD PTR [rsp+0x88]
    df2d:	and    al,0x1
    df2f:	mov    BYTE PTR [rsp+0x1e],al
    df33:	cmp    BYTE PTR [rsp+0x1e],0x0
    df38:	mov    eax,0x89728d1f
    df3d:	mov    ecx,0x8ce53184
    df42:	cmovne eax,ecx
    df45:	mov    ecx,DWORD PTR [rsp+0x70]
    df49:	mov    DWORD PTR [rsp+0x74],ecx
    df4d:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    df52:	mov    eax,DWORD PTR [rsp+0x84]
    df59:	and    al,0x1
    df5b:	mov    BYTE PTR [rsp+0x1d],al
    df5f:	cmp    BYTE PTR [rsp+0x1d],0x0
    df64:	mov    eax,0x431d3a5c
    df69:	mov    ecx,0x2d3f539d
    df6e:	cmovne eax,ecx
    df71:	mov    cl,0x1
    df73:	mov    DWORD PTR [rsp+0x70],ecx
    df77:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    df7c:	mov    eax,0xf562505c
    df81:	mov    BYTE PTR [rsp+0xd],0x1
    df86:	mov    ecx,DWORD PTR [rsp+0x34]
    df8a:	mov    BYTE PTR [rsp+0x12],cl
    df8e:	mov    ecx,DWORD PTR [rsp+0x30]
    df92:	mov    BYTE PTR [rsp+0x11],cl
    df96:	mov    ecx,DWORD PTR [rsp+0x2c]
    df9a:	mov    BYTE PTR [rsp+0x10],cl
    df9e:	mov    ecx,DWORD PTR [rsp+0x28]
    dfa2:	mov    BYTE PTR [rsp+0xf],cl
    dfa6:	mov    ecx,DWORD PTR [rsp+0x24]
    dfaa:	mov    BYTE PTR [rsp+0xe],cl
    dfae:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    dfb3:	mov    eax,0xf562505c
    dfb8:	mov    BYTE PTR [rsp+0xf],0x1
    dfbd:	mov    ecx,DWORD PTR [rsp+0x34]
    dfc1:	mov    BYTE PTR [rsp+0x12],cl
    dfc5:	mov    ecx,DWORD PTR [rsp+0x30]
    dfc9:	mov    BYTE PTR [rsp+0x11],cl
    dfcd:	mov    ecx,DWORD PTR [rsp+0x2c]
    dfd1:	mov    BYTE PTR [rsp+0x10],cl
    dfd5:	mov    ecx,DWORD PTR [rsp+0x24]
    dfd9:	mov    BYTE PTR [rsp+0xe],cl
    dfdd:	mov    ecx,DWORD PTR [rsp+0x20]
    dfe1:	mov    BYTE PTR [rsp+0xd],cl
    dfe5:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    dfea:	mov    edi,0x6
    dfef:	mov    rsi,r12
    dff2:	lea    rdx,[rip+0x1288f]        # 20888 <dlopen@plt+0x4278>
    dff9:	xor    eax,eax
    dffb:	call   1c180 <__android_log_print@plt>
    e000:	mov    eax,0x49cd0b06
    e005:	cs nop WORD PTR [rax+rax*1+0x0]
    e00f:	nop
    e010:	cmp    eax,0xeb54387a
    e015:	jle    e040 <zygisk_module_entry@@Base+0x24c0>
    e017:	cmp    eax,0xf8d6b988
    e01c:	jle    e070 <zygisk_module_entry@@Base+0x24f0>
    e01e:	cmp    eax,0xf8d6b989
    e023:	je     e099 <zygisk_module_entry@@Base+0x2519>
    e025:	cmp    eax,0x49cd0b06
    e02a:	jne    e010 <zygisk_module_entry@@Base+0x2490>
    e02c:	jmp    e46c <zygisk_module_entry@@Base+0x28ec>
    e031:	cs nop WORD PTR [rax+rax*1+0x0]
    e03b:	nop    DWORD PTR [rax+rax*1+0x0]
    e040:	cmp    eax,0x9f83d7ac
    e045:	je     e0ad <zygisk_module_entry@@Base+0x252d>
    e047:	cmp    eax,0xa84f2196
    e04c:	je     dfea <zygisk_module_entry@@Base+0x246a>
    e04e:	cmp    eax,0xcd3ed063
    e053:	jne    e010 <zygisk_module_entry@@Base+0x2490>
    e055:	mov    edi,0x2
    e05a:	mov    rsi,r12
    e05d:	lea    rdx,[rip+0x127cc]        # 20830 <dlopen@plt+0x4220>
    e064:	jmp    dff9 <zygisk_module_entry@@Base+0x2479>
    e066:	cs nop WORD PTR [rax+rax*1+0x0]
    e070:	cmp    eax,0xeb54387b
    e075:	je     e3e0 <zygisk_module_entry@@Base+0x2860>
    e07b:	cmp    eax,0xeecece5c
    e080:	jne    e010 <zygisk_module_entry@@Base+0x2490>
    e082:	cmp    BYTE PTR [rsp+0x13],0x0
    e087:	mov    eax,0xeb54387b
    e08c:	mov    ecx,0xa84f2196
    e091:	cmovne eax,ecx
    e094:	jmp    e010 <zygisk_module_entry@@Base+0x2490>
    e099:	mov    edi,0x6
    e09e:	mov    rsi,r12
    e0a1:	lea    rdx,[rip+0x127a8]        # 20850 <dlopen@plt+0x4240>
    e0a8:	jmp    dff9 <zygisk_module_entry@@Base+0x2479>
    e0ad:	mov    edi,0x2
    e0b2:	mov    rsi,r12
    e0b5:	lea    rdx,[rip+0x127b4]        # 20870 <dlopen@plt+0x4260>
    e0bc:	xor    eax,eax
    e0be:	call   1c180 <__android_log_print@plt>
    e0c3:	mov    edi,0x2
    e0c8:	mov    rsi,r12
    e0cb:	lea    rdx,[rip+0x12790]        # 20862 <dlopen@plt+0x4252>
    e0d2:	xor    eax,eax
    e0d4:	call   1c180 <__android_log_print@plt>
    e0d9:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
    e0de:	cmp    eax,0x19
    e0e1:	setg   BYTE PTR [rsp+0x14]
    e0e6:	mov    eax,0xe973d62e
    e0eb:	jmp    e3d7 <zygisk_module_entry@@Base+0x2857>
    e0f0:	cmp    eax,0xdcd5d9a9
    e0f5:	jg     e130 <zygisk_module_entry@@Base+0x25b0>
    e0f7:	cmp    eax,0xc80e5b30
    e0fc:	jg     e180 <zygisk_module_entry@@Base+0x2600>
    e102:	cmp    eax,0x891848a9
    e107:	je     e298 <zygisk_module_entry@@Base+0x2718>
    e10d:	cmp    eax,0xad1e572b
    e112:	je     e2a5 <zygisk_module_entry@@Base+0x2725>
    e118:	cmp    eax,0xb8ba3b05
    e11d:	je     e3d0 <zygisk_module_entry@@Base+0x2850>
    e123:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e125:	cs nop WORD PTR [rax+rax*1+0x0]
    e12f:	nop
    e130:	cmp    eax,0x1eb0b0c1
    e135:	jg     e1dc <zygisk_module_entry@@Base+0x265c>
    e13b:	cmp    eax,0xdcd5d9aa
    e140:	je     e2b2 <zygisk_module_entry@@Base+0x2732>
    e146:	cmp    eax,0xe973d62e
    e14b:	je     e2f2 <zygisk_module_entry@@Base+0x2772>
    e151:	cmp    eax,0x13640e9
    e156:	jne    e0f0 <zygisk_module_entry@@Base+0x2570>
    e158:	xor    r13d,r13d
    e15b:	mov    edi,0x6
    e160:	mov    rsi,r12
    e163:	lea    rdx,[rip+0x12656]        # 207c0 <dlopen@plt+0x41b0>
    e16a:	xor    eax,eax
    e16c:	call   1c180 <__android_log_print@plt>
    e171:	mov    eax,0x25dcd8c3
    e176:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e17b:	nop    DWORD PTR [rax+rax*1+0x0]
    e180:	cmp    eax,0xc80e5b31
    e185:	je     e309 <zygisk_module_entry@@Base+0x2789>
    e18b:	cmp    eax,0xd1c8e03c
    e190:	je     e354 <zygisk_module_entry@@Base+0x27d4>
    e196:	cmp    eax,0xdc8c6eba
    e19b:	jne    e0f0 <zygisk_module_entry@@Base+0x2570>
    e1a1:	xor    r14d,r14d
    e1a4:	mov    edi,0x6
    e1a9:	mov    rsi,r12
    e1ac:	lea    rdx,[rip+0x125cd]        # 20780 <dlopen@plt+0x4170>
    e1b3:	xor    eax,eax
    e1b5:	call   1c180 <__android_log_print@plt>
    e1ba:	mov    rax,QWORD PTR [r15]
    e1bd:	mov    rdi,r15
    e1c0:	call   QWORD PTR [rax+0x80]
    e1c6:	mov    rax,QWORD PTR [r15]
    e1c9:	mov    rdi,r15
    e1cc:	call   QWORD PTR [rax+0x88]
    e1d2:	mov    eax,0xad1e572b
    e1d7:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e1dc:	cmp    eax,0x1eb0b0c2
    e1e1:	je     e368 <zygisk_module_entry@@Base+0x27e8>
    e1e7:	cmp    eax,0x2740f866
    e1ec:	jne    e3ba <zygisk_module_entry@@Base+0x283a>
    e1f2:	mov    rax,QWORD PTR [r15]
    e1f5:	mov    rdi,r15
    e1f8:	lea    rsi,[rip+0x12561]        # 20760 <dlopen@plt+0x4150>
    e1ff:	call   QWORD PTR [rax+0x30]
    e202:	mov    rbp,QWORD PTR [r15]
    e205:	mov    rdi,r15
    e208:	mov    esi,0x1
    e20d:	mov    rdx,rax
    e210:	xor    ecx,ecx
    e212:	call   QWORD PTR [rbp+0x560]
    e218:	mov    rbp,rax
    e21b:	lea    rbx,[rsp+0x100]
    e223:	mov    QWORD PTR [rsp+0x40],rbx
    e228:	mov    rax,QWORD PTR [rsp+0x40]
    e22d:	mov    rdi,rbx
    e230:	mov    ecx,0x59
    e235:	xor    eax,eax
    e237:	call   1bc60 <decrypt.caf0bee9cc13e6d5@@Base+0x70>
    e23c:	mov    rax,QWORD PTR [r15]
    e23f:	mov    rdi,r15
    e242:	mov    rsi,rbx
    e245:	call   QWORD PTR [rax+0x538]
    e24b:	mov    rbx,QWORD PTR [r15]
    e24e:	mov    rdi,r15
    e251:	mov    rsi,rbp
    e254:	xor    edx,edx
    e256:	mov    rcx,rax
    e259:	call   QWORD PTR [rbx+0x570]
    e25f:	mov    rsi,QWORD PTR [rip+0x131ea]        # 21450 <dlopen@plt+0x4e40>
    e266:	mov    rdx,QWORD PTR [rsp+0x68]
    e26b:	mov    rdi,r15
    e26e:	mov    rcx,rbp
    e271:	xor    eax,eax
    e273:	call   f3a0 <zygisk_module_entry@@Base+0x3820>
    e278:	mov    rax,QWORD PTR [r15]
    e27b:	mov    rdi,r15
    e27e:	call   QWORD PTR [rax+0x720]
    e284:	test   al,al
    e286:	mov    eax,0xdcd5d9aa
    e28b:	mov    ecx,0xb8ba3b05
    e290:	cmove  eax,ecx
    e293:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e298:	mov    eax,0x25dcd8c3
    e29d:	xor    r13d,r13d
    e2a0:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e2a5:	mov    eax,0x25dcd8c3
    e2aa:	mov    r13d,r14d
    e2ad:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e2b2:	mov    DWORD PTR [rsp+0x38],0x0
    e2ba:	mov    edi,0x6
    e2bf:	mov    rsi,r12
    e2c2:	lea    rdx,[rip+0x12457]        # 20720 <dlopen@plt+0x4110>
    e2c9:	xor    eax,eax
    e2cb:	call   1c180 <__android_log_print@plt>
    e2d0:	mov    rax,QWORD PTR [r15]
    e2d3:	mov    rdi,r15
    e2d6:	call   QWORD PTR [rax+0x80]
    e2dc:	mov    rax,QWORD PTR [r15]
    e2df:	mov    rdi,r15
    e2e2:	call   QWORD PTR [rax+0x88]
    e2e8:	mov    eax,0xd1c8e03c
    e2ed:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e2f2:	cmp    BYTE PTR [rsp+0x14],0x0
    e2f7:	mov    eax,0x891848a9
    e2fc:	mov    ecx,0xc80e5b31
    e301:	cmovne eax,ecx
    e304:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e309:	mov    rbx,QWORD PTR [rsp+0x50]
    e30e:	mov    rdi,rbx
    e311:	mov    rsi,r15
    e314:	call   10ff0 <decrypt.9b9a9e2b0a436510@@Base+0x70>
    e319:	mov    rdi,rbx
    e31c:	mov    rsi,r15
    e31f:	lea    rdx,[rip+0x124da]        # 20800 <dlopen@plt+0x41f0>
    e326:	call   11b00 <decrypt.9b9a9e2b0a436510@@Base+0xb80>
    e32b:	mov    QWORD PTR [rsp+0x60],rax
    e330:	mov    rax,QWORD PTR [rsp+0x60]
    e335:	mov    QWORD PTR [rip+0x13114],rax        # 21450 <dlopen@plt+0x4e40>
    e33c:	cmp    QWORD PTR [rsp+0x60],0x0
    e342:	mov    eax,0x1eb0b0c2
    e347:	mov    ecx,0x13640e9
    e34c:	cmove  eax,ecx
    e34f:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e354:	mov    rax,QWORD PTR [rsp+0x40]
    e359:	mov    eax,0xad1e572b
    e35e:	mov    r14d,DWORD PTR [rsp+0x38]
    e363:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e368:	mov    rsi,QWORD PTR [rsp+0x60]
    e36d:	mov    rax,QWORD PTR [r15]
    e370:	mov    rdi,r15
    e373:	call   QWORD PTR [rax+0xa8]
    e379:	mov    QWORD PTR [rip+0x130d0],rax        # 21450 <dlopen@plt+0x4e40>
    e380:	mov    rbp,QWORD PTR [r15]
    e383:	mov    rdi,r15
    e386:	mov    rsi,rax
    e389:	lea    rdx,[rip+0x12427]        # 207b7 <dlopen@plt+0x41a7>
    e390:	lea    rcx,[rip+0x12409]        # 207a0 <dlopen@plt+0x4190>
    e397:	call   QWORD PTR [rbp+0x388]
    e39d:	mov    QWORD PTR [rsp+0x68],rax
    e3a2:	cmp    QWORD PTR [rsp+0x68],0x0
    e3a8:	mov    eax,0x2740f866
    e3ad:	mov    ecx,0xdc8c6eba
    e3b2:	cmove  eax,ecx
    e3b5:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e3ba:	cmp    eax,0x25dcd8c3
    e3bf:	jne    e0f0 <zygisk_module_entry@@Base+0x2570>
    e3c5:	jmp    e3fb <zygisk_module_entry@@Base+0x287b>
    e3c7:	nop    WORD PTR [rax+rax*1+0x0]
    e3d0:	mov    eax,0xd1c8e03c
    e3d5:	mov    cl,0x1
    e3d7:	mov    DWORD PTR [rsp+0x38],ecx
    e3db:	jmp    e0f0 <zygisk_module_entry@@Base+0x2570>
    e3e0:	mov    rax,QWORD PTR [rsp+0x50]
    e3e5:	cmp    QWORD PTR [rax],0x0
    e3e9:	mov    eax,0x9f83d7ac
    e3ee:	mov    ecx,0xa84f2196
    e3f3:	cmove  eax,ecx
    e3f6:	jmp    e010 <zygisk_module_entry@@Base+0x2490>
    e3fb:	test   r13b,0x1
    e3ff:	mov    eax,0xf8d6b989
    e404:	mov    ecx,0xcd3ed063
    e409:	cmovne eax,ecx
    e40c:	lea    rbp,[rip+0x11b9d]        # 1ffb0 <dlopen@plt+0x39a0>
    e413:	jmp    e010 <zygisk_module_entry@@Base+0x2490>
    e418:	mov    eax,0x795a86be
    e41d:	mov    DWORD PTR [rsp+0x4c],0x0
    e425:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    e42a:	mov    rax,QWORD PTR [rsp+0xc0]
    e432:	mov    eax,0x683ac665
    e437:	mov    cl,BYTE PTR [rsp+0x12]
    e43b:	mov    BYTE PTR [rsp+0x1b],cl
    e43f:	mov    cl,BYTE PTR [rsp+0x11]
    e443:	mov    BYTE PTR [rsp+0x1a],cl
    e447:	mov    cl,BYTE PTR [rsp+0x10]
    e44b:	mov    BYTE PTR [rsp+0x19],cl
    e44f:	mov    cl,BYTE PTR [rsp+0xf]
    e453:	mov    BYTE PTR [rsp+0x18],cl
    e457:	mov    cl,BYTE PTR [rsp+0xe]
    e45b:	mov    BYTE PTR [rsp+0x17],cl
    e45f:	mov    cl,BYTE PTR [rsp+0xd]
    e463:	mov    BYTE PTR [rsp+0x16],cl
    e467:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    e46c:	mov    eax,0x89728d1f
    e471:	mov    DWORD PTR [rsp+0x74],0x0
    e479:	jmp    c8e0 <zygisk_module_entry@@Base+0xd60>
    e47e:	mov    eax,ecx
    e480:	cmp    ecx,0xa714e373
    e486:	jne    c8e0 <zygisk_module_entry@@Base+0xd60>
    e48c:	mov    al,BYTE PTR [rsp+0x15]
    e490:	and    al,0x1
    e492:	mov    BYTE PTR [rsp+0x1c],al
    e496:	mov    al,BYTE PTR [rsp+0x1c]
    e49a:	mov    eax,0x51bc43ef
    e49f:	mov    ebx,0xc36687b5
    e4a4:	mov    ebp,0xbbc77d9b
    e4a9:	nop    DWORD PTR [rax+0x0]
    e4b0:	cmp    eax,0x8145e30d
    e4b5:	je     e56f <zygisk_module_entry@@Base+0x29ef>
    e4bb:	cmp    eax,0xbbc77d9b
    e4c0:	je     e4d8 <zygisk_module_entry@@Base+0x2958>
    e4c2:	cmp    eax,0x51bc43ef
    e4c7:	jne    e4b0 <zygisk_module_entry@@Base+0x2930>
    e4c9:	cmp    BYTE PTR [rsp+0x1c],0x0
    e4ce:	mov    eax,0x8145e30d
    e4d3:	cmovne eax,ebp
    e4d6:	jmp    e4b0 <zygisk_module_entry@@Base+0x2930>
    e4d8:	mov    rax,QWORD PTR [rsp+0xe0]
    e4e0:	mov    rax,QWORD PTR [rax+0x8]
    e4e4:	mov    rax,QWORD PTR [rax]
    e4e7:	mov    QWORD PTR [rsp+0xc8],rax
    e4ef:	mov    rax,QWORD PTR [rsp+0xc8]
    e4f7:	mov    rax,QWORD PTR [rax+0x38]
    e4fb:	mov    QWORD PTR [rsp+0x100],rax
    e503:	cmp    QWORD PTR [rsp+0x100],0x0
    e50c:	setne  BYTE PTR [rsp+0x40]
    e511:	mov    eax,0x70833dc7
    e516:	cs nop WORD PTR [rax+rax*1+0x0]
    e520:	cmp    eax,0xc36687b5
    e525:	je     e544 <zygisk_module_entry@@Base+0x29c4>
    e527:	cmp    eax,0xd211848e
    e52c:	je     e565 <zygisk_module_entry@@Base+0x29e5>
    e52e:	cmp    eax,0x70833dc7
    e533:	jne    e520 <zygisk_module_entry@@Base+0x29a0>
    e535:	cmp    BYTE PTR [rsp+0x40],0x0
    e53a:	mov    eax,0xd211848e
    e53f:	cmovne eax,ebx
    e542:	jmp    e520 <zygisk_module_entry@@Base+0x29a0>
    e544:	mov    rax,QWORD PTR [rsp+0xc8]
    e54c:	mov    rdi,QWORD PTR [rax]
    e54f:	mov    rax,QWORD PTR [rsp+0x100]
    e557:	mov    esi,0x1
    e55c:	call   rax
    e55e:	mov    eax,0xd211848e
    e563:	jmp    e520 <zygisk_module_entry@@Base+0x29a0>
    e565:	mov    eax,0x8145e30d
    e56a:	jmp    e4b0 <zygisk_module_entry@@Base+0x2930>
    e56f:	add    rsp,0x148
    e576:	pop    rbx
    e577:	pop    r12
    e579:	pop    r13
    e57b:	pop    r14
    e57d:	pop    r15
    e57f:	pop    rbp
    e580:	ret
    e581:	int3
    e582:	int3
    e583:	int3
    e584:	int3
    e585:	int3
    e586:	int3
    e587:	int3
    e588:	int3
    e589:	int3
    e58a:	int3
    e58b:	int3
    e58c:	int3
    e58d:	int3
    e58e:	int3
    e58f:	int3
    e590:	push   rbp
    e591:	push   r15
    e593:	push   r14
    e595:	push   rbx
    e596:	sub    rsp,0x28
    e59a:	mov    rbx,rdi
    e59d:	mov    rax,QWORD PTR [rdi+0x8]
    e5a1:	mov    rax,QWORD PTR [rax]
    e5a4:	mov    QWORD PTR [rsp+0x18],rax
    e5a9:	mov    rax,QWORD PTR [rsp+0x18]
    e5ae:	mov    rax,QWORD PTR [rax+0x30]
    e5b2:	mov    QWORD PTR [rsp+0x10],rax
    e5b7:	cmp    QWORD PTR [rsp+0x10],0x0
    e5bd:	setne  BYTE PTR [rsp+0xc]
    e5c2:	mov    ecx,0x4ce5edd9
    e5c7:	mov    ebp,0x854390a6
    e5cc:	nop    DWORD PTR [rax+0x0]
    e5d0:	cmp    ecx,0x854390a6
    e5d6:	je     e5fc <zygisk_module_entry@@Base+0x2a7c>
    e5d8:	cmp    ecx,0xa38504ac
    e5de:	je     e612 <zygisk_module_entry@@Base+0x2a92>
    e5e0:	cmp    ecx,0x4ce5edd9
    e5e6:	jne    e5d0 <zygisk_module_entry@@Base+0x2a50>
    e5e8:	cmp    BYTE PTR [rsp+0xc],0x0
    e5ed:	mov    ecx,0xa38504ac
    e5f2:	cmovne ecx,ebp
    e5f5:	mov    eax,0xffffffff
    e5fa:	jmp    e5d0 <zygisk_module_entry@@Base+0x2a50>
    e5fc:	mov    rax,QWORD PTR [rsp+0x18]
    e601:	mov    rdi,QWORD PTR [rax]
    e604:	mov    rax,QWORD PTR [rsp+0x10]
    e609:	call   rax
    e60b:	mov    ecx,0xa38504ac
    e610:	jmp    e5d0 <zygisk_module_entry@@Base+0x2a50>
    e612:	mov    DWORD PTR [rsp+0x20],eax
    e616:	cmp    eax,0xffffffff
    e619:	sete   BYTE PTR [rsp+0x10]
    e61e:	mov    eax,0xc1bfdad3
    e623:	lea    r14,[rip+0x10dc6]        # 1f3f0 <dlopen@plt+0x2de0>
    e62a:	lea    r15,[rip+0x10d2f]        # 1f360 <dlopen@plt+0x2d50>
    e631:	mov    ebp,0x71acf4c
    e636:	cs nop WORD PTR [rax+rax*1+0x0]
    e640:	cmp    eax,0xb893c554
    e645:	je     e67d <zygisk_module_entry@@Base+0x2afd>
    e647:	cmp    eax,0x71acf4c
    e64c:	je     e664 <zygisk_module_entry@@Base+0x2ae4>
    e64e:	cmp    eax,0xc1bfdad3
    e653:	jne    e640 <zygisk_module_entry@@Base+0x2ac0>
    e655:	cmp    BYTE PTR [rsp+0x10],0x0
    e65a:	mov    eax,0xb893c554
    e65f:	cmovne eax,ebp
    e662:	jmp    e640 <zygisk_module_entry@@Base+0x2ac0>
    e664:	mov    edi,0x6
    e669:	mov    rsi,r14
    e66c:	mov    rdx,r15
    e66f:	xor    eax,eax
    e671:	call   1c180 <__android_log_print@plt>
    e676:	mov    eax,0xb893c554
    e67b:	jmp    e640 <zygisk_module_entry@@Base+0x2ac0>
    e67d:	lea    rbp,[rsp+0x20]
    e682:	mov    rdi,rbp
    e685:	call   f430 <zygisk_module_entry@@Base+0x38b0>
    e68a:	mov    QWORD PTR [rbx+0x218],rax
    e691:	mov    QWORD PTR [rsp+0x10],rbp
    e696:	mov    rax,QWORD PTR [rsp+0x10]
    e69b:	mov    eax,DWORD PTR [rax]
    e69d:	mov    DWORD PTR [rsp+0xc],eax
    e6a1:	mov    eax,DWORD PTR [rsp+0xc]
    e6a5:	cmp    eax,0xffffffff
    e6a8:	setne  BYTE PTR [rsp+0xa]
    e6ad:	mov    eax,0x2cc0503a
    e6b2:	lea    r14,[rsp+0x18]
    e6b7:	mov    r15d,0xbcd83cc2
    e6bd:	mov    ebx,0xdbeabcc6
    e6c2:	cs nop WORD PTR [rax+rax*1+0x0]
    e6cc:	nop    DWORD PTR [rax+0x0]
    e6d0:	cmp    eax,0xdbeabcc6
    e6d5:	je     e6f8 <zygisk_module_entry@@Base+0x2b78>
    e6d7:	cmp    eax,0x249d539a
    e6dc:	je     e761 <zygisk_module_entry@@Base+0x2be1>
    e6e2:	cmp    eax,0x2cc0503a
    e6e7:	jne    e6d0 <zygisk_module_entry@@Base+0x2b50>
    e6e9:	cmp    BYTE PTR [rsp+0xa],0x0
    e6ee:	mov    eax,0x249d539a
    e6f3:	cmovne eax,ebx
    e6f6:	jmp    e6d0 <zygisk_module_entry@@Base+0x2b50>
    e6f8:	mov    ebp,DWORD PTR [rsp+0xc]
    e6fc:	mov    DWORD PTR [rsp+0x18],0x0
    e704:	test   ebp,ebp
    e706:	sets   BYTE PTR [rsp+0xb]
    e70b:	mov    eax,0x4635061
    e710:	cmp    eax,0x91342d06
    e715:	je     e735 <zygisk_module_entry@@Base+0x2bb5>
    e717:	cmp    eax,0xbcd83cc2
    e71c:	je     e74b <zygisk_module_entry@@Base+0x2bcb>
    e71e:	cmp    eax,0x4635061
    e723:	jne    e710 <zygisk_module_entry@@Base+0x2b90>
    e725:	cmp    BYTE PTR [rsp+0xb],0x0
    e72a:	mov    eax,0x91342d06
    e72f:	cmovne eax,r15d
    e733:	jmp    e710 <zygisk_module_entry@@Base+0x2b90>
    e735:	mov    edx,0x4
    e73a:	mov    edi,ebp
    e73c:	mov    rsi,r14
    e73f:	call   102e0 <decrypt.9964d1f98681760d@@Base+0x570>
    e744:	mov    eax,0xbcd83cc2
    e749:	jmp    e710 <zygisk_module_entry@@Base+0x2b90>
    e74b:	mov    rax,QWORD PTR [rsp+0x10]
    e750:	mov    edi,DWORD PTR [rax]
    e752:	call   1c370 <close@plt>
    e757:	mov    eax,0x249d539a
    e75c:	jmp    e6d0 <zygisk_module_entry@@Base+0x2b50>
    e761:	add    rsp,0x28
    e765:	pop    rbx
    e766:	pop    r14
    e768:	pop    r15
    e76a:	pop    rbp
    e76b:	ret
    e76c:	int3
    e76d:	int3
    e76e:	int3
    e76f:	int3
    e770:	push   rbp
    e771:	push   r15
    e773:	push   r14
    e775:	push   r13
    e777:	push   r12
    e779:	push   rbx
    e77a:	sub    rsp,0xb8
    e781:	mov    rbp,rdi
    e784:	lea    rdi,[rip+0x10bb5]        # 1f340 <dlopen@plt+0x2d30>
    e78b:	call   1c410 <__system_property_find@plt>
    e790:	test   rax,rax
    e793:	setne  BYTE PTR [rsp+0xc]
    e798:	mov    eax,0xf18bb0d0
    e79d:	lea    r13,[rip+0x10b42]        # 1f2e6 <dlopen@plt+0x2cd6>
    e7a4:	mov    r12d,0x70b63875
    e7aa:	nop    WORD PTR [rax+rax*1+0x0]
    e7b0:	cmp    eax,0x70b63875
    e7b5:	je     e7d5 <zygisk_module_entry@@Base+0x2c55>
    e7b7:	cmp    eax,0x34fac024
    e7bc:	je     e83a <zygisk_module_entry@@Base+0x2cba>
    e7be:	cmp    eax,0xf18bb0d0
    e7c3:	jne    e7b0 <zygisk_module_entry@@Base+0x2c30>
    e7c5:	cmp    BYTE PTR [rsp+0xc],0x0
    e7ca:	mov    eax,0x34fac024
    e7cf:	cmovne eax,r12d
    e7d3:	jmp    e7b0 <zygisk_module_entry@@Base+0x2c30>
    e7d5:	mov    rdi,QWORD PTR [rbp+0x10]
    e7d9:	mov    rax,QWORD PTR [rdi]
    e7dc:	lea    rsi,[rip+0x10b3d]        # 1f320 <dlopen@plt+0x2d10>
    e7e3:	call   QWORD PTR [rax+0x30]
    e7e6:	mov    rbx,rax
    e7e9:	mov    rdi,QWORD PTR [rbp+0x10]
    e7ed:	mov    rax,QWORD PTR [rdi]
    e7f0:	mov    rsi,rbx
    e7f3:	lea    rdx,[rip+0x10b1c]        # 1f316 <dlopen@plt+0x2d06>
    e7fa:	lea    rcx,[rip+0x10aff]        # 1f300 <dlopen@plt+0x2cf0>
    e801:	call   QWORD PTR [rax+0x388]
    e807:	mov    r14,rax
    e80a:	mov    r15,QWORD PTR [rbp+0x10]
    e80e:	mov    rax,QWORD PTR [r15]
    e811:	mov    rdi,r15
    e814:	mov    rsi,r13
    e817:	call   QWORD PTR [rax+0x538]
    e81d:	mov    rdi,r15
    e820:	mov    rsi,rbx
    e823:	mov    rdx,r14
    e826:	mov    rcx,rax
    e829:	xor    eax,eax
    e82b:	call   f3a0 <zygisk_module_entry@@Base+0x3820>
    e830:	mov    eax,0x34fac024
    e835:	jmp    e7b0 <zygisk_module_entry@@Base+0x2c30>
    e83a:	mov    r12,QWORD PTR [rbp+0x10]
    e83e:	mov    rax,QWORD PTR [rbp+0x218]
    e845:	test   rax,rax
    e848:	sete   BYTE PTR [rsp+0xd]
    e84d:	lea    rcx,[rax+0x18]
    e851:	mov    QWORD PTR [rsp+0x68],rcx
    e856:	mov    QWORD PTR [rsp+0x60],rax
    e85b:	lea    r14,[rax+0x20]
    e85f:	mov    eax,0x82b51c65
    e864:	lea    r15,[rip+0x11a15]        # 20280 <dlopen@plt+0x3c70>
    e86b:	lea    rbx,[rip+0x1194e]        # 201c0 <dlopen@plt+0x3bb0>
    e872:	lea    r13,[rip+0x11977]        # 201f0 <dlopen@plt+0x3be0>
    e879:	nop    DWORD PTR [rax+0x0]
    e880:	cmp    eax,0xef38d7cc
    e885:	jle    eb50 <zygisk_module_entry@@Base+0x2fd0>
    e88b:	cmp    eax,0x55a0ab50
    e890:	jg     f130 <zygisk_module_entry@@Base+0x35b0>
    e896:	cmp    eax,0xef38d7cd
    e89b:	je     f161 <zygisk_module_entry@@Base+0x35e1>
    e8a1:	cmp    eax,0x2cd17849
    e8a6:	jne    e880 <zygisk_module_entry@@Base+0x2d00>
    e8a8:	mov    edi,0x2
    e8ad:	mov    rsi,r15
    e8b0:	lea    rdx,[rip+0x11969]        # 20220 <dlopen@plt+0x3c10>
    e8b7:	xor    eax,eax
    e8b9:	call   1c180 <__android_log_print@plt>
    e8be:	mov    rax,QWORD PTR [r12]
    e8c2:	mov    rdi,r12
    e8c5:	lea    rsi,[rsp+0x48]
    e8ca:	call   QWORD PTR [rax+0x6d8]
    e8d0:	mov    rax,QWORD PTR [rsp+0x48]
    e8d5:	mov    QWORD PTR [rsp+0x28],rax
    e8da:	lea    rax,[rsp+0x50]
    e8df:	mov    QWORD PTR [rsp+0x40],rax
    e8e4:	mov    rax,QWORD PTR [rsp+0x40]
    e8e9:	mov    rax,QWORD PTR [r12]
    e8ed:	mov    rdi,r12
    e8f0:	lea    rsi,[rip+0x11a59]        # 20350 <dlopen@plt+0x3d40>
    e8f7:	call   QWORD PTR [rax+0x30]
    e8fa:	mov    QWORD PTR [rsp+0x50],r12
    e8ff:	mov    QWORD PTR [rsp+0x58],rax
    e904:	mov    rbp,QWORD PTR [r12]
    e908:	mov    rdi,r12
    e90b:	mov    rsi,rax
    e90e:	lea    rdx,[rip+0x11a29]        # 2033e <dlopen@plt+0x3d2e>
    e915:	lea    rcx,[rip+0x11a1a]        # 20336 <dlopen@plt+0x3d26>
    e91c:	call   QWORD PTR [rbp+0x108]
    e922:	mov    QWORD PTR [rip+0x12317],rax        # 20c40 <dlopen@plt+0x4630>
    e929:	mov    r15,QWORD PTR [r12]
    e92d:	mov    QWORD PTR [rip+0x12314],r15        # 20c48 <dlopen@plt+0x4638>
    e934:	mov    rax,QWORD PTR [r15+0x130]
    e93b:	mov    QWORD PTR [rip+0x1230e],rax        # 20c50 <dlopen@plt+0x4640>
    e942:	mov    edi,0x748
    e947:	call   1c1a0 <malloc@plt>
    e94c:	mov    rbp,rax
    e94f:	mov    edx,0x748
    e954:	mov    rdi,rax
    e957:	xor    esi,esi
    e959:	call   1c3e0 <memset@plt>
    e95e:	mov    QWORD PTR [rip+0x122f3],rbp        # 20c58 <dlopen@plt+0x4648>
    e965:	mov    edx,0x748
    e96a:	mov    rdi,rbp
    e96d:	mov    rsi,r15
    e970:	call   1c400 <memcpy@plt>
    e975:	lea    rax,[rip+0x8384]        # 16d00 <decrypt.e9e6034e1c1a4091@@Base+0x70>
    e97c:	mov    QWORD PTR [rbp+0x130],rax
    e983:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
    e988:	cmp    eax,0x1a
    e98b:	setl   BYTE PTR [rsp+0x38]
    e990:	mov    eax,0x1be65845
    e995:	cs nop WORD PTR [rax+rax*1+0x0]
    e99f:	nop
    e9a0:	cmp    eax,0x1be65844
    e9a5:	jle    ea90 <zygisk_module_entry@@Base+0x2f10>
    e9ab:	cmp    eax,0x5badad4f
    e9b0:	jg     eac0 <zygisk_module_entry@@Base+0x2f40>
    e9b6:	cmp    eax,0x1be65845
    e9bb:	je     eaf1 <zygisk_module_entry@@Base+0x2f71>
    e9c1:	cmp    eax,0x222ee87b
    e9c6:	jne    e9a0 <zygisk_module_entry@@Base+0x2e20>
    e9c8:	lea    rax,[rsp+0x70]
    e9cd:	mov    QWORD PTR [rsp+0x10],rax
    e9d2:	mov    rax,QWORD PTR [rsp+0x10]
    e9d7:	mov    rax,QWORD PTR [rsp+0x10]
    e9dc:	xorps  xmm0,xmm0
    e9df:	movups XMMWORD PTR [rax+0x10],xmm0
    e9e3:	movups XMMWORD PTR [rax+0x20],xmm0
    e9e7:	movups XMMWORD PTR [rax],xmm0
    e9ea:	mov    BYTE PTR [rsp+0x30],0x1
    e9ef:	mov    eax,0xbecfef0e
    e9f4:	cs nop WORD PTR [rax+rax*1+0x0]
    e9fe:	xchg   ax,ax
    ea00:	cmp    eax,0xc16a620a
    ea05:	jle    ea30 <zygisk_module_entry@@Base+0x2eb0>
    ea07:	cmp    eax,0xd6f397a9
    ea0c:	je     ea52 <zygisk_module_entry@@Base+0x2ed2>
    ea0e:	cmp    eax,0x1e7f4e73
    ea13:	je     eb22 <zygisk_module_entry@@Base+0x2fa2>
    ea19:	cmp    eax,0xc16a620b
    ea1e:	jne    ea00 <zygisk_module_entry@@Base+0x2e80>
    ea20:	jmp    f398 <zygisk_module_entry@@Base+0x3818>
    ea25:	cs nop WORD PTR [rax+rax*1+0x0]
    ea2f:	nop
    ea30:	cmp    eax,0x87c77b1f
    ea35:	je     ea60 <zygisk_module_entry@@Base+0x2ee0>
    ea37:	cmp    eax,0xbecfef0e
    ea3c:	jne    ea00 <zygisk_module_entry@@Base+0x2e80>
    ea3e:	cmp    BYTE PTR [rsp+0x30],0x0
    ea43:	mov    eax,0x87c77b1f
    ea48:	mov    ecx,0xd6f397a9
    ea4d:	cmovne eax,ecx
    ea50:	jmp    ea00 <zygisk_module_entry@@Base+0x2e80>
    ea52:	mov    WORD PTR [rsp+0x70],0x8
    ea59:	mov    eax,0x87c77b1f
    ea5e:	jmp    ea00 <zygisk_module_entry@@Base+0x2e80>
    ea60:	lea    rax,[rip+0x11839]        # 202a0 <dlopen@plt+0x3c90>
    ea67:	mov    QWORD PTR [rsp+0x90],rax
    ea6f:	lea    rdi,[rip+0x85da]        # 17050 <decrypt.e9e6034e1c1a4091@@Base+0x3c0>
    ea76:	lea    rsi,[rsp+0x70]
    ea7b:	call   1c420 <dl_iterate_phdr@plt>
    ea80:	mov    eax,0x1e7f4e73
    ea85:	jmp    ea00 <zygisk_module_entry@@Base+0x2e80>
    ea8a:	nop    WORD PTR [rax+rax*1+0x0]
    ea90:	cmp    eax,0x9c5ae677
    ea95:	je     eb08 <zygisk_module_entry@@Base+0x2f88>
    ea97:	cmp    eax,0xac85b059
    ea9c:	je     eb15 <zygisk_module_entry@@Base+0x2f95>
    ea9e:	cmp    eax,0xee3377cd
    eaa3:	jne    e9a0 <zygisk_module_entry@@Base+0x2e20>
    eaa9:	mov    eax,0x5badad50
    eaae:	xor    ebp,ebp
    eab0:	jmp    e9a0 <zygisk_module_entry@@Base+0x2e20>
    eab5:	cs nop WORD PTR [rax+rax*1+0x0]
    eabf:	nop
    eac0:	cmp    eax,0x5badad50
    eac5:	je     f1a9 <zygisk_module_entry@@Base+0x3629>
    eacb:	cmp    eax,0x785ee6b1
    ead0:	jne    e9a0 <zygisk_module_entry@@Base+0x2e20>
    ead6:	mov    rdi,QWORD PTR [rip+0x1217b]        # 20c58 <dlopen@plt+0x4648>
    eadd:	mov    rax,QWORD PTR [rsp+0x18]
    eae2:	call   rax
    eae4:	mov    eax,0xac85b059
    eae9:	mov    r15b,0x1
    eaec:	jmp    e9a0 <zygisk_module_entry@@Base+0x2e20>
    eaf1:	cmp    BYTE PTR [rsp+0x38],0x0
    eaf6:	mov    eax,0x222ee87b
    eafb:	mov    ecx,0xee3377cd
    eb00:	cmovne eax,ecx
    eb03:	jmp    e9a0 <zygisk_module_entry@@Base+0x2e20>
    eb08:	mov    eax,0xac85b059
    eb0d:	xor    r15d,r15d
    eb10:	jmp    e9a0 <zygisk_module_entry@@Base+0x2e20>
    eb15:	mov    eax,0x5badad50
    eb1a:	mov    ebp,r15d
    eb1d:	jmp    e9a0 <zygisk_module_entry@@Base+0x2e20>
    eb22:	mov    rax,QWORD PTR [rsp+0x88]
    eb2a:	mov    rcx,QWORD PTR [rsp+0x10]
    eb2f:	mov    QWORD PTR [rsp+0x18],rax
    eb34:	cmp    QWORD PTR [rsp+0x18],0x0
    eb3a:	mov    eax,0x785ee6b1
    eb3f:	mov    ecx,0x9c5ae677
    eb44:	cmove  eax,ecx
    eb47:	jmp    e9a0 <zygisk_module_entry@@Base+0x2e20>
    eb4c:	nop    DWORD PTR [rax+0x0]
    eb50:	cmp    eax,0x82b51c65
    eb55:	je     f172 <zygisk_module_entry@@Base+0x35f2>
    eb5b:	cmp    eax,0xd3ac9542
    eb60:	je     f189 <zygisk_module_entry@@Base+0x3609>
    eb66:	cmp    eax,0xeee2a560
    eb6b:	jne    e880 <zygisk_module_entry@@Base+0x2d00>
    eb71:	mov    edi,0x2
    eb76:	mov    rsi,r15
    eb79:	lea    rdx,[rip+0x116e0]        # 20260 <dlopen@plt+0x3c50>
    eb80:	xor    eax,eax
    eb82:	call   1c180 <__android_log_print@plt>
    eb87:	mov    edi,0x2
    eb8c:	mov    rsi,r15
    eb8f:	lea    rdx,[rip+0x116bc]        # 20252 <dlopen@plt+0x3c42>
    eb96:	xor    eax,eax
    eb98:	call   1c180 <__android_log_print@plt>
    eb9d:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
    eba2:	cmp    eax,0x1a
    eba5:	setl   BYTE PTR [rsp+0xe]
    ebaa:	mov    eax,0x76f57a5d
    ebaf:	mov    DWORD PTR [rsp+0x20],ecx
    ebb3:	mov    DWORD PTR [rsp+0x28],ecx
    ebb7:	jmp    ebc7 <zygisk_module_entry@@Base+0x3047>
    ebb9:	nop    DWORD PTR [rax+0x0]
    ebc0:	mov    eax,0x6b6df73c
    ebc5:	mov    cl,0x1
    ebc7:	mov    DWORD PTR [rsp+0x24],ecx
    ebcb:	nop    DWORD PTR [rax+rax*1+0x0]
    ebd0:	cmp    eax,0x176a5614
    ebd5:	jg     ec10 <zygisk_module_entry@@Base+0x3090>
    ebd7:	cmp    eax,0xc3913c58
    ebdc:	jle    edb0 <zygisk_module_entry@@Base+0x3230>
    ebe2:	cmp    eax,0xf473b1d8
    ebe7:	jg     ee68 <zygisk_module_entry@@Base+0x32e8>
    ebed:	cmp    eax,0xc3913c59
    ebf2:	je     eef9 <zygisk_module_entry@@Base+0x3379>
    ebf8:	cmp    eax,0xd19fa25e
    ebfd:	jne    ebd0 <zygisk_module_entry@@Base+0x3050>
    ebff:	mov    eax,0x176a5615
    ec04:	mov    ecx,DWORD PTR [rsp+0x28]
    ec08:	mov    DWORD PTR [rsp+0x20],ecx
    ec0c:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    ec0e:	xchg   ax,ax
    ec10:	cmp    eax,0x6b6df73b
    ec15:	jg     ee30 <zygisk_module_entry@@Base+0x32b0>
    ec1b:	cmp    eax,0x576a28c0
    ec20:	jle    ee9a <zygisk_module_entry@@Base+0x331a>
    ec26:	cmp    eax,0x576a28c1
    ec2b:	je     ebc0 <zygisk_module_entry@@Base+0x3040>
    ec2d:	cmp    eax,0x6122123e
    ec32:	jne    ebd0 <zygisk_module_entry@@Base+0x3050>
    ec34:	mov    rax,QWORD PTR [rsp+0x68]
    ec39:	mov    QWORD PTR [rsp+0x40],rax
    ec3e:	mov    rax,QWORD PTR [rsp+0x40]
    ec43:	mov    rax,QWORD PTR [rax]
    ec46:	mov    QWORD PTR [rsp+0x18],rax
    ec4b:	cmp    QWORD PTR [rsp+0x18],0x0
    ec51:	setne  BYTE PTR [rsp+0xf]
    ec56:	mov    eax,0x716ce735
    ec5b:	jmp    ec70 <zygisk_module_entry@@Base+0x30f0>
    ec5d:	mov    rax,QWORD PTR [rsp+0x40]
    ec62:	mov    QWORD PTR [rax],r15
    ec65:	mov    eax,0xb2f12886
    ec6a:	xor    ebp,ebp
    ec6c:	nop    DWORD PTR [rax+0x0]
    ec70:	cmp    eax,0xc964c3a4
    ec75:	jg     ecb0 <zygisk_module_entry@@Base+0x3130>
    ec77:	cmp    eax,0xc75138f7
    ec7c:	jg     ece0 <zygisk_module_entry@@Base+0x3160>
    ec7e:	cmp    eax,0x9ed9a932
    ec83:	je     ed49 <zygisk_module_entry@@Base+0x31c9>
    ec89:	cmp    eax,0xb2f12886
    ec8e:	jne    ed86 <zygisk_module_entry@@Base+0x3206>
    ec94:	mov    rdi,rbx
    ec97:	call   1c1b0 <strdup@plt>
    ec9c:	mov    rbp,rax
    ec9f:	mov    eax,0x9ed00114
    eca4:	jmp    ec70 <zygisk_module_entry@@Base+0x30f0>
    eca6:	cs nop WORD PTR [rax+rax*1+0x0]
    ecb0:	cmp    eax,0xdfb82b4d
    ecb5:	jg     ed20 <zygisk_module_entry@@Base+0x31a0>
    ecb7:	cmp    eax,0xc964c3a5
    ecbc:	je     ed5d <zygisk_module_entry@@Base+0x31dd>
    ecc2:	cmp    eax,0xca2fd44b
    ecc7:	jne    ec70 <zygisk_module_entry@@Base+0x30f0>
    ecc9:	mov    eax,0xc964c3a5
    ecce:	xor    r15d,r15d
    ecd1:	jmp    ec70 <zygisk_module_entry@@Base+0x30f0>
    ecd3:	cs nop WORD PTR [rax+rax*1+0x0]
    ecdd:	nop    DWORD PTR [rax]
    ece0:	cmp    eax,0xc75138f8
    ece5:	je     ec5d <zygisk_module_entry@@Base+0x30dd>
    eceb:	cmp    eax,0xc886afff
    ecf0:	jne    ec70 <zygisk_module_entry@@Base+0x30f0>
    ecf6:	mov    QWORD PTR [rsp+0x10],r14
    ecfb:	mov    rax,QWORD PTR [rsp+0x10]
    ed00:	mov    rax,QWORD PTR [rax]
    ed03:	mov    QWORD PTR [rsp+0x50],rax
    ed08:	cmp    QWORD PTR [rsp+0x50],0x0
    ed0e:	mov    eax,0xdfb82b4e
    ed13:	mov    ecx,0xca2fd44b
    ed18:	cmove  eax,ecx
    ed1b:	jmp    ec70 <zygisk_module_entry@@Base+0x30f0>
    ed20:	cmp    eax,0xdfb82b4e
    ed25:	je     ed72 <zygisk_module_entry@@Base+0x31f2>
    ed27:	cmp    eax,0x716ce735
    ed2c:	jne    ec70 <zygisk_module_entry@@Base+0x30f0>
    ed32:	cmp    BYTE PTR [rsp+0xf],0x0
    ed37:	mov    eax,0xc886afff
    ed3c:	mov    ecx,0x9ed9a932
    ed41:	cmovne eax,ecx
    ed44:	jmp    ec70 <zygisk_module_entry@@Base+0x30f0>
    ed49:	mov    rdi,QWORD PTR [rsp+0x18]
    ed4e:	call   1c1e0 <free@plt>
    ed53:	mov    eax,0xc886afff
    ed58:	jmp    ec70 <zygisk_module_entry@@Base+0x30f0>
    ed5d:	mov    rdi,r13
    ed60:	call   1c1b0 <strdup@plt>
    ed65:	mov    r15,rax
    ed68:	mov    eax,0xc75138f8
    ed6d:	jmp    ec70 <zygisk_module_entry@@Base+0x30f0>
    ed72:	mov    rdi,QWORD PTR [rsp+0x50]
    ed77:	call   1c1e0 <free@plt>
    ed7c:	mov    eax,0xca2fd44b
    ed81:	jmp    ec70 <zygisk_module_entry@@Base+0x30f0>
    ed86:	cmp    eax,0x9ed00114
    ed8b:	jne    ec70 <zygisk_module_entry@@Base+0x30f0>
    ed91:	mov    rax,QWORD PTR [rsp+0x10]
    ed96:	mov    QWORD PTR [rax],rbp
    ed99:	mov    eax,0xab5bc769
    ed9e:	lea    r15,[rip+0x114db]        # 20280 <dlopen@plt+0x3c70>
    eda5:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    edaa:	nop    WORD PTR [rax+rax*1+0x0]
    edb0:	cmp    eax,0x89252a2f
    edb5:	je     ef3b <zygisk_module_entry@@Base+0x33bb>
    edbb:	cmp    eax,0x98b27b1e
    edc0:	je     ef7d <zygisk_module_entry@@Base+0x33fd>
    edc6:	cmp    eax,0xab5bc769
    edcb:	jne    ebd0 <zygisk_module_entry@@Base+0x3050>
    edd1:	mov    rbx,QWORD PTR [rsp+0x60]
    edd6:	mov    rdi,rbx
    edd9:	mov    rsi,r12
    eddc:	call   10ff0 <decrypt.9b9a9e2b0a436510@@Base+0x70>
    ede1:	mov    rdi,rbx
    ede4:	lea    rbx,[rip+0x113d5]        # 201c0 <dlopen@plt+0x3bb0>
    edeb:	mov    rsi,r12
    edee:	lea    rdx,[rip+0x1139b]        # 20190 <dlopen@plt+0x3b80>
    edf5:	call   11b00 <decrypt.9b9a9e2b0a436510@@Base+0xb80>
    edfa:	mov    QWORD PTR [rsp+0x38],rax
    edff:	mov    rax,QWORD PTR [rsp+0x38]
    ee04:	mov    QWORD PTR [rip+0x11e25],rax        # 20c30 <dlopen@plt+0x4620>
    ee0b:	cmp    QWORD PTR [rsp+0x38],0x0
    ee11:	mov    eax,0x277e78a1
    ee16:	mov    ecx,0x98b27b1e
    ee1b:	cmove  eax,ecx
    ee1e:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    ee23:	cs nop WORD PTR [rax+rax*1+0x0]
    ee2d:	nop    DWORD PTR [rax]
    ee30:	cmp    eax,0x6b6df73c
    ee35:	je     efa5 <zygisk_module_entry@@Base+0x3425>
    ee3b:	cmp    eax,0x79f02a85
    ee40:	je     efbc <zygisk_module_entry@@Base+0x343c>
    ee46:	cmp    eax,0x76f57a5d
    ee4b:	jne    ebd0 <zygisk_module_entry@@Base+0x3050>
    ee51:	cmp    BYTE PTR [rsp+0xe],0x0
    ee56:	mov    eax,0xab5bc769
    ee5b:	mov    ecx,0x6122123e
    ee60:	cmovne eax,ecx
    ee63:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    ee68:	cmp    eax,0xf473b1d9
    ee6d:	je     f0c3 <zygisk_module_entry@@Base+0x3543>
    ee73:	cmp    eax,0xfbf73158
    ee78:	jne    ebd0 <zygisk_module_entry@@Base+0x3050>
    ee7e:	mov    DWORD PTR [rsp+0x28],0x0
    ee86:	mov    edi,0x6
    ee8b:	mov    rsi,r15
    ee8e:	lea    rdx,[rip+0x1127b]        # 20110 <dlopen@plt+0x3b00>
    ee95:	jmp    ef52 <zygisk_module_entry@@Base+0x33d2>
    ee9a:	cmp    eax,0x277e78a1
    ee9f:	jne    f101 <zygisk_module_entry@@Base+0x3581>
    eea5:	mov    rsi,QWORD PTR [rsp+0x38]
    eeaa:	mov    rax,QWORD PTR [r12]
    eeae:	mov    rdi,r12
    eeb1:	call   QWORD PTR [rax+0xa8]
    eeb7:	mov    QWORD PTR [rip+0x11d72],rax        # 20c30 <dlopen@plt+0x4620>
    eebe:	mov    rbp,QWORD PTR [r12]
    eec2:	mov    rdi,r12
    eec5:	mov    rsi,rax
    eec8:	lea    rdx,[rip+0x11278]        # 20147 <dlopen@plt+0x3b37>
    eecf:	lea    rcx,[rip+0x1125a]        # 20130 <dlopen@plt+0x3b20>
    eed6:	call   QWORD PTR [rbp+0x388]
    eedc:	mov    QWORD PTR [rsp+0x30],rax
    eee1:	cmp    QWORD PTR [rsp+0x30],0x0
    eee7:	mov    eax,0xf473b1d9
    eeec:	mov    ecx,0xfbf73158
    eef1:	cmove  eax,ecx
    eef4:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    eef9:	mov    DWORD PTR [rsp+0x24],0x0
    ef01:	mov    edi,0x6
    ef06:	mov    rsi,r15
    ef09:	lea    rdx,[rip+0x11120]        # 20030 <dlopen@plt+0x3a20>
    ef10:	xor    eax,eax
    ef12:	call   1c180 <__android_log_print@plt>
    ef17:	mov    rax,QWORD PTR [r12]
    ef1b:	mov    rdi,r12
    ef1e:	call   QWORD PTR [rax+0x80]
    ef24:	mov    rax,QWORD PTR [r12]
    ef28:	mov    rdi,r12
    ef2b:	call   QWORD PTR [rax+0x88]
    ef31:	mov    eax,0x6b6df73c
    ef36:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    ef3b:	mov    DWORD PTR [rsp+0x28],0x0
    ef43:	mov    edi,0x6
    ef48:	mov    rsi,r15
    ef4b:	lea    rdx,[rip+0x1117e]        # 200d0 <dlopen@plt+0x3ac0>
    ef52:	xor    eax,eax
    ef54:	call   1c180 <__android_log_print@plt>
    ef59:	mov    rax,QWORD PTR [r12]
    ef5d:	mov    rdi,r12
    ef60:	call   QWORD PTR [rax+0x80]
    ef66:	mov    rax,QWORD PTR [r12]
    ef6a:	mov    rdi,r12
    ef6d:	call   QWORD PTR [rax+0x88]
    ef73:	mov    eax,0xd19fa25e
    ef78:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    ef7d:	mov    DWORD PTR [rsp+0x20],0x0
    ef85:	mov    edi,0x6
    ef8a:	mov    rsi,r15
    ef8d:	lea    rdx,[rip+0x111bc]        # 20150 <dlopen@plt+0x3b40>
    ef94:	xor    eax,eax
    ef96:	call   1c180 <__android_log_print@plt>
    ef9b:	mov    eax,0x176a5615
    efa0:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    efa5:	mov    rax,QWORD PTR [rsp+0x48]
    efaa:	mov    eax,0xd19fa25e
    efaf:	mov    ecx,DWORD PTR [rsp+0x24]
    efb3:	mov    DWORD PTR [rsp+0x28],ecx
    efb7:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    efbc:	mov    rax,QWORD PTR [r12]
    efc0:	mov    rdi,r12
    efc3:	lea    rsi,[rip+0x110e6]        # 200b0 <dlopen@plt+0x3aa0>
    efca:	call   QWORD PTR [rax+0x30]
    efcd:	mov    rbp,QWORD PTR [r12]
    efd1:	mov    rdi,r12
    efd4:	mov    esi,0x3
    efd9:	mov    rdx,rax
    efdc:	xor    ecx,ecx
    efde:	call   QWORD PTR [rbp+0x560]
    efe4:	mov    rbp,rax
    efe7:	lea    rbx,[rsp+0x70]
    efec:	mov    QWORD PTR [rsp+0x48],rbx
    eff1:	mov    rax,QWORD PTR [rsp+0x48]
    eff6:	mov    rdi,rbx
    eff9:	mov    ecx,0x59
    effe:	xor    eax,eax
    f000:	call   16a00 <decrypt.58082a5bae3a2584@@Base+0x70>
    f005:	mov    rax,QWORD PTR [r12]
    f009:	mov    rdi,r12
    f00c:	mov    rsi,rbx
    f00f:	call   QWORD PTR [rax+0x538]
    f015:	mov    rbx,QWORD PTR [r12]
    f019:	mov    rdi,r12
    f01c:	mov    rsi,rbp
    f01f:	xor    edx,edx
    f021:	mov    rcx,rax
    f024:	call   QWORD PTR [rbx+0x570]
    f02a:	mov    rax,QWORD PTR [r12]
    f02e:	mov    rdi,r12
    f031:	lea    rsi,[rip+0x11038]        # 20070 <dlopen@plt+0x3a60>
    f038:	call   QWORD PTR [rax+0x538]
    f03e:	mov    rbx,QWORD PTR [r12]
    f042:	mov    rdi,r12
    f045:	mov    rsi,rbp
    f048:	mov    edx,0x1
    f04d:	mov    rcx,rax
    f050:	call   QWORD PTR [rbx+0x570]
    f056:	mov    rax,QWORD PTR [r12]
    f05a:	mov    rdi,r12
    f05d:	lea    rsi,[rip+0x10fec]        # 20050 <dlopen@plt+0x3a40>
    f064:	call   QWORD PTR [rax+0x538]
    f06a:	mov    rbx,QWORD PTR [r12]
    f06e:	mov    rdi,r12
    f071:	mov    rsi,rbp
    f074:	mov    edx,0x2
    f079:	mov    rcx,rax
    f07c:	call   QWORD PTR [rbx+0x570]
    f082:	lea    rbx,[rip+0x11137]        # 201c0 <dlopen@plt+0x3bb0>
    f089:	mov    rsi,QWORD PTR [rip+0x11ba0]        # 20c30 <dlopen@plt+0x4620>
    f090:	mov    rdx,QWORD PTR [rsp+0x30]
    f095:	mov    rdi,r12
    f098:	mov    rcx,rbp
    f09b:	xor    eax,eax
    f09d:	call   f3a0 <zygisk_module_entry@@Base+0x3820>
    f0a2:	mov    rax,QWORD PTR [r12]
    f0a6:	mov    rdi,r12
    f0a9:	call   QWORD PTR [rax+0x720]
    f0af:	test   al,al
    f0b1:	mov    eax,0xc3913c59
    f0b6:	mov    ecx,0x576a28c1
    f0bb:	cmove  eax,ecx
    f0be:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    f0c3:	mov    rsi,QWORD PTR [rip+0x11b66]        # 20c30 <dlopen@plt+0x4620>
    f0ca:	mov    rax,QWORD PTR [r12]
    f0ce:	mov    rdi,r12
    f0d1:	lea    rdx,[rip+0x1101c]        # 200f4 <dlopen@plt+0x3ae4>
    f0d8:	lea    rcx,[rip+0x1100d]        # 200ec <dlopen@plt+0x3adc>
    f0df:	call   QWORD PTR [rax+0x388]
    f0e5:	mov    QWORD PTR [rip+0x11b4c],rax        # 20c38 <dlopen@plt+0x4628>
    f0ec:	test   rax,rax
    f0ef:	mov    eax,0x79f02a85
    f0f4:	mov    ecx,0x89252a2f
    f0f9:	cmove  eax,ecx
    f0fc:	jmp    ebd0 <zygisk_module_entry@@Base+0x3050>
    f101:	cmp    eax,0x176a5615
    f106:	jne    ebd0 <zygisk_module_entry@@Base+0x3050>
    f10c:	test   BYTE PTR [rsp+0x20],0x1
    f111:	mov    eax,0xef38d7cd
    f116:	mov    ecx,0x2cd17849
    f11b:	cmovne eax,ecx
    f11e:	jmp    e880 <zygisk_module_entry@@Base+0x2d00>
    f123:	cs nop WORD PTR [rax+rax*1+0x0]
    f12d:	nop    DWORD PTR [rax]
    f130:	cmp    eax,0x55a0ab51
    f135:	je     f386 <zygisk_module_entry@@Base+0x3806>
    f13b:	cmp    eax,0x7f69d098
    f140:	jne    e880 <zygisk_module_entry@@Base+0x2d00>
    f146:	mov    rax,QWORD PTR [rsp+0x60]
    f14b:	cmp    QWORD PTR [rax],0x0
    f14f:	mov    eax,0xeee2a560
    f154:	mov    ecx,0xd3ac9542
    f159:	cmove  eax,ecx
    f15c:	jmp    e880 <zygisk_module_entry@@Base+0x2d00>
    f161:	mov    edi,0x6
    f166:	mov    rsi,r15
    f169:	lea    rdx,[rip+0x110d0]        # 20240 <dlopen@plt+0x3c30>
    f170:	jmp    f198 <zygisk_module_entry@@Base+0x3618>
    f172:	cmp    BYTE PTR [rsp+0xd],0x0
    f177:	mov    eax,0x7f69d098
    f17c:	mov    ecx,0xd3ac9542
    f181:	cmovne eax,ecx
    f184:	jmp    e880 <zygisk_module_entry@@Base+0x2d00>
    f189:	mov    edi,0x6
    f18e:	mov    rsi,r15
    f191:	lea    rdx,[rip+0x110dc]        # 20274 <dlopen@plt+0x3c64>
    f198:	xor    eax,eax
    f19a:	call   1c180 <__android_log_print@plt>
    f19f:	mov    eax,0x55a0ab51
    f1a4:	jmp    e880 <zygisk_module_entry@@Base+0x2d00>
    f1a9:	and    bpl,0x1
    f1ad:	mov    BYTE PTR [rsp+0x30],bpl
    f1b2:	mov    eax,0xe6e036f0
    f1b7:	lea    r15,[rip+0x110c2]        # 20280 <dlopen@plt+0x3c70>
    f1be:	xchg   ax,ax
    f1c0:	cmp    eax,0xe6e036ef
    f1c5:	jg     f200 <zygisk_module_entry@@Base+0x3680>
    f1c7:	cmp    eax,0xb2474410
    f1cc:	je     f226 <zygisk_module_entry@@Base+0x36a6>
    f1ce:	cmp    eax,0xe5666e83
    f1d3:	jne    f1c0 <zygisk_module_entry@@Base+0x3640>
    f1d5:	mov    edi,0x4
    f1da:	lea    rsi,[rip+0x1113f]        # 20320 <dlopen@plt+0x3d10>
    f1e1:	lea    rdx,[rip+0x11118]        # 20300 <dlopen@plt+0x3cf0>
    f1e8:	xor    eax,eax
    f1ea:	call   1c180 <__android_log_print@plt>
    f1ef:	mov    eax,0x781d18a6
    f1f4:	jmp    f1c0 <zygisk_module_entry@@Base+0x3640>
    f1f6:	cs nop WORD PTR [rax+rax*1+0x0]
    f200:	cmp    eax,0x781d18a6
    f205:	je     f2c7 <zygisk_module_entry@@Base+0x3747>
    f20b:	cmp    eax,0xe6e036f0
    f210:	jne    f1c0 <zygisk_module_entry@@Base+0x3640>
    f212:	cmp    BYTE PTR [rsp+0x30],0x0
    f217:	mov    eax,0xb2474410
    f21c:	mov    ecx,0xe5666e83
    f221:	cmovne eax,ecx
    f224:	jmp    f1c0 <zygisk_module_entry@@Base+0x3640>
    f226:	mov    edi,0x5
    f22b:	lea    rsi,[rip+0x110ee]        # 20320 <dlopen@plt+0x3d10>
    f232:	lea    rdx,[rip+0x110a7]        # 202e0 <dlopen@plt+0x3cd0>
    f239:	xor    eax,eax
    f23b:	call   1c180 <__android_log_print@plt>
    f240:	mov    rbp,QWORD PTR [rsp+0x28]
    f245:	mov    rbx,QWORD PTR [rbp+0x0]
    f249:	mov    QWORD PTR [rip+0x11a10],rbx        # 20c60 <dlopen@plt+0x4650>
    f250:	mov    rax,QWORD PTR [rbx+0x30]
    f254:	mov    QWORD PTR [rip+0x11a0d],rax        # 20c68 <dlopen@plt+0x4658>
    f25b:	mov    edi,0x40
    f260:	call   1c1a0 <malloc@plt>
    f265:	xorps  xmm0,xmm0
    f268:	movaps XMMWORD PTR [rax],xmm0
    f26b:	movaps XMMWORD PTR [rax+0x10],xmm0
    f26f:	movaps XMMWORD PTR [rax+0x20],xmm0
    f273:	movaps XMMWORD PTR [rax+0x30],xmm0
    f277:	mov    QWORD PTR [rip+0x119f2],rax        # 20c70 <dlopen@plt+0x4660>
    f27e:	movups xmm0,XMMWORD PTR [rbx]
    f281:	movups xmm1,XMMWORD PTR [rbx+0x10]
    f285:	movups xmm2,XMMWORD PTR [rbx+0x20]
    f289:	movups xmm3,XMMWORD PTR [rbx+0x30]
    f28d:	lea    rbx,[rip+0x10f2c]        # 201c0 <dlopen@plt+0x3bb0>
    f294:	movups XMMWORD PTR [rax+0x30],xmm3
    f298:	movups XMMWORD PTR [rax+0x20],xmm2
    f29c:	movups XMMWORD PTR [rax+0x10],xmm1
    f2a0:	movups XMMWORD PTR [rax],xmm0
    f2a3:	lea    rcx,[rip+0x7ce6]        # 16f90 <decrypt.e9e6034e1c1a4091@@Base+0x300>
    f2aa:	mov    QWORD PTR [rax+0x30],rcx
    f2ae:	mov    QWORD PTR [rbp+0x0],rax
    f2b2:	mov    rax,QWORD PTR [rip+0x1199f]        # 20c58 <dlopen@plt+0x4648>
    f2b9:	mov    QWORD PTR [r12],rax
    f2bd:	mov    eax,0x781d18a6
    f2c2:	jmp    f1c0 <zygisk_module_entry@@Base+0x3640>
    f2c7:	lea    rax,[rsp+0x58]
    f2cc:	mov    QWORD PTR [rsp+0x10],rax
    f2d1:	mov    rax,QWORD PTR [rsp+0x10]
    f2d6:	mov    rax,QWORD PTR [rax]
    f2d9:	mov    QWORD PTR [rsp+0x70],rax
    f2de:	cmp    QWORD PTR [rsp+0x70],0x0
    f2e4:	setne  BYTE PTR [rsp+0x18]
    f2e9:	mov    eax,0xc538acff
    f2ee:	xchg   ax,ax
    f2f0:	cmp    eax,0xf7ab4bf6
    f2f5:	jle    f310 <zygisk_module_entry@@Base+0x3790>
    f2f7:	cmp    eax,0xf7ab4bf7
    f2fc:	je     f338 <zygisk_module_entry@@Base+0x37b8>
    f2fe:	cmp    eax,0x75311c7d
    f303:	je     f34b <zygisk_module_entry@@Base+0x37cb>
    f305:	cmp    eax,0x7aba6831
    f30a:	jne    f2f0 <zygisk_module_entry@@Base+0x3770>
    f30c:	jmp    f377 <zygisk_module_entry@@Base+0x37f7>
    f30e:	xchg   ax,ax
    f310:	cmp    eax,0xc538acff
    f315:	je     f360 <zygisk_module_entry@@Base+0x37e0>
    f317:	cmp    eax,0xf6b30d5a
    f31c:	jne    f2f0 <zygisk_module_entry@@Base+0x3770>
    f31e:	mov    rdi,QWORD PTR [rsp+0x50]
    f323:	mov    rsi,QWORD PTR [rsp+0x70]
    f328:	mov    rax,QWORD PTR [rdi]
    f32b:	call   QWORD PTR [rax+0xb8]
    f331:	mov    eax,0xf7ab4bf7
    f336:	jmp    f2f0 <zygisk_module_entry@@Base+0x3770>
    f338:	mov    rax,QWORD PTR [rsp+0x10]
    f33d:	mov    QWORD PTR [rax],0x0
    f344:	mov    eax,0x7aba6831
    f349:	jmp    f2f0 <zygisk_module_entry@@Base+0x3770>
    f34b:	cmp    QWORD PTR [rsp+0x70],0x0
    f351:	mov    eax,0xf6b30d5a
    f356:	mov    ecx,0xf7ab4bf7
    f35b:	cmove  eax,ecx
    f35e:	jmp    f2f0 <zygisk_module_entry@@Base+0x3770>
    f360:	cmp    BYTE PTR [rsp+0x18],0x0
    f365:	mov    eax,0x7aba6831
    f36a:	mov    ecx,0x75311c7d
    f36f:	cmovne eax,ecx
    f372:	jmp    f2f0 <zygisk_module_entry@@Base+0x3770>
    f377:	mov    rax,QWORD PTR [rsp+0x40]
    f37c:	mov    eax,0x55a0ab51
    f381:	jmp    e880 <zygisk_module_entry@@Base+0x2d00>
    f386:	add    rsp,0xb8
    f38d:	pop    rbx
    f38e:	pop    r12
    f390:	pop    r13
    f392:	pop    r14
    f394:	pop    r15
    f396:	pop    rbp
    f397:	ret
    f398:	ud2
    f39a:	int3
    f39b:	int3
    f39c:	int3
    f39d:	int3
    f39e:	int3
    f39f:	int3
    f3a0:	sub    rsp,0xd8
    f3a7:	test   al,al
    f3a9:	je     f3e2 <zygisk_module_entry@@Base+0x3862>
    f3ab:	movaps XMMWORD PTR [rsp+0x50],xmm0
    f3b0:	movaps XMMWORD PTR [rsp+0x60],xmm1
    f3b5:	movaps XMMWORD PTR [rsp+0x70],xmm2
    f3ba:	movaps XMMWORD PTR [rsp+0x80],xmm3
    f3c2:	movaps XMMWORD PTR [rsp+0x90],xmm4
    f3ca:	movaps XMMWORD PTR [rsp+0xa0],xmm5
    f3d2:	movaps XMMWORD PTR [rsp+0xb0],xmm6
    f3da:	movaps XMMWORD PTR [rsp+0xc0],xmm7
    f3e2:	mov    QWORD PTR [rsp+0x38],rcx
    f3e7:	mov    QWORD PTR [rsp+0x40],r8
    f3ec:	mov    QWORD PTR [rsp+0x48],r9
    f3f1:	lea    rax,[rsp+0x20]
    f3f6:	mov    QWORD PTR [rsp+0x10],rax
    f3fb:	lea    rax,[rsp+0xe0]
    f403:	mov    QWORD PTR [rsp+0x8],rax
    f408:	movabs rax,0x3000000018
    f412:	mov    QWORD PTR [rsp],rax
    f416:	mov    rax,QWORD PTR [rdi]
    f419:	mov    rcx,rsp
    f41c:	call   QWORD PTR [rax+0x470]
    f422:	add    rsp,0xd8
    f429:	ret
    f42a:	int3
    f42b:	int3
    f42c:	int3
    f42d:	int3
    f42e:	int3
    f42f:	int3
    f430:	push   rbp
    f431:	push   r15
    f433:	push   r14
    f435:	push   r13
    f437:	push   r12
    f439:	push   rbx
    f43a:	sub    rsp,0xb8
    f441:	mov    QWORD PTR [rsp+0x40],rdi
    f446:	mov    rax,QWORD PTR [rsp+0x40]
    f44b:	mov    eax,DWORD PTR [rax]
    f44d:	mov    DWORD PTR [rsp+0x18],eax
    f451:	mov    eax,DWORD PTR [rsp+0x18]
    f455:	cmp    eax,0xffffffff
    f458:	sete   BYTE PTR [rsp+0x7]
    f45d:	mov    eax,0x379ce41e
    f462:	lea    r12,[rsp+0x48]
    f467:	lea    r15,[rsp+0x10]
    f46c:	lea    r13,[rsp+0x80]
    f474:	cs nop WORD PTR [rax+rax*1+0x0]
    f47e:	xchg   ax,ax
    f480:	cmp    eax,0x342ab80
    f485:	jle    f4b0 <zygisk_module_entry@@Base+0x3930>
    f487:	cmp    eax,0x379ce41d
    f48c:	jg     f600 <zygisk_module_entry@@Base+0x3a80>
    f492:	cmp    eax,0x342ab81
    f497:	je     f62d <zygisk_module_entry@@Base+0x3aad>
    f49d:	cmp    eax,0x2fcbbdb6
    f4a2:	jne    f480 <zygisk_module_entry@@Base+0x3900>
    f4a8:	jmp    faec <zygisk_module_entry@@Base+0x3f6c>
    f4ad:	nop    DWORD PTR [rax]
    f4b0:	cmp    eax,0xc5822ceb
    f4b5:	je     f690 <zygisk_module_entry@@Base+0x3b10>
    f4bb:	cmp    eax,0xd85e11d6
    f4c0:	je     f6a1 <zygisk_module_entry@@Base+0x3b21>
    f4c6:	cmp    eax,0xed67e293
    f4cb:	jne    f480 <zygisk_module_entry@@Base+0x3900>
    f4cd:	mov    rbp,r12
    f4d0:	mov    r12,r13
    f4d3:	mov    r13,r15
    f4d6:	mov    edi,0x40
    f4db:	call   1c1a0 <malloc@plt>
    f4e0:	mov    r8d,DWORD PTR [rsp+0x10]
    f4e5:	mov    r15,QWORD PTR [rsp+0xb0]
    f4ed:	mov    QWORD PTR [rsp+0x8],rax
    f4f2:	mov    rcx,QWORD PTR [rsp+0x8]
    f4f7:	mov    QWORD PTR [rcx],0x0
    f4fe:	lea    rcx,[rax+0x8]
    f502:	mov    QWORD PTR [rsp+0x20],rcx
    f507:	mov    rcx,QWORD PTR [rsp+0x20]
    f50c:	mov    QWORD PTR [rcx],0x0
    f513:	mov    QWORD PTR [rsp+0x38],rax
    f518:	add    rax,0x10
    f51c:	mov    QWORD PTR [rsp+0x80],rax
    f524:	mov    rax,QWORD PTR [rsp+0x80]
    f52c:	mov    BYTE PTR [rax],0x0
    f52f:	xor    edi,edi
    f531:	mov    rsi,r15
    f534:	mov    edx,0x1
    f539:	mov    ecx,0x1
    f53e:	xor    r9d,r9d
    f541:	call   1c3a0 <mmap@plt>
    f546:	mov    QWORD PTR [rsp+0x48],rax
    f54b:	mov    rax,QWORD PTR [rsp+0x48]
    f550:	cmp    rax,0xffffffffffffffff
    f554:	setne  BYTE PTR [rsp+0x30]
    f559:	mov    eax,0xcc517c60
    f55e:	xchg   ax,ax
    f560:	cmp    eax,0x1e6c6820
    f565:	jg     f590 <zygisk_module_entry@@Base+0x3a10>
    f567:	cmp    eax,0x8669689d
    f56c:	je     f5d6 <zygisk_module_entry@@Base+0x3a56>
    f56e:	cmp    eax,0xcc517c60
    f573:	jne    f560 <zygisk_module_entry@@Base+0x39e0>
    f575:	cmp    BYTE PTR [rsp+0x30],0x0
    f57a:	mov    eax,0x3fd8e27a
    f57f:	mov    ecx,0x8669689d
    f584:	cmovne eax,ecx
    f587:	jmp    f560 <zygisk_module_entry@@Base+0x39e0>
    f589:	nop    DWORD PTR [rax+0x0]
    f590:	cmp    eax,0x1e6c6821
    f595:	je     f6ae <zygisk_module_entry@@Base+0x3b2e>
    f59b:	cmp    eax,0x3fd8e27a
    f5a0:	jne    f560 <zygisk_module_entry@@Base+0x39e0>
    f5a2:	call   1c350 <__errno@plt>
    f5a7:	mov    ebx,DWORD PTR [rax]
    f5a9:	mov    edi,ebx
    f5ab:	call   1c390 <strerror@plt>
    f5b0:	mov    edi,0x6
    f5b5:	lea    rsi,[rip+0x10354]        # 1f910 <dlopen@plt+0x3300>
    f5bc:	lea    rdx,[rip+0x1032d]        # 1f8f0 <dlopen@plt+0x32e0>
    f5c3:	mov    ecx,ebx
    f5c5:	mov    r8,rax
    f5c8:	xor    eax,eax
    f5ca:	call   1c180 <__android_log_print@plt>
    f5cf:	mov    eax,0x1e6c6821
    f5d4:	jmp    f560 <zygisk_module_entry@@Base+0x39e0>
    f5d6:	mov    rax,QWORD PTR [rsp+0x8]
    f5db:	mov    rcx,QWORD PTR [rsp+0x48]
    f5e0:	mov    QWORD PTR [rax],rcx
    f5e3:	mov    rax,QWORD PTR [rsp+0x20]
    f5e8:	mov    QWORD PTR [rax],r15
    f5eb:	mov    rax,QWORD PTR [rsp+0x80]
    f5f3:	mov    BYTE PTR [rax],0x1
    f5f6:	mov    eax,0x1e6c6821
    f5fb:	jmp    f560 <zygisk_module_entry@@Base+0x39e0>
    f600:	cmp    eax,0x799128d3
    f605:	je     f6d9 <zygisk_module_entry@@Base+0x3b59>
    f60b:	cmp    eax,0x379ce41e
    f610:	jne    f480 <zygisk_module_entry@@Base+0x3900>
    f616:	cmp    BYTE PTR [rsp+0x7],0x0
    f61b:	mov    eax,0x342ab81
    f620:	mov    ecx,0xd85e11d6
    f625:	cmovne eax,ecx
    f628:	jmp    f480 <zygisk_module_entry@@Base+0x3900>
    f62d:	mov    ebx,DWORD PTR [rsp+0x18]
    f631:	mov    DWORD PTR [rsp+0x48],0x1
    f639:	test   ebx,ebx
    f63b:	sets   BYTE PTR [rsp+0x80]
    f643:	mov    eax,0x4635061
    f648:	jmp    f660 <zygisk_module_entry@@Base+0x3ae0>
    f64a:	mov    edx,0x4
    f64f:	mov    edi,ebx
    f651:	mov    rsi,r12
    f654:	call   102e0 <decrypt.9964d1f98681760d@@Base+0x570>
    f659:	mov    eax,0xbcd83cc2
    f65e:	xchg   ax,ax
    f660:	cmp    eax,0x91342d06
    f665:	je     f64a <zygisk_module_entry@@Base+0x3aca>
    f667:	cmp    eax,0xbcd83cc2
    f66c:	je     f750 <zygisk_module_entry@@Base+0x3bd0>
    f672:	cmp    eax,0x4635061
    f677:	jne    f660 <zygisk_module_entry@@Base+0x3ae0>
    f679:	cmp    BYTE PTR [rsp+0x80],0x0
    f681:	mov    eax,0x91342d06
    f686:	mov    ecx,0xbcd83cc2
    f68b:	cmovne eax,ecx
    f68e:	jmp    f660 <zygisk_module_entry@@Base+0x3ae0>
    f690:	mov    eax,0x799128d3
    f695:	xor    ecx,ecx
    f697:	mov    QWORD PTR [rsp+0x38],rcx
    f69c:	jmp    f480 <zygisk_module_entry@@Base+0x3900>
    f6a1:	mov    eax,0x2fcbbdb6
    f6a6:	xor    r14d,r14d
    f6a9:	jmp    f480 <zygisk_module_entry@@Base+0x3900>
    f6ae:	xorps  xmm0,xmm0
    f6b1:	mov    rax,QWORD PTR [rsp+0x38]
    f6b6:	movups XMMWORD PTR [rax+0x28],xmm0
    f6ba:	movups XMMWORD PTR [rax+0x18],xmm0
    f6be:	mov    QWORD PTR [rax+0x38],0x0
    f6c6:	mov    eax,0x799128d3
    f6cb:	mov    r15,r13
    f6ce:	mov    r13,r12
    f6d1:	mov    r12,rbp
    f6d4:	jmp    f480 <zygisk_module_entry@@Base+0x3900>
    f6d9:	mov    QWORD PTR [rsp+0x48],r15
    f6de:	mov    rax,QWORD PTR [rsp+0x48]
    f6e3:	cmp    DWORD PTR [rax],0xffffffff
    f6e6:	setne  BYTE PTR [rsp+0x80]
    f6ee:	mov    eax,0xf794938b
    f6f3:	jmp    f720 <zygisk_module_entry@@Base+0x3ba0>
    f6f5:	call   1c350 <__errno@plt>
    f6fa:	mov    rbx,rax
    f6fd:	mov    ebp,DWORD PTR [rax]
    f6ff:	mov    rax,QWORD PTR [rsp+0x48]
    f704:	mov    edi,DWORD PTR [rax]
    f706:	call   1c370 <close@plt>
    f70b:	mov    DWORD PTR [rbx],ebp
    f70d:	mov    eax,0xf9500fbd
    f712:	cs nop WORD PTR [rax+rax*1+0x0]
    f71c:	nop    DWORD PTR [rax+0x0]
    f720:	cmp    eax,0x43a52fac
    f725:	je     f6f5 <zygisk_module_entry@@Base+0x3b75>
    f727:	cmp    eax,0xf9500fbd
    f72c:	je     f869 <zygisk_module_entry@@Base+0x3ce9>
    f732:	cmp    eax,0xf794938b
    f737:	jne    f720 <zygisk_module_entry@@Base+0x3ba0>
    f739:	cmp    BYTE PTR [rsp+0x80],0x0
    f741:	mov    eax,0xf9500fbd
    f746:	mov    ecx,0x43a52fac
    f74b:	cmovne eax,ecx
    f74e:	jmp    f720 <zygisk_module_entry@@Base+0x3ba0>
    f750:	mov    QWORD PTR [rsp+0x98],r15
    f758:	mov    rax,QWORD PTR [rsp+0x98]
    f760:	mov    rax,QWORD PTR [rsp+0x40]
    f765:	mov    edi,DWORD PTR [rax]
    f767:	mov    QWORD PTR [rsp+0xa0],r13
    f76f:	mov    rax,QWORD PTR [rsp+0xa0]
    f777:	mov    DWORD PTR [rsp+0x1c],0x1
    f77f:	lea    rcx,[rsp+0x20]
    f784:	mov    QWORD PTR [rsp+0xa8],rcx
    f78c:	mov    rax,QWORD PTR [rsp+0xa8]
    f794:	lea    rax,[rsp+0x1c]
    f799:	mov    QWORD PTR [rsp+0x20],rax
    f79e:	mov    QWORD PTR [rsp+0x28],0x4
    f7a7:	mov    QWORD PTR [rsp+0x30],r12
    f7ac:	mov    rax,QWORD PTR [rsp+0x30]
    f7b1:	mov    QWORD PTR [rsp+0x48],0x0
    f7ba:	mov    DWORD PTR [rsp+0x50],0x0
    f7c2:	mov    QWORD PTR [rsp+0x58],rcx
    f7c7:	mov    QWORD PTR [rsp+0x60],0x1
    f7d0:	mov    QWORD PTR [rsp+0x68],r13
    f7d5:	mov    QWORD PTR [rsp+0x70],0x18
    f7de:	mov    DWORD PTR [rsp+0x78],0x0
    f7e6:	mov    rsi,r12
    f7e9:	mov    edx,0x100
    f7ee:	call   1c430 <recvmsg@plt>
    f7f3:	mov    DWORD PTR [rsp+0x8],eax
    f7f7:	cmp    DWORD PTR [rsp+0x8],0x0
    f7fc:	sets   BYTE PTR [rsp+0x6]
    f801:	mov    eax,0xa869c04a
    f806:	jmp    f840 <zygisk_module_entry@@Base+0x3cc0>
    f808:	call   1c350 <__errno@plt>
    f80d:	mov    ebx,DWORD PTR [rax]
    f80f:	mov    edi,ebx
    f811:	call   1c390 <strerror@plt>
    f816:	mov    edi,0x6
    f81b:	lea    rsi,[rip+0x107ee]        # 20010 <dlopen@plt+0x3a00>
    f822:	lea    rdx,[rip+0x107a7]        # 1ffd0 <dlopen@plt+0x39c0>
    f829:	mov    ecx,ebx
    f82b:	mov    r8,rax
    f82e:	xor    eax,eax
    f830:	call   1c180 <__android_log_print@plt>
    f835:	mov    eax,0xa3d68833
    f83a:	nop    WORD PTR [rax+rax*1+0x0]
    f840:	cmp    eax,0x949bf38c
    f845:	je     f808 <zygisk_module_entry@@Base+0x3c88>
    f847:	cmp    eax,0xa3d68833
    f84c:	je     f88b <zygisk_module_entry@@Base+0x3d0b>
    f84e:	cmp    eax,0xa869c04a
    f853:	jne    f840 <zygisk_module_entry@@Base+0x3cc0>
    f855:	cmp    BYTE PTR [rsp+0x6],0x0
    f85a:	mov    eax,0xa3d68833
    f85f:	mov    ecx,0x949bf38c
    f864:	cmovne eax,ecx
    f867:	jmp    f840 <zygisk_module_entry@@Base+0x3cc0>
    f869:	mov    rax,QWORD PTR [rsp+0x48]
    f86e:	mov    DWORD PTR [rax],0xffffffff
    f874:	mov    rax,QWORD PTR [rsp+0x98]
    f87c:	mov    eax,0x2fcbbdb6
    f881:	mov    r14,QWORD PTR [rsp+0x38]
    f886:	jmp    f480 <zygisk_module_entry@@Base+0x3900>
    f88b:	mov    eax,DWORD PTR [rsp+0x8]
    f88f:	mov    rax,QWORD PTR [rsp+0x70]
    f894:	cmp    rax,0xf
    f898:	jbe    f8a1 <zygisk_module_entry@@Base+0x3d21>
    f89a:	mov    rcx,QWORD PTR [rsp+0x68]
    f89f:	jmp    f8a3 <zygisk_module_entry@@Base+0x3d23>
    f8a1:	xor    ecx,ecx
    f8a3:	mov    QWORD PTR [rsp+0x8],rcx
    f8a8:	cmp    rax,0x18
    f8ac:	setne  al
    f8af:	cmp    QWORD PTR [rsp+0x8],0x0
    f8b5:	sete   cl
    f8b8:	or     cl,al
    f8ba:	mov    BYTE PTR [rsp+0x6],cl
    f8be:	movsxd rax,DWORD PTR [rsp+0x1c]
    f8c3:	lea    rax,[rax*4+0x10]
    f8cb:	mov    edx,0x141337db
    f8d0:	cmp    edx,0xd23f13b3
    f8d6:	jle    f900 <zygisk_module_entry@@Base+0x3d80>
    f8d8:	cmp    edx,0x6ff3f24
    f8de:	jg     f930 <zygisk_module_entry@@Base+0x3db0>
    f8e0:	cmp    edx,0xd23f13b4
    f8e6:	je     f957 <zygisk_module_entry@@Base+0x3dd7>
    f8e8:	cmp    edx,0xeee507d7
    f8ee:	jne    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f8f0:	jmp    f9ab <zygisk_module_entry@@Base+0x3e2b>
    f8f5:	cs nop WORD PTR [rax+rax*1+0x0]
    f8ff:	nop
    f900:	cmp    edx,0x9c76f09a
    f906:	je     f963 <zygisk_module_entry@@Base+0x3de3>
    f908:	cmp    edx,0xbb795cb1
    f90e:	je     f97d <zygisk_module_entry@@Base+0x3dfd>
    f910:	cmp    edx,0xc3582b4b
    f916:	jne    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f918:	mov    rdx,QWORD PTR [rsp+0x8]
    f91d:	cmp    DWORD PTR [rdx+0xc],0x1
    f921:	mov    edx,0xd23f13b4
    f926:	mov    esi,0x6ff3f25
    f92b:	cmove  edx,esi
    f92e:	jmp    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f930:	cmp    edx,0x6ff3f25
    f936:	je     f998 <zygisk_module_entry@@Base+0x3e18>
    f938:	cmp    edx,0x141337db
    f93e:	jne    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f940:	cmp    BYTE PTR [rsp+0x6],0x0
    f945:	mov    edx,0x9c76f09a
    f94a:	mov    esi,0xd23f13b4
    f94f:	cmovne edx,esi
    f952:	jmp    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f957:	mov    edx,0xeee507d7
    f95c:	xor    ecx,ecx
    f95e:	jmp    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f963:	mov    rdx,QWORD PTR [rsp+0x8]
    f968:	cmp    QWORD PTR [rdx],rax
    f96b:	mov    edx,0xd23f13b4
    f970:	mov    esi,0xbb795cb1
    f975:	cmove  edx,esi
    f978:	jmp    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f97d:	mov    rdx,QWORD PTR [rsp+0x8]
    f982:	cmp    DWORD PTR [rdx+0x8],0x1
    f986:	mov    edx,0xd23f13b4
    f98b:	mov    esi,0xc3582b4b
    f990:	cmove  edx,esi
    f993:	jmp    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f998:	mov    rcx,QWORD PTR [rsp+0x8]
    f99d:	add    rcx,0x10
    f9a1:	mov    edx,0xeee507d7
    f9a6:	jmp    f8d0 <zygisk_module_entry@@Base+0x3d50>
    f9ab:	mov    rax,QWORD PTR [rsp+0x30]
    f9b0:	mov    rax,QWORD PTR [rsp+0xa8]
    f9b8:	mov    QWORD PTR [rsp+0x48],rcx
    f9bd:	cmp    QWORD PTR [rsp+0x48],0x0
    f9c3:	sete   BYTE PTR [rsp+0x20]
    f9c8:	mov    ecx,0x3198a6bc
    f9cd:	nop    DWORD PTR [rax]
    f9d0:	cmp    ecx,0x54edad88
    f9d6:	jg     fa00 <zygisk_module_entry@@Base+0x3e80>
    f9d8:	cmp    ecx,0x9df22be4
    f9de:	je     fa1e <zygisk_module_entry@@Base+0x3e9e>
    f9e0:	cmp    ecx,0x3198a6bc
    f9e6:	jne    f9d0 <zygisk_module_entry@@Base+0x3e50>
    f9e8:	cmp    BYTE PTR [rsp+0x20],0x0
    f9ed:	mov    ecx,0x6b21a043
    f9f2:	mov    edx,0x9df22be4
    f9f7:	cmovne ecx,edx
    f9fa:	jmp    f9d0 <zygisk_module_entry@@Base+0x3e50>
    f9ff:	nop
    fa00:	cmp    ecx,0x54edad89
    fa06:	je     fa2a <zygisk_module_entry@@Base+0x3eaa>
    fa08:	cmp    ecx,0x6b21a043
    fa0e:	jne    f9d0 <zygisk_module_entry@@Base+0x3e50>
    fa10:	mov    rax,QWORD PTR [rsp+0x48]
    fa15:	mov    eax,DWORD PTR [rax]
    fa17:	mov    ecx,0x54edad89
    fa1c:	jmp    f9d0 <zygisk_module_entry@@Base+0x3e50>
    fa1e:	mov    ecx,0x54edad89
    fa23:	mov    eax,0xffffffff
    fa28:	jmp    f9d0 <zygisk_module_entry@@Base+0x3e50>
    fa2a:	mov    rcx,QWORD PTR [rsp+0xa0]
    fa32:	mov    DWORD PTR [rsp+0x10],eax
    fa36:	mov    rax,QWORD PTR [rsp+0x40]
    fa3b:	mov    edi,DWORD PTR [rax]
    fa3d:	mov    QWORD PTR [rsp+0x48],r13
    fa42:	mov    rax,QWORD PTR [rsp+0x48]
    fa47:	mov    rsi,QWORD PTR [rsp+0x48]
    fa4c:	mov    edx,0x4
    fa51:	call   10070 <decrypt.9964d1f98681760d@@Base+0x300>
    fa56:	test   eax,eax
    fa58:	setne  BYTE PTR [rsp+0x20]
    fa5d:	mov    edx,0x3b15a2b3
    fa62:	mov    eax,DWORD PTR [rsp+0x80]
    fa69:	nop    DWORD PTR [rax+0x0]
    fa70:	cmp    edx,0x402eae0e
    fa76:	jg     faa0 <zygisk_module_entry@@Base+0x3f20>
    fa78:	cmp    edx,0x1e6be81d
    fa7e:	je     fac5 <zygisk_module_entry@@Base+0x3f45>
    fa80:	cmp    edx,0x3b15a2b3
    fa86:	jne    fa70 <zygisk_module_entry@@Base+0x3ef0>
    fa88:	cmp    BYTE PTR [rsp+0x20],0x0
    fa8d:	mov    edx,0x469f8c66
    fa92:	mov    esi,0x402eae0f
    fa97:	cmovne edx,esi
    fa9a:	jmp    fa70 <zygisk_module_entry@@Base+0x3ef0>
    fa9f:	nop
    faa0:	cmp    edx,0x402eae0f
    faa6:	je     fab9 <zygisk_module_entry@@Base+0x3f39>
    faa8:	cmp    edx,0x469f8c66
    faae:	jne    fa70 <zygisk_module_entry@@Base+0x3ef0>
    fab0:	mov    edx,0x1e6be81d
    fab5:	mov    ecx,eax
    fab7:	jmp    fa70 <zygisk_module_entry@@Base+0x3ef0>
    fab9:	mov    edx,0x1e6be81d
    fabe:	mov    ecx,0xffffffff
    fac3:	jmp    fa70 <zygisk_module_entry@@Base+0x3ef0>
    fac5:	mov    rax,QWORD PTR [rsp+0x48]
    faca:	movsxd rax,ecx
    facd:	cmp    DWORD PTR [rsp+0x10],0x0
    fad2:	mov    QWORD PTR [rsp+0xb0],rax
    fada:	mov    eax,0xc5822ceb
    fadf:	mov    ecx,0xed67e293
    fae4:	cmovg  eax,ecx
    fae7:	jmp    f480 <zygisk_module_entry@@Base+0x3900>
    faec:	mov    rax,r14
    faef:	add    rsp,0xb8
    faf6:	pop    rbx
    faf7:	pop    r12
    faf9:	pop    r13
    fafb:	pop    r14
    fafd:	pop    r15
    faff:	pop    rbp
    fb00:	ret
    fb01:	int3
    fb02:	int3
    fb03:	int3
    fb04:	int3
    fb05:	int3
    fb06:	int3
    fb07:	int3
    fb08:	int3
    fb09:	int3
    fb0a:	int3
    fb0b:	int3
    fb0c:	int3
    fb0d:	int3
    fb0e:	int3
    fb0f:	int3
    fb10:	sub    rsp,0xd8
    fb17:	test   al,al
    fb19:	je     fb52 <zygisk_module_entry@@Base+0x3fd2>
    fb1b:	movaps XMMWORD PTR [rsp+0x50],xmm0
    fb20:	movaps XMMWORD PTR [rsp+0x60],xmm1
    fb25:	movaps XMMWORD PTR [rsp+0x70],xmm2
    fb2a:	movaps XMMWORD PTR [rsp+0x80],xmm3
    fb32:	movaps XMMWORD PTR [rsp+0x90],xmm4
    fb3a:	movaps XMMWORD PTR [rsp+0xa0],xmm5
    fb42:	movaps XMMWORD PTR [rsp+0xb0],xmm6
    fb4a:	movaps XMMWORD PTR [rsp+0xc0],xmm7
    fb52:	mov    QWORD PTR [rsp+0x40],r8
    fb57:	mov    QWORD PTR [rsp+0x48],r9
    fb5c:	lea    rax,[rsp+0x20]
    fb61:	mov    QWORD PTR [rsp+0x10],rax
    fb66:	lea    rax,[rsp+0xe0]
    fb6e:	mov    QWORD PTR [rsp+0x8],rax
    fb73:	movabs rax,0x3000000020
    fb7d:	mov    QWORD PTR [rsp],rax
    fb81:	lea    rdx,[rip+0xf8c8]        # 1f450 <dlopen@plt+0x2e40>
    fb88:	mov    rcx,rsp
    fb8b:	mov    esi,0x1000
    fb90:	call   1c440 <vsnprintf@plt>
    fb95:	add    rsp,0xd8
    fb9c:	ret
    fb9d:	int3
    fb9e:	int3
    fb9f:	int3

000000000000fba0 <decrypt.bd150a9b4ab66b1d@@Base>:
    fba0:	movaps xmm0,XMMWORD PTR [rip+0xf8f9]        # 1f4a0 <dlopen@plt+0x2e90>
    fba7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff73a2]        # 6f50 <decrypt.cb877afcdd0c01fb@@Base-0x3980>
    fbae:	movaps XMMWORD PTR [rip+0xf8eb],xmm0        # 1f4a0 <dlopen@plt+0x2e90>
    fbb5:	xor    BYTE PTR [rip+0xf8f4],0xeb        # 1f4b0 <dlopen@plt+0x2ea0>
    fbbc:	xor    BYTE PTR [rip+0xf8ee],0xeb        # 1f4b1 <dlopen@plt+0x2ea1>
    fbc3:	xor    BYTE PTR [rip+0xf8e8],0xeb        # 1f4b2 <dlopen@plt+0x2ea2>
    fbca:	xor    BYTE PTR [rip+0xf8e2],0xeb        # 1f4b3 <dlopen@plt+0x2ea3>
    fbd1:	xor    BYTE PTR [rip+0xf8dc],0xeb        # 1f4b4 <dlopen@plt+0x2ea4>
    fbd8:	ret
    fbd9:	int3
    fbda:	int3
    fbdb:	int3
    fbdc:	int3
    fbdd:	int3
    fbde:	int3
    fbdf:	int3

000000000000fbe0 <decrypt.eddbfcd82892c844@@Base>:
    fbe0:	movaps xmm0,XMMWORD PTR [rip+0xf899]        # 1f480 <dlopen@plt+0x2e70>
    fbe7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff75b2]        # 71a0 <decrypt.cb877afcdd0c01fb@@Base-0x3730>
    fbee:	movaps XMMWORD PTR [rip+0xf88b],xmm0        # 1f480 <dlopen@plt+0x2e70>
    fbf5:	xor    BYTE PTR [rip+0xf894],0xed        # 1f490 <dlopen@plt+0x2e80>
    fbfc:	xor    BYTE PTR [rip+0xf88e],0xed        # 1f491 <dlopen@plt+0x2e81>
    fc03:	xor    BYTE PTR [rip+0xf888],0xed        # 1f492 <dlopen@plt+0x2e82>
    fc0a:	xor    BYTE PTR [rip+0xf882],0xed        # 1f493 <dlopen@plt+0x2e83>
    fc11:	xor    BYTE PTR [rip+0xf87c],0xed        # 1f494 <dlopen@plt+0x2e84>
    fc18:	xor    BYTE PTR [rip+0xf876],0xed        # 1f495 <dlopen@plt+0x2e85>
    fc1f:	xor    BYTE PTR [rip+0xf870],0xed        # 1f496 <dlopen@plt+0x2e86>
    fc26:	xor    BYTE PTR [rip+0xf86a],0xed        # 1f497 <dlopen@plt+0x2e87>
    fc2d:	xor    BYTE PTR [rip+0xf864],0xed        # 1f498 <dlopen@plt+0x2e88>
    fc34:	xor    BYTE PTR [rip+0xf85e],0xed        # 1f499 <dlopen@plt+0x2e89>
    fc3b:	xor    BYTE PTR [rip+0xf858],0xed        # 1f49a <dlopen@plt+0x2e8a>
    fc42:	xor    BYTE PTR [rip+0xf852],0xed        # 1f49b <dlopen@plt+0x2e8b>
    fc49:	xor    BYTE PTR [rip+0xf84c],0xed        # 1f49c <dlopen@plt+0x2e8c>
    fc50:	ret
    fc51:	int3
    fc52:	int3
    fc53:	int3
    fc54:	int3
    fc55:	int3
    fc56:	int3
    fc57:	int3
    fc58:	int3
    fc59:	int3
    fc5a:	int3
    fc5b:	int3
    fc5c:	int3
    fc5d:	int3
    fc5e:	int3
    fc5f:	int3
    fc60:	push   rbp
    fc61:	push   r15
    fc63:	push   r14
    fc65:	push   r12
    fc67:	push   rbx
    fc68:	sub    rsp,0x80
    fc6f:	mov    eax,DWORD PTR [rip+0x10ecb]        # 20b40 <dlopen@plt+0x4530>
    fc75:	mov    DWORD PTR [rsp+0xc],eax
    fc79:	cmp    DWORD PTR [rsp+0xc],0x0
    fc7e:	setg   BYTE PTR [rsp+0xb]
    fc83:	mov    eax,0x99127c82
    fc88:	mov    r14d,0x3cc091a2
    fc8e:	lea    rbx,[rsp+0x20]
    fc93:	lea    r15,[rip+0xf806]        # 1f4a0 <dlopen@plt+0x2e90>
    fc9a:	mov    r12d,0xa1f667e2
    fca0:	cmp    eax,0x3cc091a1
    fca5:	jle    fcd0 <decrypt.eddbfcd82892c844@@Base+0xf0>
    fca7:	cmp    eax,0x3cc091a2
    fcac:	je     fcf7 <decrypt.eddbfcd82892c844@@Base+0x117>
    fcb2:	cmp    eax,0x60cead63
    fcb7:	je     fd12 <decrypt.eddbfcd82892c844@@Base+0x132>
    fcbd:	cmp    eax,0x641c177c
    fcc2:	jne    fca0 <decrypt.eddbfcd82892c844@@Base+0xc0>
    fcc8:	jmp    fd58 <decrypt.eddbfcd82892c844@@Base+0x178>
    fccd:	nop    DWORD PTR [rax]
    fcd0:	cmp    eax,0x99127c82
    fcd5:	je     fd02 <decrypt.eddbfcd82892c844@@Base+0x122>
    fcd7:	cmp    eax,0xa1f667e2
    fcdc:	je     fd3e <decrypt.eddbfcd82892c844@@Base+0x15e>
    fcde:	cmp    eax,0xd1893d7
    fce3:	jne    fca0 <decrypt.eddbfcd82892c844@@Base+0xc0>
    fce5:	mov    ebp,DWORD PTR [rip+0x10e55]        # 20b40 <dlopen@plt+0x4530>
    fceb:	mov    rax,QWORD PTR [rsp+0x10]
    fcf0:	mov    eax,0x641c177c
    fcf5:	jmp    fca0 <decrypt.eddbfcd82892c844@@Base+0xc0>
    fcf7:	mov    eax,0x641c177c
    fcfc:	mov    ebp,DWORD PTR [rsp+0xc]
    fd00:	jmp    fca0 <decrypt.eddbfcd82892c844@@Base+0xc0>
    fd02:	cmp    BYTE PTR [rsp+0xb],0x0
    fd07:	mov    eax,0x60cead63
    fd0c:	cmovne eax,r14d
    fd10:	jmp    fca0 <decrypt.eddbfcd82892c844@@Base+0xc0>
    fd12:	mov    QWORD PTR [rsp+0x10],rbx
    fd17:	mov    rax,QWORD PTR [rsp+0x10]
    fd1c:	mov    QWORD PTR [rsp+0x18],rbx
    fd21:	mov    rsi,QWORD PTR [rsp+0x18]
    fd26:	mov    rdi,r15
    fd29:	call   1c450 <__system_property_get@plt>
    fd2e:	test   eax,eax
    fd30:	mov    eax,0xd1893d7
    fd35:	cmovg  eax,r12d
    fd39:	jmp    fca0 <decrypt.eddbfcd82892c844@@Base+0xc0>
    fd3e:	mov    rdi,QWORD PTR [rsp+0x18]
    fd43:	call   1c460 <atoi@plt>
    fd48:	mov    DWORD PTR [rip+0x10df2],eax        # 20b40 <dlopen@plt+0x4530>
    fd4e:	mov    eax,0xd1893d7
    fd53:	jmp    fca0 <decrypt.eddbfcd82892c844@@Base+0xc0>
    fd58:	mov    eax,ebp
    fd5a:	add    rsp,0x80
    fd61:	pop    rbx
    fd62:	pop    r12
    fd64:	pop    r14
    fd66:	pop    r15
    fd68:	pop    rbp
    fd69:	ret
    fd6a:	int3
    fd6b:	int3
    fd6c:	int3
    fd6d:	int3
    fd6e:	int3
    fd6f:	int3

000000000000fd70 <decrypt.9964d1f98681760d@@Base>:
    fd70:	xor    BYTE PTR [rip+0x10c4f],0x86        # 209c6 <dlopen@plt+0x43b6>
    fd77:	xor    BYTE PTR [rip+0x10c49],0x86        # 209c7 <dlopen@plt+0x43b7>
    fd7e:	xor    BYTE PTR [rip+0x10c43],0x86        # 209c8 <dlopen@plt+0x43b8>
    fd85:	xor    BYTE PTR [rip+0x10c3d],0x86        # 209c9 <dlopen@plt+0x43b9>
    fd8c:	xor    BYTE PTR [rip+0x10c37],0x86        # 209ca <dlopen@plt+0x43ba>
    fd93:	xor    BYTE PTR [rip+0x10c31],0x86        # 209cb <dlopen@plt+0x43bb>
    fd9a:	ret
    fd9b:	int3
    fd9c:	int3
    fd9d:	int3
    fd9e:	int3
    fd9f:	int3
    fda0:	push   rbp
    fda1:	push   r15
    fda3:	push   r14
    fda5:	push   r13
    fda7:	push   r12
    fda9:	push   rbx
    fdaa:	sub    rsp,0xb8
    fdb1:	mov    r12,rcx
    fdb4:	mov    r15d,edx
    fdb7:	lea    rax,[rsp+0x28]
    fdbc:	mov    QWORD PTR [rsp+0x18],rax
    fdc1:	mov    rax,QWORD PTR [rsp+0x18]
    fdc6:	mov    rax,QWORD PTR [rsp+0x18]
    fdcb:	xorps  xmm0,xmm0
    fdce:	movups XMMWORD PTR [rax+0x80],xmm0
    fdd5:	movups XMMWORD PTR [rax+0x70],xmm0
    fdd9:	movups XMMWORD PTR [rax+0x60],xmm0
    fddd:	movups XMMWORD PTR [rax+0x50],xmm0
    fde1:	movups XMMWORD PTR [rax+0x40],xmm0
    fde5:	movups XMMWORD PTR [rax+0x30],xmm0
    fde9:	movups XMMWORD PTR [rax+0x20],xmm0
    fded:	movups XMMWORD PTR [rax+0x10],xmm0
    fdf1:	movups XMMWORD PTR [rax],xmm0
    fdf4:	xor    edx,edx
    fdf6:	call   1c470 <__openat_2@plt>
    fdfb:	mov    DWORD PTR [rsp+0x10],eax
    fdff:	mov    eax,DWORD PTR [rsp+0x10]
    fe03:	cmp    eax,0xffffffff
    fe06:	sete   BYTE PTR [rsp+0xf]
    fe0b:	mov    eax,0xf5fe3fc7
    fe10:	mov    r14d,0x2c8d8bb5
    fe16:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    fe18:	mov    edi,DWORD PTR [rsp+0x10]
    fe1c:	call   1c370 <close@plt>
    fe21:	mov    edi,DWORD PTR [rsp+0x14]
    fe25:	call   1c370 <close@plt>
    fe2a:	mov    rdi,r12
    fe2d:	call   1c480 <unlink@plt>
    fe32:	mov    eax,0xf512dc1e
    fe37:	mov    ebx,0xffffffff
    fe3c:	cmp    eax,0xf512dc1d
    fe41:	jle    fe70 <decrypt.9964d1f98681760d@@Base+0x100>
    fe43:	cmp    eax,0x2c8d8bb4
    fe48:	jle    fec0 <decrypt.9964d1f98681760d@@Base+0x150>
    fe4a:	cmp    eax,0x556ca9f8
    fe4f:	jg     ff36 <decrypt.9964d1f98681760d@@Base+0x1c6>
    fe55:	cmp    eax,0x2c8d8bb5
    fe5a:	je     fe18 <decrypt.9964d1f98681760d@@Base+0xa8>
    fe5c:	cmp    eax,0x53e4b52c
    fe61:	je     fe32 <decrypt.9964d1f98681760d@@Base+0xc2>
    fe63:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    fe65:	cs nop WORD PTR [rax+rax*1+0x0]
    fe6f:	nop
    fe70:	cmp    eax,0xce49a9d0
    fe75:	jle    ff10 <decrypt.9964d1f98681760d@@Base+0x1a0>
    fe7b:	cmp    eax,0xedd81a18
    fe80:	jg     ff5b <decrypt.9964d1f98681760d@@Base+0x1eb>
    fe86:	cmp    eax,0xce49a9d1
    fe8b:	je     ffb1 <decrypt.9964d1f98681760d@@Base+0x241>
    fe91:	cmp    eax,0xd027664a
    fe96:	jne    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    fe98:	mov    edi,DWORD PTR [rsp+0x10]
    fe9c:	lea    rsi,[rsp+0x28]
    fea1:	call   1c490 <fstat@plt>
    fea6:	cmp    eax,0xffffffff
    fea9:	mov    eax,0x9cb2b871
    feae:	mov    ecx,0x53e4b52c
    feb3:	cmove  eax,ecx
    feb6:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    feb8:	nop    DWORD PTR [rax+rax*1+0x0]
    fec0:	cmp    eax,0x27bcb49
    fec5:	jle    ff8f <decrypt.9964d1f98681760d@@Base+0x21f>
    fecb:	cmp    eax,0x27bcb4a
    fed0:	je     ffc1 <decrypt.9964d1f98681760d@@Base+0x251>
    fed6:	cmp    eax,0x108192e1
    fedb:	jne    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    fee1:	mov    esi,DWORD PTR [rsp+0x10]
    fee5:	mov    edi,DWORD PTR [rsp+0x14]
    fee9:	xor    edx,edx
    feeb:	mov    rcx,r13
    feee:	call   1c4a0 <sendfile@plt>
    fef3:	mov    QWORD PTR [rsp+0x20],rax
    fef8:	mov    rax,QWORD PTR [rsp+0x20]
    fefd:	cmp    rax,0xffffffffffffffff
    ff01:	mov    eax,0xedd81a19
    ff06:	cmove  eax,r14d
    ff0a:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ff0f:	nop
    ff10:	cmp    eax,0x8162c068
    ff15:	je     ffcf <decrypt.9964d1f98681760d@@Base+0x25f>
    ff1b:	cmp    eax,0x9cb2b871
    ff20:	je     ffe8 <decrypt.9964d1f98681760d@@Base+0x278>
    ff26:	cmp    eax,0xa0625ede
    ff2b:	je     fe32 <decrypt.9964d1f98681760d@@Base+0xc2>
    ff31:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ff36:	cmp    eax,0x556ca9f9
    ff3b:	je     1001b <decrypt.9964d1f98681760d@@Base+0x2ab>
    ff41:	cmp    eax,0x61f18f37
    ff46:	jne    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ff4c:	mov    eax,0x8162c068
    ff51:	mov    rbp,QWORD PTR [rsp+0x58]
    ff56:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ff5b:	cmp    eax,0xedd81a19
    ff60:	je     10028 <decrypt.9964d1f98681760d@@Base+0x2b8>
    ff66:	cmp    eax,0xef84d40e
    ff6b:	jne    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ff71:	mov    edi,DWORD PTR [rsp+0x10]
    ff75:	call   1c370 <close@plt>
    ff7a:	mov    edi,DWORD PTR [rsp+0x14]
    ff7e:	call   1c370 <close@plt>
    ff83:	mov    eax,0xf512dc1e
    ff88:	xor    ebx,ebx
    ff8a:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ff8f:	cmp    eax,0xf5fe3fc7
    ff94:	jne    1003f <decrypt.9964d1f98681760d@@Base+0x2cf>
    ff9a:	cmp    BYTE PTR [rsp+0xf],0x0
    ff9f:	mov    eax,0xd027664a
    ffa4:	mov    ecx,0xa0625ede
    ffa9:	cmovne eax,ecx
    ffac:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ffb1:	mov    eax,0x108192e1
    ffb6:	mov    r13d,0x7ffff000
    ffbc:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ffc1:	mov    edi,DWORD PTR [rsp+0x10]
    ffc5:	call   1c370 <close@plt>
    ffca:	jmp    fe32 <decrypt.9964d1f98681760d@@Base+0xc2>
    ffcf:	cmp    rbp,0x7ffff000
    ffd6:	mov    eax,0x556ca9f9
    ffdb:	mov    ecx,0xce49a9d1
    ffe0:	cmovg  eax,ecx
    ffe3:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
    ffe8:	mov    ecx,DWORD PTR [rsp+0x40]
    ffec:	mov    edi,r15d
    ffef:	mov    rsi,r12
    fff2:	mov    edx,0x241
    fff7:	xor    eax,eax
    fff9:	call   1c4b0 <openat@plt>
    fffe:	mov    DWORD PTR [rsp+0x14],eax
   10002:	mov    eax,DWORD PTR [rsp+0x14]
   10006:	cmp    eax,0xffffffff
   10009:	mov    eax,0x61f18f37
   1000e:	mov    ecx,0x27bcb4a
   10013:	cmove  eax,ecx
   10016:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
   1001b:	mov    eax,0x108192e1
   10020:	mov    r13,rbp
   10023:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
   10028:	sub    rbp,QWORD PTR [rsp+0x20]
   1002d:	mov    eax,0x8162c068
   10032:	mov    ecx,0xef84d40e
   10037:	cmove  eax,ecx
   1003a:	jmp    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
   1003f:	cmp    eax,0xf512dc1e
   10044:	jne    fe3c <decrypt.9964d1f98681760d@@Base+0xcc>
   1004a:	mov    rax,QWORD PTR [rsp+0x18]
   1004f:	mov    eax,ebx
   10051:	add    rsp,0xb8
   10058:	pop    rbx
   10059:	pop    r12
   1005b:	pop    r13
   1005d:	pop    r14
   1005f:	pop    r15
   10061:	pop    rbp
   10062:	ret
   10063:	int3
   10064:	int3
   10065:	int3
   10066:	int3
   10067:	int3
   10068:	int3
   10069:	int3
   1006a:	int3
   1006b:	int3
   1006c:	int3
   1006d:	int3
   1006e:	int3
   1006f:	int3
   10070:	push   rbp
   10071:	push   r15
   10073:	push   r14
   10075:	push   r13
   10077:	push   r12
   10079:	push   rbx
   1007a:	sub    rsp,0x28
   1007e:	mov    rbx,rdx
   10081:	mov    rbp,rsi
   10084:	mov    DWORD PTR [rsp+0x14],edi
   10088:	mov    ecx,0x5a33ea4c
   1008d:	mov    eax,0x3b913e42
   10092:	test   rbx,rbx
   10095:	mov    r13d,0x6f2ab903
   1009b:	cmove  r13d,ecx
   1009f:	mov    r15d,0xffffffff
   100a5:	cs nop WORD PTR [rax+rax*1+0x0]
   100af:	nop
   100b0:	cmp    eax,0x3b913e41
   100b5:	jle    100e0 <decrypt.9964d1f98681760d@@Base+0x370>
   100b7:	cmp    eax,0x5a33ea4b
   100bc:	jg     10120 <decrypt.9964d1f98681760d@@Base+0x3b0>
   100be:	cmp    eax,0x3b913e42
   100c3:	je     10239 <decrypt.9964d1f98681760d@@Base+0x4c9>
   100c9:	cmp    eax,0x3dfb6bc4
   100ce:	jne    100b0 <decrypt.9964d1f98681760d@@Base+0x340>
   100d0:	jmp    102a0 <decrypt.9964d1f98681760d@@Base+0x530>
   100d5:	cs nop WORD PTR [rax+rax*1+0x0]
   100df:	nop
   100e0:	cmp    eax,0x987a19f1
   100e5:	je     10241 <decrypt.9964d1f98681760d@@Base+0x4d1>
   100eb:	cmp    eax,0xe2d65d9a
   100f0:	je     102c2 <decrypt.9964d1f98681760d@@Base+0x552>
   100f6:	cmp    eax,0xfc1d5d8
   100fb:	jne    100b0 <decrypt.9964d1f98681760d@@Base+0x340>
   100fd:	mov    eax,0x3dfb6bc4
   10102:	mov    DWORD PTR [rsp+0x10],0x1
   1010a:	mov    r14,rbx
   1010d:	mov    r12,rbp
   10110:	jmp    100b0 <decrypt.9964d1f98681760d@@Base+0x340>
   10112:	cs nop WORD PTR [rax+rax*1+0x0]
   1011c:	nop    DWORD PTR [rax+0x0]
   10120:	cmp    eax,0x5a33ea4c
   10125:	je     10263 <decrypt.9964d1f98681760d@@Base+0x4f3>
   1012b:	cmp    eax,0x6f2ab903
   10130:	jne    100b0 <decrypt.9964d1f98681760d@@Base+0x340>
   10136:	mov    eax,0xb707e098
   1013b:	nop    DWORD PTR [rax+rax*1+0x0]
   10140:	cmp    eax,0x2c74181f
   10145:	je     10202 <decrypt.9964d1f98681760d@@Base+0x492>
   1014b:	cmp    eax,0x14856395
   10150:	je     10270 <decrypt.9964d1f98681760d@@Base+0x500>
   10156:	cmp    eax,0xb707e098
   1015b:	jne    10140 <decrypt.9964d1f98681760d@@Base+0x3d0>
   1015d:	mov    BYTE PTR [rsp+0xf],0x1
   10162:	mov    ecx,0x54aacf8b
   10167:	jmp    10170 <decrypt.9964d1f98681760d@@Base+0x400>
   10169:	mov    ecx,0x1ab34df3
   1016e:	xchg   ax,ax
   10170:	cmp    ecx,0x1ab34df2
   10176:	jg     101a0 <decrypt.9964d1f98681760d@@Base+0x430>
   10178:	cmp    ecx,0xd6ab6018
   1017e:	je     101cc <decrypt.9964d1f98681760d@@Base+0x45c>
   10180:	cmp    ecx,0xd956a0d0
   10186:	je     10169 <decrypt.9964d1f98681760d@@Base+0x3f9>
   10188:	cmp    ecx,0xe3a19dd
   1018e:	jne    10170 <decrypt.9964d1f98681760d@@Base+0x400>
   10190:	jmp    1021c <decrypt.9964d1f98681760d@@Base+0x4ac>
   10195:	cs nop WORD PTR [rax+rax*1+0x0]
   1019f:	nop
   101a0:	cmp    ecx,0x1ab34df3
   101a6:	je     101e2 <decrypt.9964d1f98681760d@@Base+0x472>
   101a8:	cmp    ecx,0x5acb1150
   101ae:	je     10169 <decrypt.9964d1f98681760d@@Base+0x3f9>
   101b0:	cmp    ecx,0x54aacf8b
   101b6:	jne    10170 <decrypt.9964d1f98681760d@@Base+0x400>
   101b8:	cmp    BYTE PTR [rsp+0xf],0x0
   101bd:	mov    ecx,0x5acb1150
   101c2:	mov    edx,0xd956a0d0
   101c7:	cmovne ecx,edx
   101ca:	jmp    10170 <decrypt.9964d1f98681760d@@Base+0x400>
   101cc:	mov    edi,DWORD PTR [rsp+0x14]
   101d0:	mov    rsi,rbp
   101d3:	mov    rdx,rbx
   101d6:	call   1c4c0 <read@plt>
   101db:	mov    ecx,0xe3a19dd
   101e0:	jmp    10170 <decrypt.9964d1f98681760d@@Base+0x400>
   101e2:	mov    edi,DWORD PTR [rsp+0x14]
   101e6:	mov    rsi,rbp
   101e9:	mov    rdx,rbx
   101ec:	mov    rcx,0xffffffffffffffff
   101f3:	call   1c4d0 <__read_chk@plt>
   101f8:	mov    ecx,0xe3a19dd
   101fd:	jmp    10170 <decrypt.9964d1f98681760d@@Base+0x400>
   10202:	call   1c350 <__errno@plt>
   10207:	cmp    DWORD PTR [rax],0x4
   1020a:	mov    eax,0x14856395
   1020f:	mov    ecx,0xb707e098
   10214:	cmove  eax,ecx
   10217:	jmp    10140 <decrypt.9964d1f98681760d@@Base+0x3d0>
   1021c:	mov    QWORD PTR [rsp+0x20],rax
   10221:	cmp    QWORD PTR [rsp+0x20],0x0
   10227:	mov    eax,0x14856395
   1022c:	mov    ecx,0x2c74181f
   10231:	cmovs  eax,ecx
   10234:	jmp    10140 <decrypt.9964d1f98681760d@@Base+0x3d0>
   10239:	mov    eax,r13d
   1023c:	jmp    100b0 <decrypt.9964d1f98681760d@@Base+0x340>
   10241:	mov    r12,QWORD PTR [rsp+0x18]
   10246:	add    r12,rbp
   10249:	mov    r14,rbx
   1024c:	sub    r14,QWORD PTR [rsp+0x18]
   10251:	mov    eax,0x3dfb6bc4
   10256:	mov    DWORD PTR [rsp+0x10],0x0
   1025e:	jmp    100b0 <decrypt.9964d1f98681760d@@Base+0x340>
   10263:	mov    eax,0xe2d65d9a
   10268:	xor    r15d,r15d
   1026b:	jmp    100b0 <decrypt.9964d1f98681760d@@Base+0x340>
   10270:	mov    rax,QWORD PTR [rsp+0x20]
   10275:	mov    QWORD PTR [rsp+0x18],rax
   1027a:	cmp    QWORD PTR [rsp+0x18],0x0
   10280:	mov    eax,0x987a19f1
   10285:	mov    ecx,0xfc1d5d8
   1028a:	cmovle eax,ecx
   1028d:	jmp    100b0 <decrypt.9964d1f98681760d@@Base+0x340>
   10292:	cs nop WORD PTR [rax+rax*1+0x0]
   1029c:	nop    DWORD PTR [rax+0x0]
   102a0:	cmp    DWORD PTR [rsp+0x10],0x0
   102a5:	mov    eax,0xe2d65d9a
   102aa:	mov    ecx,0x3b913e42
   102af:	cmove  eax,ecx
   102b2:	mov    rbx,r14
   102b5:	mov    rbp,r12
   102b8:	mov    ecx,0x5a33ea4c
   102bd:	jmp    10092 <decrypt.9964d1f98681760d@@Base+0x322>
   102c2:	mov    eax,r15d
   102c5:	add    rsp,0x28
   102c9:	pop    rbx
   102ca:	pop    r12
   102cc:	pop    r13
   102ce:	pop    r14
   102d0:	pop    r15
   102d2:	pop    rbp
   102d3:	ret
   102d4:	int3
   102d5:	int3
   102d6:	int3
   102d7:	int3
   102d8:	int3
   102d9:	int3
   102da:	int3
   102db:	int3
   102dc:	int3
   102dd:	int3
   102de:	int3
   102df:	int3
   102e0:	push   rbp
   102e1:	push   r15
   102e3:	push   r14
   102e5:	push   r13
   102e7:	push   r12
   102e9:	push   rbx
   102ea:	sub    rsp,0x18
   102ee:	mov    rbx,rdx
   102f1:	mov    r14,rsi
   102f4:	mov    DWORD PTR [rsp+0x14],edi
   102f8:	mov    eax,0x87ddaa19
   102fd:	jmp    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   102ff:	mov    rbp,QWORD PTR [rsp+0x8]
   10304:	add    rbp,r14
   10307:	mov    r12,rbx
   1030a:	sub    r12,QWORD PTR [rsp+0x8]
   1030f:	mov    eax,0x648a2753
   10314:	xor    r13d,r13d
   10317:	nop    WORD PTR [rax+rax*1+0x0]
   10320:	cmp    eax,0x35363752
   10325:	jg     10360 <decrypt.9964d1f98681760d@@Base+0x5f0>
   10327:	cmp    eax,0xc633a7cc
   1032c:	jle    10380 <decrypt.9964d1f98681760d@@Base+0x610>
   1032e:	cmp    eax,0xc85b2108
   10333:	je     103e4 <decrypt.9964d1f98681760d@@Base+0x674>
   10339:	cmp    eax,0x270af1a2
   1033e:	jne    1044c <decrypt.9964d1f98681760d@@Base+0x6dc>
   10344:	mov    eax,0x648a2753
   10349:	mov    r13d,0x1
   1034f:	jmp    10441 <decrypt.9964d1f98681760d@@Base+0x6d1>
   10354:	cs nop WORD PTR [rax+rax*1+0x0]
   1035e:	xchg   ax,ax
   10360:	cmp    eax,0x44a0cb31
   10365:	jg     103b0 <decrypt.9964d1f98681760d@@Base+0x640>
   10367:	cmp    eax,0x35363753
   1036c:	je     102ff <decrypt.9964d1f98681760d@@Base+0x58f>
   1036e:	cmp    eax,0x3e54b9e6
   10373:	jne    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   10375:	mov    eax,0xc633a7cd
   1037a:	xor    r15d,r15d
   1037d:	jmp    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   1037f:	nop
   10380:	cmp    eax,0x87ddaa19
   10385:	je     10421 <decrypt.9964d1f98681760d@@Base+0x6b1>
   1038b:	cmp    eax,0xa92c7f5b
   10390:	jne    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   10392:	call   1c350 <__errno@plt>
   10397:	cmp    DWORD PTR [rax],0x4
   1039a:	mov    eax,0x270af1a2
   1039f:	mov    ecx,0x44a0cb32
   103a4:	cmove  eax,ecx
   103a7:	jmp    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   103ac:	nop    DWORD PTR [rax+0x0]
   103b0:	cmp    eax,0x44a0cb32
   103b5:	je     10436 <decrypt.9964d1f98681760d@@Base+0x6c6>
   103b7:	cmp    eax,0x648a2753
   103bc:	jne    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   103c2:	cmp    r13d,0x1
   103c6:	mov    eax,0x87ddaa19
   103cb:	mov    ecx,0xc633a7cd
   103d0:	cmove  eax,ecx
   103d3:	mov    r15d,0xffffffff
   103d9:	mov    rbx,r12
   103dc:	mov    r14,rbp
   103df:	jmp    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   103e4:	movabs rdx,0x7fffffffffffffff
   103ee:	cmp    rbx,rdx
   103f1:	cmovb  rdx,rbx
   103f5:	mov    edi,DWORD PTR [rsp+0x14]
   103f9:	mov    rsi,r14
   103fc:	call   1c4e0 <write@plt>
   10401:	mov    QWORD PTR [rsp+0x8],rax
   10406:	mov    rax,QWORD PTR [rsp+0x8]
   1040b:	cmp    rax,0xffffffffffffffff
   1040f:	mov    eax,0x35363753
   10414:	mov    ecx,0xa92c7f5b
   10419:	cmove  eax,ecx
   1041c:	jmp    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   10421:	test   rbx,rbx
   10424:	mov    eax,0xc85b2108
   10429:	mov    ecx,0x3e54b9e6
   1042e:	cmove  eax,ecx
   10431:	jmp    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   10436:	mov    eax,0x648a2753
   1043b:	mov    r13d,0x2
   10441:	mov    r12,rbx
   10444:	mov    rbp,r14
   10447:	jmp    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   1044c:	cmp    eax,0xc633a7cd
   10451:	jne    10320 <decrypt.9964d1f98681760d@@Base+0x5b0>
   10457:	mov    eax,r15d
   1045a:	add    rsp,0x18
   1045e:	pop    rbx
   1045f:	pop    r12
   10461:	pop    r13
   10463:	pop    r14
   10465:	pop    r15
   10467:	pop    rbp
   10468:	ret
   10469:	int3
   1046a:	int3
   1046b:	int3
   1046c:	int3
   1046d:	int3
   1046e:	int3
   1046f:	int3

0000000000010470 <decrypt.d8ea2726e344cd6e@@Base>:
   10470:	movaps xmm0,XMMWORD PTR [rip+0xf279]        # 1f6f0 <dlopen@plt+0x30e0>
   10477:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6e42]        # 72c0 <decrypt.cb877afcdd0c01fb@@Base-0x3610>
   1047e:	movaps XMMWORD PTR [rip+0xf26b],xmm0        # 1f6f0 <dlopen@plt+0x30e0>
   10485:	xor    BYTE PTR [rip+0xf274],0xaa        # 1f700 <dlopen@plt+0x30f0>
   1048c:	xor    BYTE PTR [rip+0xf26e],0xaa        # 1f701 <dlopen@plt+0x30f1>
   10493:	xor    BYTE PTR [rip+0xf268],0xaa        # 1f702 <dlopen@plt+0x30f2>
   1049a:	xor    BYTE PTR [rip+0xf262],0xaa        # 1f703 <dlopen@plt+0x30f3>
   104a1:	xor    BYTE PTR [rip+0xf25c],0xaa        # 1f704 <dlopen@plt+0x30f4>
   104a8:	xor    BYTE PTR [rip+0xf256],0xaa        # 1f705 <dlopen@plt+0x30f5>
   104af:	ret

00000000000104b0 <decrypt.b612c6e20b22cdb1@@Base>:
   104b0:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff6e19]        # 72d0 <decrypt.cb877afcdd0c01fb@@Base-0x3600>
   104b7:	movaps xmm1,XMMWORD PTR [rip+0xf212]        # 1f6d0 <dlopen@plt+0x30c0>
   104be:	xorps  xmm1,xmm0
   104c1:	movaps XMMWORD PTR [rip+0xf208],xmm1        # 1f6d0 <dlopen@plt+0x30c0>
   104c8:	xorps  xmm0,XMMWORD PTR [rip+0xf211]        # 1f6e0 <dlopen@plt+0x30d0>
   104cf:	movaps XMMWORD PTR [rip+0xf20a],xmm0        # 1f6e0 <dlopen@plt+0x30d0>
   104d6:	ret
   104d7:	int3
   104d8:	int3
   104d9:	int3
   104da:	int3
   104db:	int3
   104dc:	int3
   104dd:	int3
   104de:	int3
   104df:	int3

00000000000104e0 <decrypt.dfd686bae27ec9aa@@Base>:
   104e0:	xor    BYTE PTR [rip+0x104e5],0xb7        # 209cc <dlopen@plt+0x43bc>
   104e7:	xor    BYTE PTR [rip+0x104df],0xb7        # 209cd <dlopen@plt+0x43bd>
   104ee:	xor    BYTE PTR [rip+0x104d9],0xb7        # 209ce <dlopen@plt+0x43be>
   104f5:	xor    BYTE PTR [rip+0x104d3],0xb7        # 209cf <dlopen@plt+0x43bf>
   104fc:	xor    BYTE PTR [rip+0x104cd],0xb7        # 209d0 <dlopen@plt+0x43c0>
   10503:	xor    BYTE PTR [rip+0x104c7],0xb7        # 209d1 <dlopen@plt+0x43c1>
   1050a:	xor    BYTE PTR [rip+0x104c1],0xb7        # 209d2 <dlopen@plt+0x43c2>
   10511:	xor    BYTE PTR [rip+0x104bb],0xb7        # 209d3 <dlopen@plt+0x43c3>
   10518:	xor    BYTE PTR [rip+0x104b5],0xb7        # 209d4 <dlopen@plt+0x43c4>
   1051f:	xor    BYTE PTR [rip+0x104af],0xb7        # 209d5 <dlopen@plt+0x43c5>
   10526:	xor    BYTE PTR [rip+0x104a9],0xb7        # 209d6 <dlopen@plt+0x43c6>
   1052d:	xor    BYTE PTR [rip+0x104a3],0xb7        # 209d7 <dlopen@plt+0x43c7>
   10534:	xor    BYTE PTR [rip+0x1049d],0xb7        # 209d8 <dlopen@plt+0x43c8>
   1053b:	ret
   1053c:	int3
   1053d:	int3
   1053e:	int3
   1053f:	int3

0000000000010540 <decrypt.be4a878bfc6485f@@Base>:
   10540:	movaps xmm0,XMMWORD PTR [rip+0xf169]        # 1f6b0 <dlopen@plt+0x30a0>
   10547:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff66e2]        # 6c30 <decrypt.cb877afcdd0c01fb@@Base-0x3ca0>
   1054e:	movaps XMMWORD PTR [rip+0xf15b],xmm0        # 1f6b0 <dlopen@plt+0x30a0>
   10555:	movsd  xmm0,QWORD PTR [rip+0xf163]        # 1f6c0 <dlopen@plt+0x30b0>
   1055d:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff66dc]        # 6c40 <decrypt.cb877afcdd0c01fb@@Base-0x3c90>
   10564:	movlps QWORD PTR [rip+0xf155],xmm0        # 1f6c0 <dlopen@plt+0x30b0>
   1056b:	xor    BYTE PTR [rip+0xf156],0x1c        # 1f6c8 <dlopen@plt+0x30b8>
   10572:	xor    BYTE PTR [rip+0xf150],0x1c        # 1f6c9 <dlopen@plt+0x30b9>
   10579:	xor    BYTE PTR [rip+0xf14a],0x1c        # 1f6ca <dlopen@plt+0x30ba>
   10580:	xor    BYTE PTR [rip+0xf144],0x1c        # 1f6cb <dlopen@plt+0x30bb>
   10587:	xor    BYTE PTR [rip+0xf13e],0x1c        # 1f6cc <dlopen@plt+0x30bc>
   1058e:	xor    BYTE PTR [rip+0xf138],0x1c        # 1f6cd <dlopen@plt+0x30bd>
   10595:	ret
   10596:	int3
   10597:	int3
   10598:	int3
   10599:	int3
   1059a:	int3
   1059b:	int3
   1059c:	int3
   1059d:	int3
   1059e:	int3
   1059f:	int3

00000000000105a0 <decrypt.f2b7f5da3f7ad4b6@@Base>:
   105a0:	movaps xmm0,XMMWORD PTR [rip+0xf0e9]        # 1f690 <dlopen@plt+0x3080>
   105a7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6a32]        # 6fe0 <decrypt.cb877afcdd0c01fb@@Base-0x38f0>
   105ae:	movaps XMMWORD PTR [rip+0xf0db],xmm0        # 1f690 <dlopen@plt+0x3080>
   105b5:	movsd  xmm0,QWORD PTR [rip+0xf0e3]        # 1f6a0 <dlopen@plt+0x3090>
   105bd:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff682c]        # 6df0 <decrypt.cb877afcdd0c01fb@@Base-0x3ae0>
   105c4:	movlps QWORD PTR [rip+0xf0d5],xmm0        # 1f6a0 <dlopen@plt+0x3090>
   105cb:	xor    BYTE PTR [rip+0xf0d6],0x28        # 1f6a8 <dlopen@plt+0x3098>
   105d2:	xor    BYTE PTR [rip+0xf0d0],0x28        # 1f6a9 <dlopen@plt+0x3099>
   105d9:	xor    BYTE PTR [rip+0xf0ca],0x28        # 1f6aa <dlopen@plt+0x309a>
   105e0:	xor    BYTE PTR [rip+0xf0c4],0x28        # 1f6ab <dlopen@plt+0x309b>
   105e7:	xor    BYTE PTR [rip+0xf0be],0x28        # 1f6ac <dlopen@plt+0x309c>
   105ee:	xor    BYTE PTR [rip+0xf0b8],0x28        # 1f6ad <dlopen@plt+0x309d>
   105f5:	xor    BYTE PTR [rip+0xf0b2],0x28        # 1f6ae <dlopen@plt+0x309e>
   105fc:	ret
   105fd:	int3
   105fe:	int3
   105ff:	int3

0000000000010600 <decrypt.c4a284a7618c528e@@Base>:
   10600:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff6729]        # 6d30 <decrypt.cb877afcdd0c01fb@@Base-0x3ba0>
   10607:	movaps xmm1,XMMWORD PTR [rip+0xf062]        # 1f670 <dlopen@plt+0x3060>
   1060e:	xorps  xmm1,xmm0
   10611:	movaps XMMWORD PTR [rip+0xf058],xmm1        # 1f670 <dlopen@plt+0x3060>
   10618:	xorps  xmm0,XMMWORD PTR [rip+0xf061]        # 1f680 <dlopen@plt+0x3070>
   1061f:	movaps XMMWORD PTR [rip+0xf05a],xmm0        # 1f680 <dlopen@plt+0x3070>
   10626:	ret
   10627:	int3
   10628:	int3
   10629:	int3
   1062a:	int3
   1062b:	int3
   1062c:	int3
   1062d:	int3
   1062e:	int3
   1062f:	int3

0000000000010630 <decrypt.e8c0f84fa7e14861@@Base>:
   10630:	movaps xmm0,XMMWORD PTR [rip+0xf019]        # 1f650 <dlopen@plt+0x3040>
   10637:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6862]        # 6ea0 <decrypt.cb877afcdd0c01fb@@Base-0x3a30>
   1063e:	movaps XMMWORD PTR [rip+0xf00b],xmm0        # 1f650 <dlopen@plt+0x3040>
   10645:	movsd  xmm0,QWORD PTR [rip+0xf013]        # 1f660 <dlopen@plt+0x3050>
   1064d:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6a4c]        # 70a0 <decrypt.cb877afcdd0c01fb@@Base-0x3830>
   10654:	movlps QWORD PTR [rip+0xf005],xmm0        # 1f660 <dlopen@plt+0x3050>
   1065b:	xor    BYTE PTR [rip+0xf006],0x4f        # 1f668 <dlopen@plt+0x3058>
   10662:	xor    BYTE PTR [rip+0xf000],0x4f        # 1f669 <dlopen@plt+0x3059>
   10669:	xor    BYTE PTR [rip+0xeffa],0x4f        # 1f66a <dlopen@plt+0x305a>
   10670:	xor    BYTE PTR [rip+0xeff4],0x4f        # 1f66b <dlopen@plt+0x305b>
   10677:	xor    BYTE PTR [rip+0xefee],0x4f        # 1f66c <dlopen@plt+0x305c>
   1067e:	xor    BYTE PTR [rip+0xefe8],0x4f        # 1f66d <dlopen@plt+0x305d>
   10685:	ret
   10686:	int3
   10687:	int3
   10688:	int3
   10689:	int3
   1068a:	int3
   1068b:	int3
   1068c:	int3
   1068d:	int3
   1068e:	int3
   1068f:	int3

0000000000010690 <decrypt.12ba879e9e6faff5@@Base>:
   10690:	movaps xmm0,XMMWORD PTR [rip+0xef99]        # 1f630 <dlopen@plt+0x3020>
   10697:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff68b2]        # 6f50 <decrypt.cb877afcdd0c01fb@@Base-0x3980>
   1069e:	movaps XMMWORD PTR [rip+0xef8b],xmm0        # 1f630 <dlopen@plt+0x3020>
   106a5:	xor    BYTE PTR [rip+0xef94],0xeb        # 1f640 <dlopen@plt+0x3030>
   106ac:	xor    BYTE PTR [rip+0xef8e],0xeb        # 1f641 <dlopen@plt+0x3031>
   106b3:	xor    BYTE PTR [rip+0xef88],0xeb        # 1f642 <dlopen@plt+0x3032>
   106ba:	xor    BYTE PTR [rip+0xef82],0xeb        # 1f643 <dlopen@plt+0x3033>
   106c1:	xor    BYTE PTR [rip+0xef7c],0xeb        # 1f644 <dlopen@plt+0x3034>
   106c8:	xor    BYTE PTR [rip+0xef76],0xeb        # 1f645 <dlopen@plt+0x3035>
   106cf:	xor    BYTE PTR [rip+0xef70],0xeb        # 1f646 <dlopen@plt+0x3036>
   106d6:	xor    BYTE PTR [rip+0xef6a],0xeb        # 1f647 <dlopen@plt+0x3037>
   106dd:	xor    BYTE PTR [rip+0xef64],0xeb        # 1f648 <dlopen@plt+0x3038>
   106e4:	xor    BYTE PTR [rip+0xef5e],0xeb        # 1f649 <dlopen@plt+0x3039>
   106eb:	xor    BYTE PTR [rip+0xef58],0xeb        # 1f64a <dlopen@plt+0x303a>
   106f2:	ret
   106f3:	int3
   106f4:	int3
   106f5:	int3
   106f6:	int3
   106f7:	int3
   106f8:	int3
   106f9:	int3
   106fa:	int3
   106fb:	int3
   106fc:	int3
   106fd:	int3
   106fe:	int3
   106ff:	int3

0000000000010700 <decrypt.4ce907010bcc44ee@@Base>:
   10700:	movaps xmm0,XMMWORD PTR [rip+0xef09]        # 1f610 <dlopen@plt+0x3000>
   10707:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6c12]        # 7320 <decrypt.cb877afcdd0c01fb@@Base-0x35b0>
   1070e:	movaps XMMWORD PTR [rip+0xeefb],xmm0        # 1f610 <dlopen@plt+0x3000>
   10715:	xor    BYTE PTR [rip+0xef04],0xfa        # 1f620 <dlopen@plt+0x3010>
   1071c:	xor    BYTE PTR [rip+0xeefe],0xfa        # 1f621 <dlopen@plt+0x3011>
   10723:	xor    BYTE PTR [rip+0xeef8],0xfa        # 1f622 <dlopen@plt+0x3012>
   1072a:	xor    BYTE PTR [rip+0xeef2],0xfa        # 1f623 <dlopen@plt+0x3013>
   10731:	xor    BYTE PTR [rip+0xeeec],0xfa        # 1f624 <dlopen@plt+0x3014>
   10738:	xor    BYTE PTR [rip+0xeee6],0xfa        # 1f625 <dlopen@plt+0x3015>
   1073f:	xor    BYTE PTR [rip+0xeee0],0xfa        # 1f626 <dlopen@plt+0x3016>
   10746:	xor    BYTE PTR [rip+0xeeda],0xfa        # 1f627 <dlopen@plt+0x3017>
   1074d:	xor    BYTE PTR [rip+0xeed4],0xfa        # 1f628 <dlopen@plt+0x3018>
   10754:	ret
   10755:	int3
   10756:	int3
   10757:	int3
   10758:	int3
   10759:	int3
   1075a:	int3
   1075b:	int3
   1075c:	int3
   1075d:	int3
   1075e:	int3
   1075f:	int3

0000000000010760 <decrypt.28648e46fe6a3e51@@Base>:
   10760:	movaps xmm0,XMMWORD PTR [rip+0xee89]        # 1f5f0 <dlopen@plt+0x2fe0>
   10767:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6af2]        # 7260 <decrypt.cb877afcdd0c01fb@@Base-0x3670>
   1076e:	movaps XMMWORD PTR [rip+0xee7b],xmm0        # 1f5f0 <dlopen@plt+0x2fe0>
   10775:	xor    BYTE PTR [rip+0xee84],0xa3        # 1f600 <dlopen@plt+0x2ff0>
   1077c:	xor    BYTE PTR [rip+0xee7e],0xa3        # 1f601 <dlopen@plt+0x2ff1>
   10783:	xor    BYTE PTR [rip+0xee78],0xa3        # 1f602 <dlopen@plt+0x2ff2>
   1078a:	xor    BYTE PTR [rip+0xee72],0xa3        # 1f603 <dlopen@plt+0x2ff3>
   10791:	xor    BYTE PTR [rip+0xee6c],0xa3        # 1f604 <dlopen@plt+0x2ff4>
   10798:	xor    BYTE PTR [rip+0xee66],0xa3        # 1f605 <dlopen@plt+0x2ff5>
   1079f:	xor    BYTE PTR [rip+0xee60],0xa3        # 1f606 <dlopen@plt+0x2ff6>
   107a6:	xor    BYTE PTR [rip+0xee5a],0xa3        # 1f607 <dlopen@plt+0x2ff7>
   107ad:	ret
   107ae:	int3
   107af:	int3

00000000000107b0 <decrypt.b2ca507d100ace01@@Base>:
   107b0:	movaps xmm0,XMMWORD PTR [rip+0xee19]        # 1f5d0 <dlopen@plt+0x2fc0>
   107b7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6c52]        # 7410 <decrypt.cb877afcdd0c01fb@@Base-0x34c0>
   107be:	movaps XMMWORD PTR [rip+0xee0b],xmm0        # 1f5d0 <dlopen@plt+0x2fc0>
   107c5:	xor    BYTE PTR [rip+0xee14],0x84        # 1f5e0 <dlopen@plt+0x2fd0>
   107cc:	xor    BYTE PTR [rip+0xee0e],0x84        # 1f5e1 <dlopen@plt+0x2fd1>
   107d3:	xor    BYTE PTR [rip+0xee08],0x84        # 1f5e2 <dlopen@plt+0x2fd2>
   107da:	xor    BYTE PTR [rip+0xee02],0x84        # 1f5e3 <dlopen@plt+0x2fd3>
   107e1:	xor    BYTE PTR [rip+0xedfc],0x84        # 1f5e4 <dlopen@plt+0x2fd4>
   107e8:	xor    BYTE PTR [rip+0xedf6],0x84        # 1f5e5 <dlopen@plt+0x2fd5>
   107ef:	xor    BYTE PTR [rip+0xedf0],0x84        # 1f5e6 <dlopen@plt+0x2fd6>
   107f6:	xor    BYTE PTR [rip+0xedea],0x84        # 1f5e7 <dlopen@plt+0x2fd7>
   107fd:	ret
   107fe:	int3
   107ff:	int3

0000000000010800 <decrypt.c13a7f6b70a664f8@@Base>:
   10800:	movaps xmm0,XMMWORD PTR [rip+0xeda9]        # 1f5b0 <dlopen@plt+0x2fa0>
   10807:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff64a2]        # 6cb0 <decrypt.cb877afcdd0c01fb@@Base-0x3c20>
   1080e:	movaps XMMWORD PTR [rip+0xed9b],xmm0        # 1f5b0 <dlopen@plt+0x2fa0>
   10815:	xor    BYTE PTR [rip+0xeda4],0xca        # 1f5c0 <dlopen@plt+0x2fb0>
   1081c:	xor    BYTE PTR [rip+0xed9e],0xca        # 1f5c1 <dlopen@plt+0x2fb1>
   10823:	xor    BYTE PTR [rip+0xed98],0xca        # 1f5c2 <dlopen@plt+0x2fb2>
   1082a:	xor    BYTE PTR [rip+0xed92],0xca        # 1f5c3 <dlopen@plt+0x2fb3>
   10831:	xor    BYTE PTR [rip+0xed8c],0xca        # 1f5c4 <dlopen@plt+0x2fb4>
   10838:	xor    BYTE PTR [rip+0xed86],0xca        # 1f5c5 <dlopen@plt+0x2fb5>
   1083f:	xor    BYTE PTR [rip+0xed80],0xca        # 1f5c6 <dlopen@plt+0x2fb6>
   10846:	xor    BYTE PTR [rip+0xed7a],0xca        # 1f5c7 <dlopen@plt+0x2fb7>
   1084d:	xor    BYTE PTR [rip+0xed74],0xca        # 1f5c8 <dlopen@plt+0x2fb8>
   10854:	ret
   10855:	int3
   10856:	int3
   10857:	int3
   10858:	int3
   10859:	int3
   1085a:	int3
   1085b:	int3
   1085c:	int3
   1085d:	int3
   1085e:	int3
   1085f:	int3

0000000000010860 <decrypt.fdde54305014cef6@@Base>:
   10860:	movaps xmm0,XMMWORD PTR [rip+0xed29]        # 1f590 <dlopen@plt+0x2f80>
   10867:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6552]        # 6dc0 <decrypt.cb877afcdd0c01fb@@Base-0x3b10>
   1086e:	movaps XMMWORD PTR [rip+0xed1b],xmm0        # 1f590 <dlopen@plt+0x2f80>
   10875:	xor    BYTE PTR [rip+0xed24],0x33        # 1f5a0 <dlopen@plt+0x2f90>
   1087c:	xor    BYTE PTR [rip+0xed1e],0x33        # 1f5a1 <dlopen@plt+0x2f91>
   10883:	xor    BYTE PTR [rip+0xed18],0x33        # 1f5a2 <dlopen@plt+0x2f92>
   1088a:	xor    BYTE PTR [rip+0xed12],0x33        # 1f5a3 <dlopen@plt+0x2f93>
   10891:	xor    BYTE PTR [rip+0xed0c],0x33        # 1f5a4 <dlopen@plt+0x2f94>
   10898:	xor    BYTE PTR [rip+0xed06],0x33        # 1f5a5 <dlopen@plt+0x2f95>
   1089f:	xor    BYTE PTR [rip+0xed00],0x33        # 1f5a6 <dlopen@plt+0x2f96>
   108a6:	xor    BYTE PTR [rip+0xecfa],0x33        # 1f5a7 <dlopen@plt+0x2f97>
   108ad:	xor    BYTE PTR [rip+0xecf4],0x33        # 1f5a8 <dlopen@plt+0x2f98>
   108b4:	xor    BYTE PTR [rip+0xecee],0x33        # 1f5a9 <dlopen@plt+0x2f99>
   108bb:	xor    BYTE PTR [rip+0xece8],0x33        # 1f5aa <dlopen@plt+0x2f9a>
   108c2:	xor    BYTE PTR [rip+0xece2],0x33        # 1f5ab <dlopen@plt+0x2f9b>
   108c9:	ret
   108ca:	int3
   108cb:	int3
   108cc:	int3
   108cd:	int3
   108ce:	int3
   108cf:	int3

00000000000108d0 <decrypt.fc29fdaa62c97ec4@@Base>:
   108d0:	movaps xmm0,XMMWORD PTR [rip+0xec99]        # 1f570 <dlopen@plt+0x2f60>
   108d7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6862]        # 7140 <decrypt.cb877afcdd0c01fb@@Base-0x3790>
   108de:	movaps XMMWORD PTR [rip+0xec8b],xmm0        # 1f570 <dlopen@plt+0x2f60>
   108e5:	xor    BYTE PTR [rip+0xec94],0x74        # 1f580 <dlopen@plt+0x2f70>
   108ec:	xor    BYTE PTR [rip+0xec8e],0x74        # 1f581 <dlopen@plt+0x2f71>
   108f3:	xor    BYTE PTR [rip+0xec88],0x74        # 1f582 <dlopen@plt+0x2f72>
   108fa:	xor    BYTE PTR [rip+0xec82],0x74        # 1f583 <dlopen@plt+0x2f73>
   10901:	xor    BYTE PTR [rip+0xec7c],0x74        # 1f584 <dlopen@plt+0x2f74>
   10908:	xor    BYTE PTR [rip+0xec76],0x74        # 1f585 <dlopen@plt+0x2f75>
   1090f:	xor    BYTE PTR [rip+0xec70],0x74        # 1f586 <dlopen@plt+0x2f76>
   10916:	xor    BYTE PTR [rip+0xec6a],0x74        # 1f587 <dlopen@plt+0x2f77>
   1091d:	xor    BYTE PTR [rip+0xec64],0x74        # 1f588 <dlopen@plt+0x2f78>
   10924:	ret
   10925:	int3
   10926:	int3
   10927:	int3
   10928:	int3
   10929:	int3
   1092a:	int3
   1092b:	int3
   1092c:	int3
   1092d:	int3
   1092e:	int3
   1092f:	int3

0000000000010930 <decrypt.7662557bd05d7ea9@@Base>:
   10930:	movaps xmm0,XMMWORD PTR [rip+0xec19]        # 1f550 <dlopen@plt+0x2f40>
   10937:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6ac2]        # 7400 <decrypt.cb877afcdd0c01fb@@Base-0x34d0>
   1093e:	movaps XMMWORD PTR [rip+0xec0b],xmm0        # 1f550 <dlopen@plt+0x2f40>
   10945:	movsd  xmm0,QWORD PTR [rip+0xec13]        # 1f560 <dlopen@plt+0x2f50>
   1094d:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff64dc]        # 6e30 <decrypt.cb877afcdd0c01fb@@Base-0x3aa0>
   10954:	movlps QWORD PTR [rip+0xec05],xmm0        # 1f560 <dlopen@plt+0x2f50>
   1095b:	xor    BYTE PTR [rip+0xec06],0x63        # 1f568 <dlopen@plt+0x2f58>
   10962:	xor    BYTE PTR [rip+0xec00],0x63        # 1f569 <dlopen@plt+0x2f59>
   10969:	xor    BYTE PTR [rip+0xebfa],0x63        # 1f56a <dlopen@plt+0x2f5a>
   10970:	xor    BYTE PTR [rip+0xebf4],0x63        # 1f56b <dlopen@plt+0x2f5b>
   10977:	xor    BYTE PTR [rip+0xebee],0x63        # 1f56c <dlopen@plt+0x2f5c>
   1097e:	xor    BYTE PTR [rip+0xebe8],0x63        # 1f56d <dlopen@plt+0x2f5d>
   10985:	xor    BYTE PTR [rip+0xebe2],0x63        # 1f56e <dlopen@plt+0x2f5e>
   1098c:	ret
   1098d:	int3
   1098e:	int3
   1098f:	int3

0000000000010990 <decrypt.2878fb92b700785a@@Base>:
   10990:	movaps xmm0,XMMWORD PTR [rip+0xeb99]        # 1f530 <dlopen@plt+0x2f20>
   10997:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff68d2]        # 7270 <decrypt.cb877afcdd0c01fb@@Base-0x3660>
   1099e:	movaps XMMWORD PTR [rip+0xeb8b],xmm0        # 1f530 <dlopen@plt+0x2f20>
   109a5:	movsd  xmm0,QWORD PTR [rip+0xeb93]        # 1f540 <dlopen@plt+0x2f30>
   109ad:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff630c]        # 6cc0 <decrypt.cb877afcdd0c01fb@@Base-0x3c10>
   109b4:	movlps QWORD PTR [rip+0xeb85],xmm0        # 1f540 <dlopen@plt+0x2f30>
   109bb:	xor    BYTE PTR [rip+0xeb86],0x4d        # 1f548 <dlopen@plt+0x2f38>
   109c2:	xor    BYTE PTR [rip+0xeb80],0x4d        # 1f549 <dlopen@plt+0x2f39>
   109c9:	xor    BYTE PTR [rip+0xeb7a],0x4d        # 1f54a <dlopen@plt+0x2f3a>
   109d0:	xor    BYTE PTR [rip+0xeb74],0x4d        # 1f54b <dlopen@plt+0x2f3b>
   109d7:	xor    BYTE PTR [rip+0xeb6e],0x4d        # 1f54c <dlopen@plt+0x2f3c>
   109de:	xor    BYTE PTR [rip+0xeb68],0x4d        # 1f54d <dlopen@plt+0x2f3d>
   109e5:	ret
   109e6:	int3
   109e7:	int3
   109e8:	int3
   109e9:	int3
   109ea:	int3
   109eb:	int3
   109ec:	int3
   109ed:	int3
   109ee:	int3
   109ef:	int3

00000000000109f0 <decrypt.4de58948cc90169c@@Base>:
   109f0:	movaps xmm0,XMMWORD PTR [rip+0xeb19]        # 1f510 <dlopen@plt+0x2f00>
   109f7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff66b2]        # 70b0 <decrypt.cb877afcdd0c01fb@@Base-0x3820>
   109fe:	movaps XMMWORD PTR [rip+0xeb0b],xmm0        # 1f510 <dlopen@plt+0x2f00>
   10a05:	xor    BYTE PTR [rip+0xeb14],0xda        # 1f520 <dlopen@plt+0x2f10>
   10a0c:	xor    BYTE PTR [rip+0xeb0e],0xda        # 1f521 <dlopen@plt+0x2f11>
   10a13:	xor    BYTE PTR [rip+0xeb08],0xda        # 1f522 <dlopen@plt+0x2f12>
   10a1a:	xor    BYTE PTR [rip+0xeb02],0xda        # 1f523 <dlopen@plt+0x2f13>
   10a21:	xor    BYTE PTR [rip+0xeafc],0xda        # 1f524 <dlopen@plt+0x2f14>
   10a28:	xor    BYTE PTR [rip+0xeaf6],0xda        # 1f525 <dlopen@plt+0x2f15>
   10a2f:	xor    BYTE PTR [rip+0xeaf0],0xda        # 1f526 <dlopen@plt+0x2f16>
   10a36:	xor    BYTE PTR [rip+0xeaea],0xda        # 1f527 <dlopen@plt+0x2f17>
   10a3d:	xor    BYTE PTR [rip+0xeae4],0xda        # 1f528 <dlopen@plt+0x2f18>
   10a44:	xor    BYTE PTR [rip+0xeade],0xda        # 1f529 <dlopen@plt+0x2f19>
   10a4b:	xor    BYTE PTR [rip+0xead8],0xda        # 1f52a <dlopen@plt+0x2f1a>
   10a52:	xor    BYTE PTR [rip+0xead2],0xda        # 1f52b <dlopen@plt+0x2f1b>
   10a59:	xor    BYTE PTR [rip+0xeacc],0xda        # 1f52c <dlopen@plt+0x2f1c>
   10a60:	ret
   10a61:	int3
   10a62:	int3
   10a63:	int3
   10a64:	int3
   10a65:	int3
   10a66:	int3
   10a67:	int3
   10a68:	int3
   10a69:	int3
   10a6a:	int3
   10a6b:	int3
   10a6c:	int3
   10a6d:	int3
   10a6e:	int3
   10a6f:	int3

0000000000010a70 <decrypt.160077146506583a@@Base>:
   10a70:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff6619]        # 7090 <decrypt.cb877afcdd0c01fb@@Base-0x3840>
   10a77:	movaps xmm1,XMMWORD PTR [rip+0xea62]        # 1f4e0 <dlopen@plt+0x2ed0>
   10a7e:	xorps  xmm1,xmm0
   10a81:	movaps XMMWORD PTR [rip+0xea58],xmm1        # 1f4e0 <dlopen@plt+0x2ed0>
   10a88:	xorps  xmm0,XMMWORD PTR [rip+0xea61]        # 1f4f0 <dlopen@plt+0x2ee0>
   10a8f:	movaps XMMWORD PTR [rip+0xea5a],xmm0        # 1f4f0 <dlopen@plt+0x2ee0>
   10a96:	xor    BYTE PTR [rip+0xea63],0x9        # 1f500 <dlopen@plt+0x2ef0>
   10a9d:	ret
   10a9e:	int3
   10a9f:	int3

0000000000010aa0 <decrypt.4760d91ccca9e207@@Base>:
   10aa0:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff68a9]        # 7350 <decrypt.cb877afcdd0c01fb@@Base-0x3580>
   10aa7:	movaps xmm1,XMMWORD PTR [rip+0xea12]        # 1f4c0 <dlopen@plt+0x2eb0>
   10aae:	xorps  xmm1,xmm0
   10ab1:	movaps XMMWORD PTR [rip+0xea08],xmm1        # 1f4c0 <dlopen@plt+0x2eb0>
   10ab8:	xorps  xmm0,XMMWORD PTR [rip+0xea11]        # 1f4d0 <dlopen@plt+0x2ec0>
   10abf:	movaps XMMWORD PTR [rip+0xea0a],xmm0        # 1f4d0 <dlopen@plt+0x2ec0>
   10ac6:	ret
   10ac7:	int3
   10ac8:	int3
   10ac9:	int3
   10aca:	int3
   10acb:	int3
   10acc:	int3
   10acd:	int3
   10ace:	int3
   10acf:	int3

0000000000010ad0 <decrypt.b64a114df3bd13c6@@Base>:
   10ad0:	movaps xmm0,XMMWORD PTR [rip+0xee39]        # 1f910 <dlopen@plt+0x3300>
   10ad7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff60f2]        # 6bd0 <decrypt.cb877afcdd0c01fb@@Base-0x3d00>
   10ade:	movaps XMMWORD PTR [rip+0xee2b],xmm0        # 1f910 <dlopen@plt+0x3300>
   10ae5:	xor    BYTE PTR [rip+0xee34],0x62        # 1f920 <dlopen@plt+0x3310>
   10aec:	xor    BYTE PTR [rip+0xee2e],0x62        # 1f921 <dlopen@plt+0x3311>
   10af3:	xor    BYTE PTR [rip+0xee28],0x62        # 1f922 <dlopen@plt+0x3312>
   10afa:	xor    BYTE PTR [rip+0xee22],0x62        # 1f923 <dlopen@plt+0x3313>
   10b01:	xor    BYTE PTR [rip+0xee1c],0x62        # 1f924 <dlopen@plt+0x3314>
   10b08:	xor    BYTE PTR [rip+0xee16],0x62        # 1f925 <dlopen@plt+0x3315>
   10b0f:	ret

0000000000010b10 <decrypt.7dc506b887024030@@Base>:
   10b10:	movaps xmm0,XMMWORD PTR [rip+0xedd9]        # 1f8f0 <dlopen@plt+0x32e0>
   10b17:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6692]        # 71b0 <decrypt.cb877afcdd0c01fb@@Base-0x3720>
   10b1e:	movaps XMMWORD PTR [rip+0xedcb],xmm0        # 1f8f0 <dlopen@plt+0x32e0>
   10b25:	xor    BYTE PTR [rip+0xedd4],0x32        # 1f900 <dlopen@plt+0x32f0>
   10b2c:	xor    BYTE PTR [rip+0xedce],0x32        # 1f901 <dlopen@plt+0x32f1>
   10b33:	xor    BYTE PTR [rip+0xedc8],0x32        # 1f902 <dlopen@plt+0x32f2>
   10b3a:	xor    BYTE PTR [rip+0xedc2],0x32        # 1f903 <dlopen@plt+0x32f3>
   10b41:	xor    BYTE PTR [rip+0xedbc],0x32        # 1f904 <dlopen@plt+0x32f4>
   10b48:	xor    BYTE PTR [rip+0xedb6],0x32        # 1f905 <dlopen@plt+0x32f5>
   10b4f:	xor    BYTE PTR [rip+0xedb0],0x32        # 1f906 <dlopen@plt+0x32f6>
   10b56:	xor    BYTE PTR [rip+0xedaa],0x32        # 1f907 <dlopen@plt+0x32f7>
   10b5d:	ret
   10b5e:	int3
   10b5f:	int3

0000000000010b60 <decrypt.5bd490f8a58ec27c@@Base>:
   10b60:	movaps xmm0,XMMWORD PTR [rip+0xed69]        # 1f8d0 <dlopen@plt+0x32c0>
   10b67:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6442]        # 6fb0 <decrypt.cb877afcdd0c01fb@@Base-0x3920>
   10b6e:	movaps XMMWORD PTR [rip+0xed5b],xmm0        # 1f8d0 <dlopen@plt+0x32c0>
   10b75:	xor    BYTE PTR [rip+0xed64],0x66        # 1f8e0 <dlopen@plt+0x32d0>
   10b7c:	xor    BYTE PTR [rip+0xed5e],0x66        # 1f8e1 <dlopen@plt+0x32d1>
   10b83:	xor    BYTE PTR [rip+0xed58],0x66        # 1f8e2 <dlopen@plt+0x32d2>
   10b8a:	xor    BYTE PTR [rip+0xed52],0x66        # 1f8e3 <dlopen@plt+0x32d3>
   10b91:	xor    BYTE PTR [rip+0xed4c],0x66        # 1f8e4 <dlopen@plt+0x32d4>
   10b98:	xor    BYTE PTR [rip+0xed46],0x66        # 1f8e5 <dlopen@plt+0x32d5>
   10b9f:	xor    BYTE PTR [rip+0xed40],0x66        # 1f8e6 <dlopen@plt+0x32d6>
   10ba6:	xor    BYTE PTR [rip+0xed3a],0x66        # 1f8e7 <dlopen@plt+0x32d7>
   10bad:	xor    BYTE PTR [rip+0xed34],0x66        # 1f8e8 <dlopen@plt+0x32d8>
   10bb4:	xor    BYTE PTR [rip+0xed2e],0x66        # 1f8e9 <dlopen@plt+0x32d9>
   10bbb:	xor    BYTE PTR [rip+0xed28],0x66        # 1f8ea <dlopen@plt+0x32da>
   10bc2:	ret
   10bc3:	int3
   10bc4:	int3
   10bc5:	int3
   10bc6:	int3
   10bc7:	int3
   10bc8:	int3
   10bc9:	int3
   10bca:	int3
   10bcb:	int3
   10bcc:	int3
   10bcd:	int3
   10bce:	int3
   10bcf:	int3

0000000000010bd0 <decrypt.53752602f485007@@Base>:
   10bd0:	movaps xmm0,XMMWORD PTR [rip+0xecd9]        # 1f8b0 <dlopen@plt+0x32a0>
   10bd7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6122]        # 6d00 <decrypt.cb877afcdd0c01fb@@Base-0x3bd0>
   10bde:	movaps XMMWORD PTR [rip+0xeccb],xmm0        # 1f8b0 <dlopen@plt+0x32a0>
   10be5:	xor    BYTE PTR [rip+0xecd4],0x3e        # 1f8c0 <dlopen@plt+0x32b0>
   10bec:	xor    BYTE PTR [rip+0xecce],0x3e        # 1f8c1 <dlopen@plt+0x32b1>
   10bf3:	xor    BYTE PTR [rip+0xecc8],0x3e        # 1f8c2 <dlopen@plt+0x32b2>
   10bfa:	xor    BYTE PTR [rip+0xecc2],0x3e        # 1f8c3 <dlopen@plt+0x32b3>
   10c01:	xor    BYTE PTR [rip+0xecbc],0x3e        # 1f8c4 <dlopen@plt+0x32b4>
   10c08:	xor    BYTE PTR [rip+0xecb6],0x3e        # 1f8c5 <dlopen@plt+0x32b5>
   10c0f:	xor    BYTE PTR [rip+0xecb0],0x3e        # 1f8c6 <dlopen@plt+0x32b6>
   10c16:	xor    BYTE PTR [rip+0xecaa],0x3e        # 1f8c7 <dlopen@plt+0x32b7>
   10c1d:	xor    BYTE PTR [rip+0xeca4],0x3e        # 1f8c8 <dlopen@plt+0x32b8>
   10c24:	xor    BYTE PTR [rip+0xec9e],0x3e        # 1f8c9 <dlopen@plt+0x32b9>
   10c2b:	xor    BYTE PTR [rip+0xec98],0x3e        # 1f8ca <dlopen@plt+0x32ba>
   10c32:	xor    BYTE PTR [rip+0xec92],0x3e        # 1f8cb <dlopen@plt+0x32bb>
   10c39:	ret
   10c3a:	int3
   10c3b:	int3
   10c3c:	int3
   10c3d:	int3
   10c3e:	int3
   10c3f:	int3

0000000000010c40 <decrypt.5b7d1616b32af5b7@@Base>:
   10c40:	movaps xmm0,XMMWORD PTR [rip+0xec49]        # 1f890 <dlopen@plt+0x3280>
   10c47:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff5f92]        # 6be0 <decrypt.cb877afcdd0c01fb@@Base-0x3cf0>
   10c4e:	movaps XMMWORD PTR [rip+0xec3b],xmm0        # 1f890 <dlopen@plt+0x3280>
   10c55:	xor    BYTE PTR [rip+0xec44],0x40        # 1f8a0 <dlopen@plt+0x3290>
   10c5c:	xor    BYTE PTR [rip+0xec3e],0x40        # 1f8a1 <dlopen@plt+0x3291>
   10c63:	xor    BYTE PTR [rip+0xec38],0x40        # 1f8a2 <dlopen@plt+0x3292>
   10c6a:	xor    BYTE PTR [rip+0xec32],0x40        # 1f8a3 <dlopen@plt+0x3293>
   10c71:	xor    BYTE PTR [rip+0xec2c],0x40        # 1f8a4 <dlopen@plt+0x3294>
   10c78:	xor    BYTE PTR [rip+0xec26],0x40        # 1f8a5 <dlopen@plt+0x3295>
   10c7f:	xor    BYTE PTR [rip+0xec20],0x40        # 1f8a6 <dlopen@plt+0x3296>
   10c86:	xor    BYTE PTR [rip+0xec1a],0x40        # 1f8a7 <dlopen@plt+0x3297>
   10c8d:	xor    BYTE PTR [rip+0xec14],0x40        # 1f8a8 <dlopen@plt+0x3298>
   10c94:	ret
   10c95:	int3
   10c96:	int3
   10c97:	int3
   10c98:	int3
   10c99:	int3
   10c9a:	int3
   10c9b:	int3
   10c9c:	int3
   10c9d:	int3
   10c9e:	int3
   10c9f:	int3

0000000000010ca0 <decrypt.1f0bb1befa172f65@@Base>:
   10ca0:	movaps xmm0,XMMWORD PTR [rip+0xebc9]        # 1f870 <dlopen@plt+0x3260>
   10ca7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6722]        # 73d0 <decrypt.cb877afcdd0c01fb@@Base-0x3500>
   10cae:	movaps XMMWORD PTR [rip+0xebbb],xmm0        # 1f870 <dlopen@plt+0x3260>
   10cb5:	xor    BYTE PTR [rip+0xebc4],0x94        # 1f880 <dlopen@plt+0x3270>
   10cbc:	xor    BYTE PTR [rip+0xebbe],0x94        # 1f881 <dlopen@plt+0x3271>
   10cc3:	xor    BYTE PTR [rip+0xebb8],0x94        # 1f882 <dlopen@plt+0x3272>
   10cca:	xor    BYTE PTR [rip+0xebb2],0x94        # 1f883 <dlopen@plt+0x3273>
   10cd1:	xor    BYTE PTR [rip+0xebac],0x94        # 1f884 <dlopen@plt+0x3274>
   10cd8:	xor    BYTE PTR [rip+0xeba6],0x94        # 1f885 <dlopen@plt+0x3275>
   10cdf:	ret

0000000000010ce0 <decrypt.aa83f55f5b9c0464@@Base>:
   10ce0:	movaps xmm0,XMMWORD PTR [rip+0xeb69]        # 1f850 <dlopen@plt+0x3240>
   10ce7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff5f62]        # 6c50 <decrypt.cb877afcdd0c01fb@@Base-0x3c80>
   10cee:	movaps XMMWORD PTR [rip+0xeb5b],xmm0        # 1f850 <dlopen@plt+0x3240>
   10cf5:	xor    BYTE PTR [rip+0xeb64],0x65        # 1f860 <dlopen@plt+0x3250>
   10cfc:	xor    BYTE PTR [rip+0xeb5e],0x65        # 1f861 <dlopen@plt+0x3251>
   10d03:	xor    BYTE PTR [rip+0xeb58],0x65        # 1f862 <dlopen@plt+0x3252>
   10d0a:	xor    BYTE PTR [rip+0xeb52],0x65        # 1f863 <dlopen@plt+0x3253>
   10d11:	xor    BYTE PTR [rip+0xeb4c],0x65        # 1f864 <dlopen@plt+0x3254>
   10d18:	ret
   10d19:	int3
   10d1a:	int3
   10d1b:	int3
   10d1c:	int3
   10d1d:	int3
   10d1e:	int3
   10d1f:	int3

0000000000010d20 <decrypt.7124bf68bcd11528@@Base>:
   10d20:	movaps xmm0,XMMWORD PTR [rip+0xeb09]        # 1f830 <dlopen@plt+0x3220>
   10d27:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff6012]        # 6d40 <decrypt.cb877afcdd0c01fb@@Base-0x3b90>
   10d2e:	movaps XMMWORD PTR [rip+0xeafb],xmm0        # 1f830 <dlopen@plt+0x3220>
   10d35:	xor    BYTE PTR [rip+0xeb04],0xc2        # 1f840 <dlopen@plt+0x3230>
   10d3c:	xor    BYTE PTR [rip+0xeafe],0xc2        # 1f841 <dlopen@plt+0x3231>
   10d43:	xor    BYTE PTR [rip+0xeaf8],0xc2        # 1f842 <dlopen@plt+0x3232>
   10d4a:	xor    BYTE PTR [rip+0xeaf2],0xc2        # 1f843 <dlopen@plt+0x3233>
   10d51:	xor    BYTE PTR [rip+0xeaec],0xc2        # 1f844 <dlopen@plt+0x3234>
   10d58:	xor    BYTE PTR [rip+0xeae6],0xc2        # 1f845 <dlopen@plt+0x3235>
   10d5f:	xor    BYTE PTR [rip+0xeae0],0xc2        # 1f846 <dlopen@plt+0x3236>
   10d66:	xor    BYTE PTR [rip+0xeada],0xc2        # 1f847 <dlopen@plt+0x3237>
   10d6d:	xor    BYTE PTR [rip+0xead4],0xc2        # 1f848 <dlopen@plt+0x3238>
   10d74:	xor    BYTE PTR [rip+0xeace],0xc2        # 1f849 <dlopen@plt+0x3239>
   10d7b:	ret
   10d7c:	int3
   10d7d:	int3
   10d7e:	int3
   10d7f:	int3

0000000000010d80 <decrypt.4d6290f73887a889@@Base>:
   10d80:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff65a9]        # 7330 <decrypt.cb877afcdd0c01fb@@Base-0x35a0>
   10d87:	movaps xmm1,XMMWORD PTR [rip+0xea72]        # 1f800 <dlopen@plt+0x31f0>
   10d8e:	xorps  xmm1,xmm0
   10d91:	movaps XMMWORD PTR [rip+0xea68],xmm1        # 1f800 <dlopen@plt+0x31f0>
   10d98:	xorps  xmm0,XMMWORD PTR [rip+0xea71]        # 1f810 <dlopen@plt+0x3200>
   10d9f:	movaps XMMWORD PTR [rip+0xea6a],xmm0        # 1f810 <dlopen@plt+0x3200>
   10da6:	xor    BYTE PTR [rip+0xea73],0x41        # 1f820 <dlopen@plt+0x3210>
   10dad:	xor    BYTE PTR [rip+0xea6d],0x41        # 1f821 <dlopen@plt+0x3211>
   10db4:	xor    BYTE PTR [rip+0xea67],0x41        # 1f822 <dlopen@plt+0x3212>
   10dbb:	xor    BYTE PTR [rip+0xea61],0x41        # 1f823 <dlopen@plt+0x3213>
   10dc2:	xor    BYTE PTR [rip+0xea5b],0x41        # 1f824 <dlopen@plt+0x3214>
   10dc9:	ret
   10dca:	int3
   10dcb:	int3
   10dcc:	int3
   10dcd:	int3
   10dce:	int3
   10dcf:	int3

0000000000010dd0 <decrypt.6c4a84b2b39d9fd6@@Base>:
   10dd0:	xor    BYTE PTR [rip+0xea1f],0x70        # 1f7f6 <dlopen@plt+0x31e6>
   10dd7:	xor    BYTE PTR [rip+0xea19],0x70        # 1f7f7 <dlopen@plt+0x31e7>
   10dde:	xor    BYTE PTR [rip+0xea13],0x70        # 1f7f8 <dlopen@plt+0x31e8>
   10de5:	xor    BYTE PTR [rip+0xea0d],0x70        # 1f7f9 <dlopen@plt+0x31e9>
   10dec:	xor    BYTE PTR [rip+0xea07],0x70        # 1f7fa <dlopen@plt+0x31ea>
   10df3:	xor    BYTE PTR [rip+0xea01],0x70        # 1f7fb <dlopen@plt+0x31eb>
   10dfa:	xor    BYTE PTR [rip+0xe9fb],0x70        # 1f7fc <dlopen@plt+0x31ec>
   10e01:	xor    BYTE PTR [rip+0xe9f5],0x70        # 1f7fd <dlopen@plt+0x31ed>
   10e08:	xor    BYTE PTR [rip+0xe9ef],0x70        # 1f7fe <dlopen@plt+0x31ee>
   10e0f:	xor    BYTE PTR [rip+0xe9e9],0x70        # 1f7ff <dlopen@plt+0x31ef>
   10e16:	ret
   10e17:	int3
   10e18:	int3
   10e19:	int3
   10e1a:	int3
   10e1b:	int3
   10e1c:	int3
   10e1d:	int3
   10e1e:	int3
   10e1f:	int3

0000000000010e20 <decrypt.12b64ca70489f9e2@@Base>:
   10e20:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff5dd9]        # 6c00 <decrypt.cb877afcdd0c01fb@@Base-0x3cd0>
   10e27:	movaps xmm1,XMMWORD PTR [rip+0xe9a2]        # 1f7d0 <dlopen@plt+0x31c0>
   10e2e:	xorps  xmm1,xmm0
   10e31:	movaps XMMWORD PTR [rip+0xe998],xmm1        # 1f7d0 <dlopen@plt+0x31c0>
   10e38:	xorps  xmm0,XMMWORD PTR [rip+0xe9a1]        # 1f7e0 <dlopen@plt+0x31d0>
   10e3f:	movaps XMMWORD PTR [rip+0xe99a],xmm0        # 1f7e0 <dlopen@plt+0x31d0>
   10e46:	xor    BYTE PTR [rip+0xe9a3],0xf6        # 1f7f0 <dlopen@plt+0x31e0>
   10e4d:	xor    BYTE PTR [rip+0xe99d],0xf6        # 1f7f1 <dlopen@plt+0x31e1>
   10e54:	xor    BYTE PTR [rip+0xe997],0xf6        # 1f7f2 <dlopen@plt+0x31e2>
   10e5b:	xor    BYTE PTR [rip+0xe991],0xf6        # 1f7f3 <dlopen@plt+0x31e3>
   10e62:	xor    BYTE PTR [rip+0xe98b],0xf6        # 1f7f4 <dlopen@plt+0x31e4>
   10e69:	xor    BYTE PTR [rip+0xe985],0xf6        # 1f7f5 <dlopen@plt+0x31e5>
   10e70:	ret
   10e71:	int3
   10e72:	int3
   10e73:	int3
   10e74:	int3
   10e75:	int3
   10e76:	int3
   10e77:	int3
   10e78:	int3
   10e79:	int3
   10e7a:	int3
   10e7b:	int3
   10e7c:	int3
   10e7d:	int3
   10e7e:	int3
   10e7f:	int3

0000000000010e80 <decrypt.a953215b487ab0ea@@Base>:
   10e80:	xor    BYTE PTR [rip+0xe939],0x79        # 1f7c0 <dlopen@plt+0x31b0>
   10e87:	xor    BYTE PTR [rip+0xe933],0x79        # 1f7c1 <dlopen@plt+0x31b1>
   10e8e:	xor    BYTE PTR [rip+0xe92d],0x79        # 1f7c2 <dlopen@plt+0x31b2>
   10e95:	xor    BYTE PTR [rip+0xe927],0x79        # 1f7c3 <dlopen@plt+0x31b3>
   10e9c:	xor    BYTE PTR [rip+0xe921],0x79        # 1f7c4 <dlopen@plt+0x31b4>
   10ea3:	xor    BYTE PTR [rip+0xe91b],0x79        # 1f7c5 <dlopen@plt+0x31b5>
   10eaa:	xor    BYTE PTR [rip+0xe915],0x79        # 1f7c6 <dlopen@plt+0x31b6>
   10eb1:	ret
   10eb2:	int3
   10eb3:	int3
   10eb4:	int3
   10eb5:	int3
   10eb6:	int3
   10eb7:	int3
   10eb8:	int3
   10eb9:	int3
   10eba:	int3
   10ebb:	int3
   10ebc:	int3
   10ebd:	int3
   10ebe:	int3
   10ebf:	int3

0000000000010ec0 <decrypt.446ed707a188be21@@Base>:
   10ec0:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff62e9]        # 71b0 <decrypt.cb877afcdd0c01fb@@Base-0x3720>
   10ec7:	movaps xmm1,XMMWORD PTR [rip+0xe8c2]        # 1f790 <dlopen@plt+0x3180>
   10ece:	xorps  xmm1,xmm0
   10ed1:	movaps XMMWORD PTR [rip+0xe8b8],xmm1        # 1f790 <dlopen@plt+0x3180>
   10ed8:	movaps xmm1,XMMWORD PTR [rip+0xe8c1]        # 1f7a0 <dlopen@plt+0x3190>
   10edf:	xorps  xmm1,xmm0
   10ee2:	movaps XMMWORD PTR [rip+0xe8b7],xmm1        # 1f7a0 <dlopen@plt+0x3190>
   10ee9:	xorps  xmm0,XMMWORD PTR [rip+0xe8c0]        # 1f7b0 <dlopen@plt+0x31a0>
   10ef0:	movaps XMMWORD PTR [rip+0xe8b9],xmm0        # 1f7b0 <dlopen@plt+0x31a0>
   10ef7:	ret
   10ef8:	int3
   10ef9:	int3
   10efa:	int3
   10efb:	int3
   10efc:	int3
   10efd:	int3
   10efe:	int3
   10eff:	int3

0000000000010f00 <decrypt.a00f42a5cc1f89fd@@Base>:
   10f00:	movaps xmm0,XMMWORD PTR [rip+0xe869]        # 1f770 <dlopen@plt+0x3160>
   10f07:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff5ef2]        # 6e00 <decrypt.cb877afcdd0c01fb@@Base-0x3ad0>
   10f0e:	movaps XMMWORD PTR [rip+0xe85b],xmm0        # 1f770 <dlopen@plt+0x3160>
   10f15:	xor    BYTE PTR [rip+0xe864],0x9b        # 1f780 <dlopen@plt+0x3170>
   10f1c:	xor    BYTE PTR [rip+0xe85e],0x9b        # 1f781 <dlopen@plt+0x3171>
   10f23:	xor    BYTE PTR [rip+0xe858],0x9b        # 1f782 <dlopen@plt+0x3172>
   10f2a:	xor    BYTE PTR [rip+0xe852],0x9b        # 1f783 <dlopen@plt+0x3173>
   10f31:	xor    BYTE PTR [rip+0xe84c],0x9b        # 1f784 <dlopen@plt+0x3174>
   10f38:	xor    BYTE PTR [rip+0xe846],0x9b        # 1f785 <dlopen@plt+0x3175>
   10f3f:	xor    BYTE PTR [rip+0xe840],0x9b        # 1f786 <dlopen@plt+0x3176>
   10f46:	xor    BYTE PTR [rip+0xe83a],0x9b        # 1f787 <dlopen@plt+0x3177>
   10f4d:	xor    BYTE PTR [rip+0xe834],0x9b        # 1f788 <dlopen@plt+0x3178>
   10f54:	xor    BYTE PTR [rip+0xe82e],0x9b        # 1f789 <dlopen@plt+0x3179>
   10f5b:	xor    BYTE PTR [rip+0xe828],0x9b        # 1f78a <dlopen@plt+0x317a>
   10f62:	xor    BYTE PTR [rip+0xe822],0x9b        # 1f78b <dlopen@plt+0x317b>
   10f69:	xor    BYTE PTR [rip+0xe81c],0x9b        # 1f78c <dlopen@plt+0x317c>
   10f70:	ret
   10f71:	int3
   10f72:	int3
   10f73:	int3
   10f74:	int3
   10f75:	int3
   10f76:	int3
   10f77:	int3
   10f78:	int3
   10f79:	int3
   10f7a:	int3
   10f7b:	int3
   10f7c:	int3
   10f7d:	int3
   10f7e:	int3
   10f7f:	int3

0000000000010f80 <decrypt.9b9a9e2b0a436510@@Base>:
   10f80:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff6359]        # 72e0 <decrypt.cb877afcdd0c01fb@@Base-0x35f0>
   10f87:	movaps xmm1,XMMWORD PTR [rip+0xe782]        # 1f710 <dlopen@plt+0x3100>
   10f8e:	xorps  xmm1,xmm0
   10f91:	movaps XMMWORD PTR [rip+0xe778],xmm1        # 1f710 <dlopen@plt+0x3100>
   10f98:	movaps xmm1,XMMWORD PTR [rip+0xe781]        # 1f720 <dlopen@plt+0x3110>
   10f9f:	xorps  xmm1,xmm0
   10fa2:	movaps XMMWORD PTR [rip+0xe777],xmm1        # 1f720 <dlopen@plt+0x3110>
   10fa9:	movaps xmm1,XMMWORD PTR [rip+0xe780]        # 1f730 <dlopen@plt+0x3120>
   10fb0:	xorps  xmm1,xmm0
   10fb3:	movaps XMMWORD PTR [rip+0xe776],xmm1        # 1f730 <dlopen@plt+0x3120>
   10fba:	movaps xmm1,XMMWORD PTR [rip+0xe77f]        # 1f740 <dlopen@plt+0x3130>
   10fc1:	xorps  xmm1,xmm0
   10fc4:	movaps XMMWORD PTR [rip+0xe775],xmm1        # 1f740 <dlopen@plt+0x3130>
   10fcb:	xorps  xmm0,XMMWORD PTR [rip+0xe77e]        # 1f750 <dlopen@plt+0x3140>
   10fd2:	movaps XMMWORD PTR [rip+0xe777],xmm0        # 1f750 <dlopen@plt+0x3140>
   10fd9:	xor    BYTE PTR [rip+0xe780],0x5e        # 1f760 <dlopen@plt+0x3150>
   10fe0:	ret
   10fe1:	int3
   10fe2:	int3
   10fe3:	int3
   10fe4:	int3
   10fe5:	int3
   10fe6:	int3
   10fe7:	int3
   10fe8:	int3
   10fe9:	int3
   10fea:	int3
   10feb:	int3
   10fec:	int3
   10fed:	int3
   10fee:	int3
   10fef:	int3
   10ff0:	push   rbp
   10ff1:	push   r15
   10ff3:	push   r14
   10ff5:	push   r13
   10ff7:	push   r12
   10ff9:	push   rbx
   10ffa:	sub    rsp,0x58
   10ffe:	mov    rbx,rsi
   11001:	mov    r14,rdi
   11004:	call   fc60 <decrypt.eddbfcd82892c844@@Base+0x80>
   11009:	cmp    eax,0x19
   1100c:	setg   BYTE PTR [rsp+0x15]
   11011:	lea    rax,[r14+0x38]
   11015:	mov    QWORD PTR [rsp+0x48],rax
   1101a:	mov    eax,0xb262f4b0
   1101f:	nop
   11020:	cmp    eax,0x14e898ca
   11025:	jg     11050 <decrypt.9b9a9e2b0a436510@@Base+0xd0>
   11027:	cmp    eax,0x86c3f7a0
   1102c:	je     119c5 <decrypt.9b9a9e2b0a436510@@Base+0xa45>
   11032:	cmp    eax,0xb262f4b0
   11037:	jne    11020 <decrypt.9b9a9e2b0a436510@@Base+0xa0>
   11039:	cmp    BYTE PTR [rsp+0x15],0x0
   1103e:	mov    eax,0x3f15f37a
   11043:	mov    ecx,0x14e898cb
   11048:	cmovne eax,ecx
   1104b:	jmp    11020 <decrypt.9b9a9e2b0a436510@@Base+0xa0>
   1104d:	nop    DWORD PTR [rax]
   11050:	cmp    eax,0x14e898cb
   11055:	je     114ec <decrypt.9b9a9e2b0a436510@@Base+0x56c>
   1105b:	cmp    eax,0x3f15f37a
   11060:	jne    11020 <decrypt.9b9a9e2b0a436510@@Base+0xa0>
   11062:	mov    r15,QWORD PTR [r14+0x18]
   11066:	mov    QWORD PTR [rsp+0x28],r14
   1106b:	mov    rax,QWORD PTR [rsp+0x28]
   11070:	cmp    QWORD PTR [rax],0x0
   11074:	setne  BYTE PTR [rsp+0x16]
   11079:	mov    eax,0xc580c6b6
   1107e:	xchg   ax,ax
   11080:	cmp    eax,0x26b15a15
   11085:	jg     110b0 <decrypt.9b9a9e2b0a436510@@Base+0x130>
   11087:	cmp    eax,0xc580c6b6
   1108c:	je     114b8 <decrypt.9b9a9e2b0a436510@@Base+0x538>
   11092:	cmp    eax,0xc62dcd62
   11097:	je     114e2 <decrypt.9b9a9e2b0a436510@@Base+0x562>
   1109d:	cmp    eax,0x1678aa73
   110a2:	jne    11080 <decrypt.9b9a9e2b0a436510@@Base+0x100>
   110a4:	jmp    1171d <decrypt.9b9a9e2b0a436510@@Base+0x79d>
   110a9:	nop    DWORD PTR [rax+0x0]
   110b0:	cmp    eax,0x26b15a16
   110b5:	je     114cf <decrypt.9b9a9e2b0a436510@@Base+0x54f>
   110bb:	cmp    eax,0x622a4be8
   110c0:	je     114d9 <decrypt.9b9a9e2b0a436510@@Base+0x559>
   110c6:	cmp    eax,0x6f83c3cc
   110cb:	jne    11080 <decrypt.9b9a9e2b0a436510@@Base+0x100>
   110cd:	mov    rax,QWORD PTR [rsp+0x28]
   110d2:	mov    QWORD PTR [rsp+0x50],rax
   110d7:	mov    QWORD PTR [rsp+0x30],rax
   110dc:	mov    rax,QWORD PTR [rsp+0x30]
   110e1:	cmp    QWORD PTR [rax],0x0
   110e5:	setne  BYTE PTR [rsp+0x17]
   110ea:	mov    eax,0xfec2e77e
   110ef:	jmp    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   110f1:	mov    eax,0x12416373
   110f6:	mov    ebp,DWORD PTR [rsp+0x20]
   110fa:	nop    WORD PTR [rax+rax*1+0x0]
   11100:	cmp    eax,0x307a3dd
   11105:	jle    11170 <decrypt.9b9a9e2b0a436510@@Base+0x1f0>
   11107:	cmp    eax,0x3d21af3f
   1110c:	jle    111a0 <decrypt.9b9a9e2b0a436510@@Base+0x220>
   11112:	cmp    eax,0x3d21af40
   11117:	je     111ed <decrypt.9b9a9e2b0a436510@@Base+0x26d>
   1111d:	cmp    eax,0x7eb4218d
   11122:	jne    1148f <decrypt.9b9a9e2b0a436510@@Base+0x50f>
   11128:	mov    edi,DWORD PTR [rsp+0x20]
   1112c:	call   1c370 <close@plt>
   11131:	call   1c350 <__errno@plt>
   11136:	mov    ebp,DWORD PTR [rax]
   11138:	mov    edi,ebp
   1113a:	call   1c390 <strerror@plt>
   1113f:	mov    edi,0x6
   11144:	lea    rsi,[rip+0xe7c5]        # 1f910 <dlopen@plt+0x3300>
   1114b:	lea    rdx,[rip+0xe73e]        # 1f890 <dlopen@plt+0x3280>
   11152:	mov    ecx,ebp
   11154:	mov    r8,rax
   11157:	xor    eax,eax
   11159:	call   1c180 <__android_log_print@plt>
   1115e:	jmp    1144f <decrypt.9b9a9e2b0a436510@@Base+0x4cf>
   11163:	cs nop WORD PTR [rax+rax*1+0x0]
   1116d:	nop    DWORD PTR [rax]
   11170:	cmp    eax,0xecc9d77a
   11175:	jg     111c0 <decrypt.9b9a9e2b0a436510@@Base+0x240>
   11177:	cmp    eax,0xb4be67ee
   1117c:	je     110f1 <decrypt.9b9a9e2b0a436510@@Base+0x171>
   11182:	cmp    eax,0xbfd4229b
   11187:	jne    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   1118d:	mov    eax,0x68f3f7bf
   11192:	mov    r13d,0xffffffff
   11198:	jmp    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   1119d:	nop    DWORD PTR [rax]
   111a0:	cmp    eax,0x307a3de
   111a5:	je     1121c <decrypt.9b9a9e2b0a436510@@Base+0x29c>
   111a7:	cmp    eax,0x12416373
   111ac:	jne    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   111b2:	mov    eax,0x68f3f7bf
   111b7:	mov    r13d,ebp
   111ba:	jmp    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   111bf:	nop
   111c0:	cmp    eax,0xecc9d77b
   111c5:	je     1141e <decrypt.9b9a9e2b0a436510@@Base+0x49e>
   111cb:	cmp    eax,0xfec2e77e
   111d0:	jne    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   111d6:	cmp    BYTE PTR [rsp+0x17],0x0
   111db:	mov    eax,0xbfd4229b
   111e0:	mov    ecx,0x307a3de
   111e5:	cmovne eax,ecx
   111e8:	jmp    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   111ed:	mov    rax,QWORD PTR [rsp+0x30]
   111f2:	mov    rsi,QWORD PTR [rax]
   111f5:	mov    rax,QWORD PTR [rsp+0x50]
   111fa:	mov    rdx,QWORD PTR [rax+0x8]
   111fe:	mov    edi,DWORD PTR [rsp+0x20]
   11202:	call   102e0 <decrypt.9964d1f98681760d@@Base+0x570>
   11207:	cmp    eax,0xffffffff
   1120a:	mov    eax,0xb4be67ee
   1120f:	mov    ecx,0x7eb4218d
   11214:	cmove  eax,ecx
   11217:	jmp    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   1121c:	mov    rdi,r15
   1121f:	call   1c4f0 <dirname@plt>
   11224:	mov    rdi,rax
   11227:	call   1c1b0 <strdup@plt>
   1122c:	mov    QWORD PTR [rsp+0x18],rax
   11231:	call   1c350 <__errno@plt>
   11236:	mov    QWORD PTR [rsp+0x38],rax
   1123b:	mov    rax,QWORD PTR [rsp+0x38]
   11240:	mov    DWORD PTR [rax],0x0
   11246:	mov    r12,QWORD PTR [rsp+0x18]
   1124b:	jmp    11410 <decrypt.9b9a9e2b0a436510@@Base+0x490>
   11250:	cmp    ecx,0x31c7f8c0
   11256:	jg     11290 <decrypt.9b9a9e2b0a436510@@Base+0x310>
   11258:	cmp    ecx,0x7723762
   1125e:	jg     112e0 <decrypt.9b9a9e2b0a436510@@Base+0x360>
   11264:	cmp    ecx,0xa60e3ef1
   1126a:	je     11335 <decrypt.9b9a9e2b0a436510@@Base+0x3b5>
   11270:	cmp    ecx,0xbd8b7250
   11276:	je     11352 <decrypt.9b9a9e2b0a436510@@Base+0x3d2>
   1127c:	cmp    ecx,0xd1498e2a
   11282:	je     11410 <decrypt.9b9a9e2b0a436510@@Base+0x490>
   11288:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   1128a:	nop    WORD PTR [rax+rax*1+0x0]
   11290:	cmp    ecx,0x56e03aee
   11296:	jg     11313 <decrypt.9b9a9e2b0a436510@@Base+0x393>
   11298:	cmp    ecx,0x31c7f8c1
   1129e:	je     1136f <decrypt.9b9a9e2b0a436510@@Base+0x3ef>
   112a4:	cmp    ecx,0x3ef79f92
   112aa:	je     11396 <decrypt.9b9a9e2b0a436510@@Base+0x416>
   112b0:	cmp    ecx,0x4f4b9b33
   112b6:	jne    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   112b8:	movzx  eax,BYTE PTR [r12]
   112bd:	mov    BYTE PTR [rsp+0x14],al
   112c1:	cmp    BYTE PTR [rsp+0x14],0x0
   112c6:	mov    ecx,0x31c7f8c1
   112cb:	je     11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   112cd:	mov    ecx,0x3ef79f92
   112d2:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   112d7:	nop    WORD PTR [rax+rax*1+0x0]
   112e0:	cmp    ecx,0x7723763
   112e6:	je     113b2 <decrypt.9b9a9e2b0a436510@@Base+0x432>
   112ec:	cmp    ecx,0x16e30d7a
   112f2:	je     113c6 <decrypt.9b9a9e2b0a436510@@Base+0x446>
   112f8:	cmp    ecx,0x1bfa418b
   112fe:	jne    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   11304:	mov    BYTE PTR [r12],0x2f
   11309:	mov    ecx,0xd1498e2a
   1130e:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   11313:	cmp    ecx,0x64f12114
   11319:	je     113f2 <decrypt.9b9a9e2b0a436510@@Base+0x472>
   1131f:	cmp    ecx,0x7309c195
   11325:	jne    113fc <decrypt.9b9a9e2b0a436510@@Base+0x47c>
   1132b:	mov    ecx,0x56e03aef
   11330:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   11335:	mov    rax,QWORD PTR [rsp+0x38]
   1133a:	cmp    DWORD PTR [rax],0x11
   1133d:	mov    ecx,0x7723763
   11342:	je     11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   11348:	mov    ecx,0x7309c195
   1134d:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   11352:	mov    rax,QWORD PTR [rsp+0x38]
   11357:	cmp    DWORD PTR [rax],0x11
   1135a:	mov    ecx,0x1bfa418b
   1135f:	je     11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   11365:	mov    ecx,0x64f12114
   1136a:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   1136f:	mov    rdi,QWORD PTR [rsp+0x18]
   11374:	mov    esi,0x1c0
   11379:	call   1c500 <mkdir@plt>
   1137e:	mov    ecx,0xa60e3ef1
   11383:	cmp    eax,0xffffffff
   11386:	je     11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   1138c:	mov    ecx,0x7723763
   11391:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   11396:	movzx  eax,BYTE PTR [rsp+0x14]
   1139b:	mov    ecx,0x16e30d7a
   113a0:	cmp    al,0x2f
   113a2:	je     11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   113a8:	mov    ecx,0xd1498e2a
   113ad:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   113b2:	mov    rdi,QWORD PTR [rsp+0x18]
   113b7:	call   1c1e0 <free@plt>
   113bc:	mov    ecx,0x56e03aef
   113c1:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   113c6:	mov    BYTE PTR [r12],0x0
   113cb:	mov    rdi,QWORD PTR [rsp+0x18]
   113d0:	mov    esi,0x1c0
   113d5:	call   1c500 <mkdir@plt>
   113da:	mov    ecx,0xbd8b7250
   113df:	cmp    eax,0xffffffff
   113e2:	je     11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   113e8:	mov    ecx,0x1bfa418b
   113ed:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   113f2:	mov    ecx,0x56e03aef
   113f7:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   113fc:	cmp    ecx,0x56e03aef
   11402:	jne    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   11408:	jmp    1145e <decrypt.9b9a9e2b0a436510@@Base+0x4de>
   1140a:	nop    WORD PTR [rax+rax*1+0x0]
   11410:	add    r12,0x1
   11414:	mov    ecx,0x4f4b9b33
   11419:	jmp    11250 <decrypt.9b9a9e2b0a436510@@Base+0x2d0>
   1141e:	call   1c350 <__errno@plt>
   11423:	mov    ebp,DWORD PTR [rax]
   11425:	mov    edi,ebp
   11427:	call   1c390 <strerror@plt>
   1142c:	mov    edi,0x6
   11431:	lea    rsi,[rip+0xe4d8]        # 1f910 <dlopen@plt+0x3300>
   11438:	lea    rdx,[rip+0xe491]        # 1f8d0 <dlopen@plt+0x32c0>
   1143f:	mov    rcx,r15
   11442:	mov    r8d,ebp
   11445:	mov    r9,rax
   11448:	xor    eax,eax
   1144a:	call   1c180 <__android_log_print@plt>
   1144f:	mov    eax,0x12416373
   11454:	mov    ebp,0xffffffff
   11459:	jmp    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   1145e:	mov    rdi,r15
   11461:	mov    esi,0x241
   11466:	mov    edx,0x1c0
   1146b:	xor    eax,eax
   1146d:	call   1c510 <open@plt>
   11472:	mov    DWORD PTR [rsp+0x20],eax
   11476:	mov    eax,DWORD PTR [rsp+0x20]
   1147a:	cmp    eax,0xffffffff
   1147d:	mov    eax,0x3d21af40
   11482:	mov    ecx,0xecc9d77b
   11487:	cmove  eax,ecx
   1148a:	jmp    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   1148f:	cmp    eax,0x68f3f7bf
   11494:	jne    11100 <decrypt.9b9a9e2b0a436510@@Base+0x180>
   1149a:	mov    DWORD PTR [rsp+0x44],r13d
   1149f:	mov    eax,DWORD PTR [rsp+0x44]
   114a3:	cmp    eax,0xffffffff
   114a6:	mov    eax,0x622a4be8
   114ab:	mov    ecx,0xc62dcd62
   114b0:	cmove  eax,ecx
   114b3:	jmp    11080 <decrypt.9b9a9e2b0a436510@@Base+0x100>
   114b8:	cmp    BYTE PTR [rsp+0x16],0x0
   114bd:	mov    eax,0x1678aa73
   114c2:	mov    ecx,0x6f83c3cc
   114c7:	cmovne eax,ecx
   114ca:	jmp    11080 <decrypt.9b9a9e2b0a436510@@Base+0x100>
   114cf:	mov    eax,0x1678aa73
   114d4:	jmp    11080 <decrypt.9b9a9e2b0a436510@@Base+0x100>
   114d9:	mov    edi,DWORD PTR [rsp+0x44]
   114dd:	call   1c370 <close@plt>
   114e2:	mov    eax,0x26b15a16
   114e7:	jmp    11080 <decrypt.9b9a9e2b0a436510@@Base+0x100>
   114ec:	mov    QWORD PTR [rsp+0x20],r14
   114f1:	mov    rax,QWORD PTR [rsp+0x20]
   114f6:	cmp    QWORD PTR [rax],0x0
   114fa:	setne  BYTE PTR [rsp+0x44]
   114ff:	mov    eax,0x865f2392
   11504:	cs nop WORD PTR [rax+rax*1+0x0]
   1150e:	xchg   ax,ax
   11510:	cmp    eax,0xbaf3d457
   11515:	jle    11560 <decrypt.9b9a9e2b0a436510@@Base+0x5e0>
   11517:	cmp    eax,0x397311e6
   1151c:	jg     115a0 <decrypt.9b9a9e2b0a436510@@Base+0x620>
   11522:	cmp    eax,0xbaf3d458
   11527:	je     119bb <decrypt.9b9a9e2b0a436510@@Base+0xa3b>
   1152d:	cmp    eax,0xeadcf370
   11532:	jne    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   11534:	mov    rsi,QWORD PTR [rsp+0x30]
   11539:	mov    rax,QWORD PTR [rbx]
   1153c:	mov    rdi,rbx
   1153f:	call   QWORD PTR [rax+0xb8]
   11545:	mov    rsi,QWORD PTR [rsp+0x28]
   1154a:	mov    rax,QWORD PTR [rbx]
   1154d:	mov    rdi,rbx
   11550:	call   QWORD PTR [rax+0xb8]
   11556:	mov    eax,0xbaf3d458
   1155b:	jmp    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   1155d:	nop    DWORD PTR [rax]
   11560:	cmp    eax,0x865f2392
   11565:	je     115c8 <decrypt.9b9a9e2b0a436510@@Base+0x648>
   11567:	cmp    eax,0x9b484aed
   1156c:	je     115ff <decrypt.9b9a9e2b0a436510@@Base+0x67f>
   11572:	cmp    eax,0xb8021039
   11577:	jne    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   11579:	mov    rsi,QWORD PTR [rsp+0x18]
   1157e:	mov    rax,QWORD PTR [rbx]
   11581:	mov    rdi,rbx
   11584:	call   QWORD PTR [rax+0xa8]
   1158a:	mov    rcx,QWORD PTR [rsp+0x38]
   1158f:	mov    QWORD PTR [rcx],rax
   11592:	mov    eax,0x397311e7
   11597:	jmp    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   1159c:	nop    DWORD PTR [rax+0x0]
   115a0:	cmp    eax,0x397311e7
   115a5:	je     115df <decrypt.9b9a9e2b0a436510@@Base+0x65f>
   115a7:	cmp    eax,0x7cbb7bc1
   115ac:	jne    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   115b2:	mov    rax,QWORD PTR [rbx]
   115b5:	mov    rdi,rbx
   115b8:	call   QWORD PTR [rax+0x88]
   115be:	mov    eax,0xeadcf370
   115c3:	jmp    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   115c8:	cmp    BYTE PTR [rsp+0x44],0x0
   115cd:	mov    eax,0xbaf3d458
   115d2:	mov    ecx,0x9b484aed
   115d7:	cmovne eax,ecx
   115da:	jmp    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   115df:	mov    rax,QWORD PTR [rbx]
   115e2:	mov    rdi,rbx
   115e5:	call   QWORD PTR [rax+0x720]
   115eb:	test   al,al
   115ed:	mov    eax,0x7cbb7bc1
   115f2:	mov    ecx,0xeadcf370
   115f7:	cmove  eax,ecx
   115fa:	jmp    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   115ff:	mov    rax,QWORD PTR [rbx]
   11602:	mov    rdi,rbx
   11605:	lea    rsi,[rip+0xe264]        # 1f870 <dlopen@plt+0x3260>
   1160c:	call   QWORD PTR [rax+0x30]
   1160f:	mov    QWORD PTR [rsp+0x28],rax
   11614:	mov    rsi,QWORD PTR [rsp+0x28]
   11619:	mov    rax,QWORD PTR [rbx]
   1161c:	mov    rdi,rbx
   1161f:	lea    rdx,[rip+0xe22a]        # 1f850 <dlopen@plt+0x3240>
   11626:	lea    rcx,[rip+0xe203]        # 1f830 <dlopen@plt+0x3220>
   1162d:	call   QWORD PTR [rax+0x388]
   11633:	mov    rsi,QWORD PTR [rsp+0x28]
   11638:	mov    rdi,rbx
   1163b:	mov    rdx,rax
   1163e:	xor    eax,eax
   11640:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   11645:	mov    QWORD PTR [rsp+0x30],rax
   1164a:	mov    rax,QWORD PTR [rbx]
   1164d:	mov    rdi,rbx
   11650:	lea    rsi,[rip+0xe1a9]        # 1f800 <dlopen@plt+0x31f0>
   11657:	call   QWORD PTR [rax+0x30]
   1165a:	mov    QWORD PTR [r14+0x28],rax
   1165e:	mov    rbp,QWORD PTR [rbx]
   11661:	mov    rdi,rbx
   11664:	mov    rsi,rax
   11667:	lea    rdx,[rip+0xe188]        # 1f7f6 <dlopen@plt+0x31e6>
   1166e:	lea    rcx,[rip+0xe15b]        # 1f7d0 <dlopen@plt+0x31c0>
   11675:	call   QWORD PTR [rbp+0x108]
   1167b:	mov    QWORD PTR [r14+0x30],rax
   1167f:	mov    rsi,QWORD PTR [r14+0x28]
   11683:	mov    rax,QWORD PTR [rbx]
   11686:	mov    rdi,rbx
   11689:	call   QWORD PTR [rax+0xa8]
   1168f:	mov    QWORD PTR [r14+0x28],rax
   11693:	mov    rbp,QWORD PTR [rbx]
   11696:	mov    rdi,rbx
   11699:	mov    rsi,rax
   1169c:	lea    rdx,[rip+0xe11d]        # 1f7c0 <dlopen@plt+0x31b0>
   116a3:	lea    rcx,[rip+0xe0e6]        # 1f790 <dlopen@plt+0x3180>
   116aa:	call   QWORD PTR [rbp+0x108]
   116b0:	mov    rbp,rax
   116b3:	mov    rax,QWORD PTR [rsp+0x20]
   116b8:	mov    rsi,QWORD PTR [rax]
   116bb:	mov    rax,QWORD PTR [rsp+0x20]
   116c0:	mov    rdx,QWORD PTR [rax+0x8]
   116c4:	mov    rax,QWORD PTR [rbx]
   116c7:	mov    rdi,rbx
   116ca:	call   QWORD PTR [rax+0x728]
   116d0:	mov    rsi,QWORD PTR [r14+0x28]
   116d4:	mov    r8,QWORD PTR [rsp+0x30]
   116d9:	mov    rdi,rbx
   116dc:	mov    rdx,rbp
   116df:	mov    rcx,rax
   116e2:	xor    eax,eax
   116e4:	call   11a70 <decrypt.9b9a9e2b0a436510@@Base+0xaf0>
   116e9:	mov    QWORD PTR [rsp+0x18],rax
   116ee:	mov    rax,QWORD PTR [rsp+0x48]
   116f3:	mov    QWORD PTR [rsp+0x38],rax
   116f8:	mov    rax,QWORD PTR [rsp+0x18]
   116fd:	mov    rcx,QWORD PTR [rsp+0x38]
   11702:	mov    QWORD PTR [rcx],rax
   11705:	cmp    QWORD PTR [rsp+0x18],0x0
   1170b:	mov    eax,0xb8021039
   11710:	mov    ecx,0x397311e7
   11715:	cmove  eax,ecx
   11718:	jmp    11510 <decrypt.9b9a9e2b0a436510@@Base+0x590>
   1171d:	mov    rsi,QWORD PTR [r14+0x18]
   11721:	mov    r13,QWORD PTR [r14+0x20]
   11725:	mov    rax,QWORD PTR [rbx]
   11728:	mov    rdi,rbx
   1172b:	call   QWORD PTR [rax+0x538]
   11731:	mov    QWORD PTR [rsp+0x28],rax
   11736:	test   r13,r13
   11739:	setne  BYTE PTR [rsp+0x20]
   1173e:	mov    eax,0xf696f4e8
   11743:	jmp    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   11745:	mov    rax,QWORD PTR [rbx]
   11748:	mov    rdi,rbx
   1174b:	mov    rsi,r15
   1174e:	call   QWORD PTR [rax+0xb8]
   11754:	mov    eax,0xa5b24d57
   11759:	nop    DWORD PTR [rax+0x0]
   11760:	cmp    eax,0x4136b
   11765:	jg     117a0 <decrypt.9b9a9e2b0a436510@@Base+0x820>
   11767:	cmp    eax,0xf696f4e7
   1176c:	jg     117e0 <decrypt.9b9a9e2b0a436510@@Base+0x860>
   1176e:	cmp    eax,0xa12ae874
   11773:	je     11939 <decrypt.9b9a9e2b0a436510@@Base+0x9b9>
   11779:	cmp    eax,0xf46433a2
   1177e:	jne    11995 <decrypt.9b9a9e2b0a436510@@Base+0xa15>
   11784:	mov    rax,QWORD PTR [rbx]
   11787:	mov    rdi,rbx
   1178a:	call   QWORD PTR [rax+0x88]
   11790:	mov    eax,0xa12ae874
   11795:	jmp    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   11797:	nop    WORD PTR [rax+rax*1+0x0]
   117a0:	cmp    eax,0x5277034e
   117a5:	jg     11900 <decrypt.9b9a9e2b0a436510@@Base+0x980>
   117ab:	cmp    eax,0x4136c
   117b0:	je     1195f <decrypt.9b9a9e2b0a436510@@Base+0x9df>
   117b6:	cmp    eax,0x32dffc17
   117bb:	jne    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   117bd:	mov    rax,QWORD PTR [rbx]
   117c0:	mov    rdi,rbx
   117c3:	call   QWORD PTR [rax+0x720]
   117c9:	test   al,al
   117cb:	mov    eax,0xf46433a2
   117d0:	mov    ecx,0xa12ae874
   117d5:	cmove  eax,ecx
   117d8:	jmp    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   117da:	nop    WORD PTR [rax+rax*1+0x0]
   117e0:	cmp    eax,0xf696f4e8
   117e5:	je     1197b <decrypt.9b9a9e2b0a436510@@Base+0x9fb>
   117eb:	cmp    eax,0xf6d51ee0
   117f0:	jne    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   117f6:	mov    rax,QWORD PTR [rbx]
   117f9:	mov    rdi,rbx
   117fc:	lea    rsi,[rip+0xe06d]        # 1f870 <dlopen@plt+0x3260>
   11803:	call   QWORD PTR [rax+0x30]
   11806:	mov    QWORD PTR [rsp+0x30],rax
   1180b:	mov    rsi,QWORD PTR [rsp+0x30]
   11810:	mov    rax,QWORD PTR [rbx]
   11813:	mov    rdi,rbx
   11816:	lea    rdx,[rip+0xe033]        # 1f850 <dlopen@plt+0x3240>
   1181d:	lea    rcx,[rip+0xe00c]        # 1f830 <dlopen@plt+0x3220>
   11824:	call   QWORD PTR [rax+0x388]
   1182a:	mov    rsi,QWORD PTR [rsp+0x30]
   1182f:	mov    rdi,rbx
   11832:	mov    rdx,rax
   11835:	xor    eax,eax
   11837:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   1183c:	mov    r12,rax
   1183f:	mov    rax,QWORD PTR [rbx]
   11842:	mov    rdi,rbx
   11845:	lea    rsi,[rip+0xdf24]        # 1f770 <dlopen@plt+0x3160>
   1184c:	call   QWORD PTR [rax+0x30]
   1184f:	mov    QWORD PTR [r14+0x28],rax
   11853:	mov    rbp,QWORD PTR [rbx]
   11856:	mov    rdi,rbx
   11859:	mov    rsi,rax
   1185c:	lea    rdx,[rip+0xdf93]        # 1f7f6 <dlopen@plt+0x31e6>
   11863:	lea    rcx,[rip+0xdf66]        # 1f7d0 <dlopen@plt+0x31c0>
   1186a:	call   QWORD PTR [rbp+0x108]
   11870:	mov    QWORD PTR [r14+0x30],rax
   11874:	mov    rsi,QWORD PTR [r14+0x28]
   11878:	mov    rax,QWORD PTR [rbx]
   1187b:	mov    rdi,rbx
   1187e:	call   QWORD PTR [rax+0xa8]
   11884:	mov    QWORD PTR [r14+0x28],rax
   11888:	mov    rbp,QWORD PTR [rbx]
   1188b:	mov    rdi,rbx
   1188e:	mov    rsi,rax
   11891:	lea    rdx,[rip+0xdf28]        # 1f7c0 <dlopen@plt+0x31b0>
   11898:	lea    rcx,[rip+0xde71]        # 1f710 <dlopen@plt+0x3100>
   1189f:	call   QWORD PTR [rbp+0x108]
   118a5:	mov    rsi,QWORD PTR [r14+0x28]
   118a9:	mov    rcx,QWORD PTR [rsp+0x28]
   118ae:	mov    QWORD PTR [rsp],r12
   118b2:	mov    rdi,rbx
   118b5:	mov    rdx,rax
   118b8:	mov    r8,r15
   118bb:	xor    r9d,r9d
   118be:	xor    eax,eax
   118c0:	call   11a70 <decrypt.9b9a9e2b0a436510@@Base+0xaf0>
   118c5:	mov    QWORD PTR [rsp+0x18],rax
   118ca:	mov    rax,QWORD PTR [rsp+0x48]
   118cf:	mov    QWORD PTR [rsp+0x38],rax
   118d4:	mov    rax,QWORD PTR [rsp+0x18]
   118d9:	mov    rcx,QWORD PTR [rsp+0x38]
   118de:	mov    QWORD PTR [rcx],rax
   118e1:	cmp    QWORD PTR [rsp+0x18],0x0
   118e7:	mov    eax,0x77e25070
   118ec:	mov    ecx,0x32dffc17
   118f1:	cmove  eax,ecx
   118f4:	jmp    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   118f9:	nop    DWORD PTR [rax+0x0]
   11900:	cmp    eax,0x5277034f
   11905:	je     11745 <decrypt.9b9a9e2b0a436510@@Base+0x7c5>
   1190b:	cmp    eax,0x77e25070
   11910:	jne    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   11916:	mov    rsi,QWORD PTR [rsp+0x18]
   1191b:	mov    rax,QWORD PTR [rbx]
   1191e:	mov    rdi,rbx
   11921:	call   QWORD PTR [rax+0xa8]
   11927:	mov    rcx,QWORD PTR [rsp+0x38]
   1192c:	mov    QWORD PTR [rcx],rax
   1192f:	mov    eax,0x32dffc17
   11934:	jmp    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   11939:	mov    rsi,QWORD PTR [rsp+0x30]
   1193e:	mov    rax,QWORD PTR [rbx]
   11941:	mov    rdi,rbx
   11944:	call   QWORD PTR [rax+0xb8]
   1194a:	test   r15,r15
   1194d:	mov    eax,0x5277034f
   11952:	mov    ecx,0xa5b24d57
   11957:	cmove  eax,ecx
   1195a:	jmp    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   1195f:	mov    rax,QWORD PTR [rbx]
   11962:	mov    rdi,rbx
   11965:	mov    rsi,r13
   11968:	call   QWORD PTR [rax+0x538]
   1196e:	mov    r15,rax
   11971:	mov    eax,0xf6d51ee0
   11976:	jmp    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   1197b:	cmp    BYTE PTR [rsp+0x20],0x0
   11980:	mov    eax,0xf6d51ee0
   11985:	mov    ecx,0x4136c
   1198a:	cmovne eax,ecx
   1198d:	xor    r15d,r15d
   11990:	jmp    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   11995:	cmp    eax,0xa5b24d57
   1199a:	jne    11760 <decrypt.9b9a9e2b0a436510@@Base+0x7e0>
   119a0:	mov    rsi,QWORD PTR [rsp+0x28]
   119a5:	mov    rax,QWORD PTR [rbx]
   119a8:	mov    rdi,rbx
   119ab:	call   QWORD PTR [rax+0xb8]
   119b1:	mov    eax,0x86c3f7a0
   119b6:	jmp    11020 <decrypt.9b9a9e2b0a436510@@Base+0xa0>
   119bb:	mov    eax,0x86c3f7a0
   119c0:	jmp    11020 <decrypt.9b9a9e2b0a436510@@Base+0xa0>
   119c5:	add    rsp,0x58
   119c9:	pop    rbx
   119ca:	pop    r12
   119cc:	pop    r13
   119ce:	pop    r14
   119d0:	pop    r15
   119d2:	pop    rbp
   119d3:	ret
   119d4:	int3
   119d5:	int3
   119d6:	int3
   119d7:	int3
   119d8:	int3
   119d9:	int3
   119da:	int3
   119db:	int3
   119dc:	int3
   119dd:	int3
   119de:	int3
   119df:	int3
   119e0:	sub    rsp,0xd8
   119e7:	test   al,al
   119e9:	je     11a22 <decrypt.9b9a9e2b0a436510@@Base+0xaa2>
   119eb:	movaps XMMWORD PTR [rsp+0x50],xmm0
   119f0:	movaps XMMWORD PTR [rsp+0x60],xmm1
   119f5:	movaps XMMWORD PTR [rsp+0x70],xmm2
   119fa:	movaps XMMWORD PTR [rsp+0x80],xmm3
   11a02:	movaps XMMWORD PTR [rsp+0x90],xmm4
   11a0a:	movaps XMMWORD PTR [rsp+0xa0],xmm5
   11a12:	movaps XMMWORD PTR [rsp+0xb0],xmm6
   11a1a:	movaps XMMWORD PTR [rsp+0xc0],xmm7
   11a22:	mov    QWORD PTR [rsp+0x38],rcx
   11a27:	mov    QWORD PTR [rsp+0x40],r8
   11a2c:	mov    QWORD PTR [rsp+0x48],r9
   11a31:	lea    rax,[rsp+0x20]
   11a36:	mov    QWORD PTR [rsp+0x10],rax
   11a3b:	lea    rax,[rsp+0xe0]
   11a43:	mov    QWORD PTR [rsp+0x8],rax
   11a48:	movabs rax,0x3000000018
   11a52:	mov    QWORD PTR [rsp],rax
   11a56:	mov    rax,QWORD PTR [rdi]
   11a59:	mov    rcx,rsp
   11a5c:	call   QWORD PTR [rax+0x398]
   11a62:	add    rsp,0xd8
   11a69:	ret
   11a6a:	int3
   11a6b:	int3
   11a6c:	int3
   11a6d:	int3
   11a6e:	int3
   11a6f:	int3
   11a70:	sub    rsp,0xd8
   11a77:	test   al,al
   11a79:	je     11ab2 <decrypt.9b9a9e2b0a436510@@Base+0xb32>
   11a7b:	movaps XMMWORD PTR [rsp+0x50],xmm0
   11a80:	movaps XMMWORD PTR [rsp+0x60],xmm1
   11a85:	movaps XMMWORD PTR [rsp+0x70],xmm2
   11a8a:	movaps XMMWORD PTR [rsp+0x80],xmm3
   11a92:	movaps XMMWORD PTR [rsp+0x90],xmm4
   11a9a:	movaps XMMWORD PTR [rsp+0xa0],xmm5
   11aa2:	movaps XMMWORD PTR [rsp+0xb0],xmm6
   11aaa:	movaps XMMWORD PTR [rsp+0xc0],xmm7
   11ab2:	mov    QWORD PTR [rsp+0x38],rcx
   11ab7:	mov    QWORD PTR [rsp+0x40],r8
   11abc:	mov    QWORD PTR [rsp+0x48],r9
   11ac1:	lea    rax,[rsp+0x20]
   11ac6:	mov    QWORD PTR [rsp+0x10],rax
   11acb:	lea    rax,[rsp+0xe0]
   11ad3:	mov    QWORD PTR [rsp+0x8],rax
   11ad8:	movabs rax,0x3000000018
   11ae2:	mov    QWORD PTR [rsp],rax
   11ae6:	mov    rax,QWORD PTR [rdi]
   11ae9:	mov    rcx,rsp
   11aec:	call   QWORD PTR [rax+0xe8]
   11af2:	add    rsp,0xd8
   11af9:	ret
   11afa:	int3
   11afb:	int3
   11afc:	int3
   11afd:	int3
   11afe:	int3
   11aff:	int3
   11b00:	push   rbp
   11b01:	push   r15
   11b03:	push   r14
   11b05:	push   r13
   11b07:	push   r12
   11b09:	push   rbx
   11b0a:	sub    rsp,0x18
   11b0e:	mov    r15,rdi
   11b11:	lea    rax,[rdi+0x38]
   11b15:	mov    QWORD PTR [rsp+0x8],rax
   11b1a:	mov    rax,QWORD PTR [rsp+0x8]
   11b1f:	cmp    QWORD PTR [rax],0x0
   11b23:	setne  BYTE PTR [rsp+0x7]
   11b28:	mov    r14,rdx
   11b2b:	mov    rbx,rsi
   11b2e:	mov    eax,0xc26a3a62
   11b33:	mov    r13d,0x57f95331
   11b39:	mov    ebp,0xf1d324b4
   11b3e:	xchg   ax,ax
   11b40:	cmp    eax,0x374d6d60
   11b45:	jg     11b70 <decrypt.9b9a9e2b0a436510@@Base+0xbf0>
   11b47:	cmp    eax,0xc26a3a62
   11b4c:	je     11b98 <decrypt.9b9a9e2b0a436510@@Base+0xc18>
   11b4e:	cmp    eax,0xc41d99ad
   11b53:	je     11bfa <decrypt.9b9a9e2b0a436510@@Base+0xc7a>
   11b59:	cmp    eax,0xf1d324b4
   11b5e:	jne    11b40 <decrypt.9b9a9e2b0a436510@@Base+0xbc0>
   11b60:	mov    eax,0xc41d99ad
   11b65:	mov    r12,QWORD PTR [rsp+0x10]
   11b6a:	jmp    11b40 <decrypt.9b9a9e2b0a436510@@Base+0xbc0>
   11b6c:	nop    DWORD PTR [rax+0x0]
   11b70:	cmp    eax,0x374d6d61
   11b75:	je     11ba8 <decrypt.9b9a9e2b0a436510@@Base+0xc28>
   11b77:	cmp    eax,0x57f95331
   11b7c:	je     11bb2 <decrypt.9b9a9e2b0a436510@@Base+0xc32>
   11b7e:	cmp    eax,0x72ca8dbe
   11b83:	jne    11b40 <decrypt.9b9a9e2b0a436510@@Base+0xbc0>
   11b85:	mov    rax,QWORD PTR [rbx]
   11b88:	mov    rdi,rbx
   11b8b:	call   QWORD PTR [rax+0x88]
   11b91:	mov    eax,0xf1d324b4
   11b96:	jmp    11b40 <decrypt.9b9a9e2b0a436510@@Base+0xbc0>
   11b98:	cmp    BYTE PTR [rsp+0x7],0x0
   11b9d:	mov    eax,0x374d6d61
   11ba2:	cmovne eax,r13d
   11ba6:	jmp    11b40 <decrypt.9b9a9e2b0a436510@@Base+0xbc0>
   11ba8:	mov    eax,0xc41d99ad
   11bad:	xor    r12d,r12d
   11bb0:	jmp    11b40 <decrypt.9b9a9e2b0a436510@@Base+0xbc0>
   11bb2:	mov    rax,QWORD PTR [rbx]
   11bb5:	mov    rdi,rbx
   11bb8:	mov    rsi,r14
   11bbb:	call   QWORD PTR [rax+0x538]
   11bc1:	mov    rcx,QWORD PTR [rsp+0x8]
   11bc6:	mov    rsi,QWORD PTR [rcx]
   11bc9:	mov    rdx,QWORD PTR [r15+0x30]
   11bcd:	mov    rdi,rbx
   11bd0:	mov    rcx,rax
   11bd3:	xor    eax,eax
   11bd5:	call   11c10 <decrypt.9b9a9e2b0a436510@@Base+0xc90>
   11bda:	mov    QWORD PTR [rsp+0x10],rax
   11bdf:	mov    rax,QWORD PTR [rbx]
   11be2:	mov    rdi,rbx
   11be5:	call   QWORD PTR [rax+0x720]
   11beb:	test   al,al
   11bed:	mov    eax,0x72ca8dbe
   11bf2:	cmove  eax,ebp
   11bf5:	jmp    11b40 <decrypt.9b9a9e2b0a436510@@Base+0xbc0>
   11bfa:	mov    rax,r12
   11bfd:	add    rsp,0x18
   11c01:	pop    rbx
   11c02:	pop    r12
   11c04:	pop    r13
   11c06:	pop    r14
   11c08:	pop    r15
   11c0a:	pop    rbp
   11c0b:	ret
   11c0c:	int3
   11c0d:	int3
   11c0e:	int3
   11c0f:	int3
   11c10:	sub    rsp,0xd8
   11c17:	test   al,al
   11c19:	je     11c52 <decrypt.9b9a9e2b0a436510@@Base+0xcd2>
   11c1b:	movaps XMMWORD PTR [rsp+0x50],xmm0
   11c20:	movaps XMMWORD PTR [rsp+0x60],xmm1
   11c25:	movaps XMMWORD PTR [rsp+0x70],xmm2
   11c2a:	movaps XMMWORD PTR [rsp+0x80],xmm3
   11c32:	movaps XMMWORD PTR [rsp+0x90],xmm4
   11c3a:	movaps XMMWORD PTR [rsp+0xa0],xmm5
   11c42:	movaps XMMWORD PTR [rsp+0xb0],xmm6
   11c4a:	movaps XMMWORD PTR [rsp+0xc0],xmm7
   11c52:	mov    QWORD PTR [rsp+0x38],rcx
   11c57:	mov    QWORD PTR [rsp+0x40],r8
   11c5c:	mov    QWORD PTR [rsp+0x48],r9
   11c61:	lea    rax,[rsp+0x20]
   11c66:	mov    QWORD PTR [rsp+0x10],rax
   11c6b:	lea    rax,[rsp+0xe0]
   11c73:	mov    QWORD PTR [rsp+0x8],rax
   11c78:	movabs rax,0x3000000018
   11c82:	mov    QWORD PTR [rsp],rax
   11c86:	mov    rax,QWORD PTR [rdi]
   11c89:	mov    rcx,rsp
   11c8c:	call   QWORD PTR [rax+0x118]
   11c92:	add    rsp,0xd8
   11c99:	ret
   11c9a:	int3
   11c9b:	int3
   11c9c:	int3
   11c9d:	int3
   11c9e:	int3
   11c9f:	int3

0000000000011ca0 <decrypt.5ed18fd77a835768@@Base>:
   11ca0:	movaps xmm0,XMMWORD PTR [rip+0xdf59]        # 1fc00 <dlopen@plt+0x35f0>
   11ca7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff51c2]        # 6e70 <decrypt.cb877afcdd0c01fb@@Base-0x3a60>
   11cae:	movaps XMMWORD PTR [rip+0xdf4b],xmm0        # 1fc00 <dlopen@plt+0x35f0>
   11cb5:	xor    BYTE PTR [rip+0xdf54],0x11        # 1fc10 <dlopen@plt+0x3600>
   11cbc:	xor    BYTE PTR [rip+0xdf4e],0x11        # 1fc11 <dlopen@plt+0x3601>
   11cc3:	xor    BYTE PTR [rip+0xdf48],0x11        # 1fc12 <dlopen@plt+0x3602>
   11cca:	xor    BYTE PTR [rip+0xdf42],0x11        # 1fc13 <dlopen@plt+0x3603>
   11cd1:	xor    BYTE PTR [rip+0xdf3c],0x11        # 1fc14 <dlopen@plt+0x3604>
   11cd8:	xor    BYTE PTR [rip+0xdf36],0x11        # 1fc15 <dlopen@plt+0x3605>
   11cdf:	xor    BYTE PTR [rip+0xdf30],0x11        # 1fc16 <dlopen@plt+0x3606>
   11ce6:	xor    BYTE PTR [rip+0xdf2a],0x11        # 1fc17 <dlopen@plt+0x3607>
   11ced:	xor    BYTE PTR [rip+0xdf24],0x11        # 1fc18 <dlopen@plt+0x3608>
   11cf4:	xor    BYTE PTR [rip+0xdf1e],0x11        # 1fc19 <dlopen@plt+0x3609>
   11cfb:	ret
   11cfc:	int3
   11cfd:	int3
   11cfe:	int3
   11cff:	int3

0000000000011d00 <decrypt.d7702caf64f42ce0@@Base>:
   11d00:	xor    BYTE PTR [rip+0xdee2],0x46        # 1fbe9 <dlopen@plt+0x35d9>
   11d07:	xor    BYTE PTR [rip+0xdedc],0x46        # 1fbea <dlopen@plt+0x35da>
   11d0e:	xor    BYTE PTR [rip+0xded6],0x46        # 1fbeb <dlopen@plt+0x35db>
   11d15:	xor    BYTE PTR [rip+0xded0],0x46        # 1fbec <dlopen@plt+0x35dc>
   11d1c:	xor    BYTE PTR [rip+0xdeca],0x46        # 1fbed <dlopen@plt+0x35dd>
   11d23:	xor    BYTE PTR [rip+0xdec4],0x46        # 1fbee <dlopen@plt+0x35de>
   11d2a:	xor    BYTE PTR [rip+0xdebe],0x46        # 1fbef <dlopen@plt+0x35df>
   11d31:	xor    BYTE PTR [rip+0xdeb8],0x46        # 1fbf0 <dlopen@plt+0x35e0>
   11d38:	xor    BYTE PTR [rip+0xdeb2],0x46        # 1fbf1 <dlopen@plt+0x35e1>
   11d3f:	xor    BYTE PTR [rip+0xdeac],0x46        # 1fbf2 <dlopen@plt+0x35e2>
   11d46:	xor    BYTE PTR [rip+0xdea6],0x46        # 1fbf3 <dlopen@plt+0x35e3>
   11d4d:	ret
   11d4e:	int3
   11d4f:	int3

0000000000011d50 <decrypt.da2dc8b5803e99e0@@Base>:
   11d50:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff5299]        # 6ff0 <decrypt.cb877afcdd0c01fb@@Base-0x38e0>
   11d57:	movaps xmm1,XMMWORD PTR [rip+0xde62]        # 1fbc0 <dlopen@plt+0x35b0>
   11d5e:	xorps  xmm1,xmm0
   11d61:	movaps XMMWORD PTR [rip+0xde58],xmm1        # 1fbc0 <dlopen@plt+0x35b0>
   11d68:	xorps  xmm0,XMMWORD PTR [rip+0xde61]        # 1fbd0 <dlopen@plt+0x35c0>
   11d6f:	movaps XMMWORD PTR [rip+0xde5a],xmm0        # 1fbd0 <dlopen@plt+0x35c0>
   11d76:	movsd  xmm0,QWORD PTR [rip+0xde62]        # 1fbe0 <dlopen@plt+0x35d0>
   11d7e:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff4f4b]        # 6cd0 <decrypt.cb877afcdd0c01fb@@Base-0x3c00>
   11d85:	movlps QWORD PTR [rip+0xde54],xmm0        # 1fbe0 <dlopen@plt+0x35d0>
   11d8c:	xor    BYTE PTR [rip+0xde55],0x3c        # 1fbe8 <dlopen@plt+0x35d8>
   11d93:	ret
   11d94:	int3
   11d95:	int3
   11d96:	int3
   11d97:	int3
   11d98:	int3
   11d99:	int3
   11d9a:	int3
   11d9b:	int3
   11d9c:	int3
   11d9d:	int3
   11d9e:	int3
   11d9f:	int3

0000000000011da0 <decrypt.dbe6a85fc85c988e@@Base>:
   11da0:	movaps xmm0,XMMWORD PTR [rip+0xddf9]        # 1fba0 <dlopen@plt+0x3590>
   11da7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff52d2]        # 7080 <decrypt.cb877afcdd0c01fb@@Base-0x3850>
   11dae:	movaps XMMWORD PTR [rip+0xddeb],xmm0        # 1fba0 <dlopen@plt+0x3590>
   11db5:	xor    BYTE PTR [rip+0xddf4],0x4c        # 1fbb0 <dlopen@plt+0x35a0>
   11dbc:	xor    BYTE PTR [rip+0xddee],0x4c        # 1fbb1 <dlopen@plt+0x35a1>
   11dc3:	xor    BYTE PTR [rip+0xdde8],0x4c        # 1fbb2 <dlopen@plt+0x35a2>
   11dca:	ret
   11dcb:	int3
   11dcc:	int3
   11dcd:	int3
   11dce:	int3
   11dcf:	int3

0000000000011dd0 <decrypt.43c0fb320409a888@@Base>:
   11dd0:	xor    BYTE PTR [rip+0xddb5],0x69        # 1fb8c <dlopen@plt+0x357c>
   11dd7:	xor    BYTE PTR [rip+0xddaf],0x69        # 1fb8d <dlopen@plt+0x357d>
   11dde:	xor    BYTE PTR [rip+0xdda9],0x69        # 1fb8e <dlopen@plt+0x357e>
   11de5:	xor    BYTE PTR [rip+0xdda3],0x69        # 1fb8f <dlopen@plt+0x357f>
   11dec:	xor    BYTE PTR [rip+0xdd9d],0x69        # 1fb90 <dlopen@plt+0x3580>
   11df3:	xor    BYTE PTR [rip+0xdd97],0x69        # 1fb91 <dlopen@plt+0x3581>
   11dfa:	xor    BYTE PTR [rip+0xdd91],0x69        # 1fb92 <dlopen@plt+0x3582>
   11e01:	xor    BYTE PTR [rip+0xdd8b],0x69        # 1fb93 <dlopen@plt+0x3583>
   11e08:	xor    BYTE PTR [rip+0xdd85],0x69        # 1fb94 <dlopen@plt+0x3584>
   11e0f:	ret

0000000000011e10 <decrypt.4ffec75788967f95@@Base>:
   11e10:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff5469]        # 7280 <decrypt.cb877afcdd0c01fb@@Base-0x3650>
   11e17:	movaps xmm1,XMMWORD PTR [rip+0xdd42]        # 1fb60 <dlopen@plt+0x3550>
   11e1e:	xorps  xmm1,xmm0
   11e21:	movaps XMMWORD PTR [rip+0xdd38],xmm1        # 1fb60 <dlopen@plt+0x3550>
   11e28:	xorps  xmm0,XMMWORD PTR [rip+0xdd41]        # 1fb70 <dlopen@plt+0x3560>
   11e2f:	movaps XMMWORD PTR [rip+0xdd3a],xmm0        # 1fb70 <dlopen@plt+0x3560>
   11e36:	movsd  xmm0,QWORD PTR [rip+0xdd42]        # 1fb80 <dlopen@plt+0x3570>
   11e3e:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff4f3b]        # 6d80 <decrypt.cb877afcdd0c01fb@@Base-0x3b50>
   11e45:	movlps QWORD PTR [rip+0xdd34],xmm0        # 1fb80 <dlopen@plt+0x3570>
   11e4c:	xor    BYTE PTR [rip+0xdd35],0xb3        # 1fb88 <dlopen@plt+0x3578>
   11e53:	xor    BYTE PTR [rip+0xdd2f],0xb3        # 1fb89 <dlopen@plt+0x3579>
   11e5a:	xor    BYTE PTR [rip+0xdd29],0xb3        # 1fb8a <dlopen@plt+0x357a>
   11e61:	xor    BYTE PTR [rip+0xdd23],0xb3        # 1fb8b <dlopen@plt+0x357b>
   11e68:	ret
   11e69:	int3
   11e6a:	int3
   11e6b:	int3
   11e6c:	int3
   11e6d:	int3
   11e6e:	int3
   11e6f:	int3

0000000000011e70 <decrypt.7110b1d6a0befc8c@@Base>:
   11e70:	movaps xmm0,XMMWORD PTR [rip+0xdcc9]        # 1fb40 <dlopen@plt+0x3530>
   11e77:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff53f2]        # 7270 <decrypt.cb877afcdd0c01fb@@Base-0x3660>
   11e7e:	movaps XMMWORD PTR [rip+0xdcbb],xmm0        # 1fb40 <dlopen@plt+0x3530>
   11e85:	xor    BYTE PTR [rip+0xdcc4],0x4d        # 1fb50 <dlopen@plt+0x3540>
   11e8c:	xor    BYTE PTR [rip+0xdcbe],0x4d        # 1fb51 <dlopen@plt+0x3541>
   11e93:	ret
   11e94:	int3
   11e95:	int3
   11e96:	int3
   11e97:	int3
   11e98:	int3
   11e99:	int3
   11e9a:	int3
   11e9b:	int3
   11e9c:	int3
   11e9d:	int3
   11e9e:	int3
   11e9f:	int3

0000000000011ea0 <decrypt.1df90902d0e30cb6@@Base>:
   11ea0:	xor    BYTE PTR [rip+0xdc8f],0xf1        # 1fb36 <dlopen@plt+0x3526>
   11ea7:	xor    BYTE PTR [rip+0xdc89],0xf1        # 1fb37 <dlopen@plt+0x3527>
   11eae:	xor    BYTE PTR [rip+0xdc83],0xf1        # 1fb38 <dlopen@plt+0x3528>
   11eb5:	xor    BYTE PTR [rip+0xdc7d],0xf1        # 1fb39 <dlopen@plt+0x3529>
   11ebc:	xor    BYTE PTR [rip+0xdc77],0xf1        # 1fb3a <dlopen@plt+0x352a>
   11ec3:	xor    BYTE PTR [rip+0xdc71],0xf1        # 1fb3b <dlopen@plt+0x352b>
   11eca:	xor    BYTE PTR [rip+0xdc6b],0xf1        # 1fb3c <dlopen@plt+0x352c>
   11ed1:	ret
   11ed2:	int3
   11ed3:	int3
   11ed4:	int3
   11ed5:	int3
   11ed6:	int3
   11ed7:	int3
   11ed8:	int3
   11ed9:	int3
   11eda:	int3
   11edb:	int3
   11edc:	int3
   11edd:	int3
   11ede:	int3
   11edf:	int3

0000000000011ee0 <decrypt.725a76343c4db0fc@@Base>:
   11ee0:	movaps xmm0,XMMWORD PTR [rip+0xdc39]        # 1fb20 <dlopen@plt+0x3510>
   11ee7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff4e52]        # 6d40 <decrypt.cb877afcdd0c01fb@@Base-0x3b90>
   11eee:	movaps XMMWORD PTR [rip+0xdc2b],xmm0        # 1fb20 <dlopen@plt+0x3510>
   11ef5:	xor    BYTE PTR [rip+0xdc34],0xc2        # 1fb30 <dlopen@plt+0x3520>
   11efc:	xor    BYTE PTR [rip+0xdc2e],0xc2        # 1fb31 <dlopen@plt+0x3521>
   11f03:	xor    BYTE PTR [rip+0xdc28],0xc2        # 1fb32 <dlopen@plt+0x3522>
   11f0a:	xor    BYTE PTR [rip+0xdc22],0xc2        # 1fb33 <dlopen@plt+0x3523>
   11f11:	xor    BYTE PTR [rip+0xdc1c],0xc2        # 1fb34 <dlopen@plt+0x3524>
   11f18:	xor    BYTE PTR [rip+0xdc16],0xc2        # 1fb35 <dlopen@plt+0x3525>
   11f1f:	ret

0000000000011f20 <decrypt.9e25cf36f1602dc3@@Base>:
   11f20:	xor    BYTE PTR [rip+0xdbf1],0x18        # 1fb18 <dlopen@plt+0x3508>
   11f27:	xor    BYTE PTR [rip+0xdbeb],0x18        # 1fb19 <dlopen@plt+0x3509>
   11f2e:	xor    BYTE PTR [rip+0xdbe5],0x18        # 1fb1a <dlopen@plt+0x350a>
   11f35:	xor    BYTE PTR [rip+0xdbdf],0x18        # 1fb1b <dlopen@plt+0x350b>
   11f3c:	xor    BYTE PTR [rip+0xdbd9],0x18        # 1fb1c <dlopen@plt+0x350c>
   11f43:	xor    BYTE PTR [rip+0xdbd3],0x18        # 1fb1d <dlopen@plt+0x350d>
   11f4a:	xor    BYTE PTR [rip+0xdbcd],0x18        # 1fb1e <dlopen@plt+0x350e>
   11f51:	xor    BYTE PTR [rip+0xdbc7],0x18        # 1fb1f <dlopen@plt+0x350f>
   11f58:	ret
   11f59:	int3
   11f5a:	int3
   11f5b:	int3
   11f5c:	int3
   11f5d:	int3
   11f5e:	int3
   11f5f:	int3

0000000000011f60 <decrypt.15c83beaa164fbaf@@Base>:
   11f60:	xor    BYTE PTR [rip+0xdbad],0x26        # 1fb14 <dlopen@plt+0x3504>
   11f67:	xor    BYTE PTR [rip+0xdba7],0x26        # 1fb15 <dlopen@plt+0x3505>
   11f6e:	xor    BYTE PTR [rip+0xdba1],0x26        # 1fb16 <dlopen@plt+0x3506>
   11f75:	xor    BYTE PTR [rip+0xdb9b],0x26        # 1fb17 <dlopen@plt+0x3507>
   11f7c:	ret
   11f7d:	int3
   11f7e:	int3
   11f7f:	int3

0000000000011f80 <decrypt.745138126e014a93@@Base>:
   11f80:	movaps xmm0,XMMWORD PTR [rip+0xdb79]        # 1fb00 <dlopen@plt+0x34f0>
   11f87:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff5132]        # 70c0 <decrypt.cb877afcdd0c01fb@@Base-0x3810>
   11f8e:	movaps XMMWORD PTR [rip+0xdb6b],xmm0        # 1fb00 <dlopen@plt+0x34f0>
   11f95:	xor    BYTE PTR [rip+0xdb74],0x53        # 1fb10 <dlopen@plt+0x3500>
   11f9c:	xor    BYTE PTR [rip+0xdb6e],0x53        # 1fb11 <dlopen@plt+0x3501>
   11fa3:	xor    BYTE PTR [rip+0xdb68],0x53        # 1fb12 <dlopen@plt+0x3502>
   11faa:	xor    BYTE PTR [rip+0xdb62],0x53        # 1fb13 <dlopen@plt+0x3503>
   11fb1:	ret
   11fb2:	int3
   11fb3:	int3
   11fb4:	int3
   11fb5:	int3
   11fb6:	int3
   11fb7:	int3
   11fb8:	int3
   11fb9:	int3
   11fba:	int3
   11fbb:	int3
   11fbc:	int3
   11fbd:	int3
   11fbe:	int3
   11fbf:	int3

0000000000011fc0 <decrypt.bdbe7cbbeee85446@@Base>:
   11fc0:	movaps xmm0,XMMWORD PTR [rip+0xdb19]        # 1fae0 <dlopen@plt+0x34d0>
   11fc7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff4e42]        # 6e10 <decrypt.cb877afcdd0c01fb@@Base-0x3ac0>
   11fce:	movaps XMMWORD PTR [rip+0xdb0b],xmm0        # 1fae0 <dlopen@plt+0x34d0>
   11fd5:	xor    BYTE PTR [rip+0xdb14],0x2a        # 1faf0 <dlopen@plt+0x34e0>
   11fdc:	xor    BYTE PTR [rip+0xdb0e],0x2a        # 1faf1 <dlopen@plt+0x34e1>
   11fe3:	xor    BYTE PTR [rip+0xdb08],0x2a        # 1faf2 <dlopen@plt+0x34e2>
   11fea:	xor    BYTE PTR [rip+0xdb02],0x2a        # 1faf3 <dlopen@plt+0x34e3>
   11ff1:	xor    BYTE PTR [rip+0xdafc],0x2a        # 1faf4 <dlopen@plt+0x34e4>
   11ff8:	xor    BYTE PTR [rip+0xdaf6],0x2a        # 1faf5 <dlopen@plt+0x34e5>
   11fff:	ret

0000000000012000 <decrypt.3da4983158359eb1@@Base>:
   12000:	xor    BYTE PTR [rip+0xdac9],0x37        # 1fad0 <dlopen@plt+0x34c0>
   12007:	xor    BYTE PTR [rip+0xdac3],0x37        # 1fad1 <dlopen@plt+0x34c1>
   1200e:	xor    BYTE PTR [rip+0xdabd],0x37        # 1fad2 <dlopen@plt+0x34c2>
   12015:	xor    BYTE PTR [rip+0xdab7],0x37        # 1fad3 <dlopen@plt+0x34c3>
   1201c:	xor    BYTE PTR [rip+0xdab1],0x37        # 1fad4 <dlopen@plt+0x34c4>
   12023:	xor    BYTE PTR [rip+0xdaab],0x37        # 1fad5 <dlopen@plt+0x34c5>
   1202a:	xor    BYTE PTR [rip+0xdaa5],0x37        # 1fad6 <dlopen@plt+0x34c6>
   12031:	xor    BYTE PTR [rip+0xda9f],0x37        # 1fad7 <dlopen@plt+0x34c7>
   12038:	xor    BYTE PTR [rip+0xda99],0x37        # 1fad8 <dlopen@plt+0x34c8>
   1203f:	ret

0000000000012040 <decrypt.7b667beb10a84018@@Base>:
   12040:	xor    BYTE PTR [rip+0xda84],0xde        # 1facb <dlopen@plt+0x34bb>
   12047:	xor    BYTE PTR [rip+0xda7e],0xde        # 1facc <dlopen@plt+0x34bc>
   1204e:	xor    BYTE PTR [rip+0xda78],0xde        # 1facd <dlopen@plt+0x34bd>
   12055:	xor    BYTE PTR [rip+0xda72],0xde        # 1face <dlopen@plt+0x34be>
   1205c:	xor    BYTE PTR [rip+0xda6c],0xde        # 1facf <dlopen@plt+0x34bf>
   12063:	ret
   12064:	int3
   12065:	int3
   12066:	int3
   12067:	int3
   12068:	int3
   12069:	int3
   1206a:	int3
   1206b:	int3
   1206c:	int3
   1206d:	int3
   1206e:	int3
   1206f:	int3

0000000000012070 <decrypt.1686bc53482495e8@@Base>:
   12070:	xor    BYTE PTR [rip+0xda48],0x6        # 1fabf <dlopen@plt+0x34af>
   12077:	xor    BYTE PTR [rip+0xda42],0x6        # 1fac0 <dlopen@plt+0x34b0>
   1207e:	xor    BYTE PTR [rip+0xda3c],0x6        # 1fac1 <dlopen@plt+0x34b1>
   12085:	xor    BYTE PTR [rip+0xda36],0x6        # 1fac2 <dlopen@plt+0x34b2>
   1208c:	xor    BYTE PTR [rip+0xda30],0x6        # 1fac3 <dlopen@plt+0x34b3>
   12093:	xor    BYTE PTR [rip+0xda2a],0x6        # 1fac4 <dlopen@plt+0x34b4>
   1209a:	xor    BYTE PTR [rip+0xda24],0x6        # 1fac5 <dlopen@plt+0x34b5>
   120a1:	xor    BYTE PTR [rip+0xda1e],0x6        # 1fac6 <dlopen@plt+0x34b6>
   120a8:	xor    BYTE PTR [rip+0xda18],0x6        # 1fac7 <dlopen@plt+0x34b7>
   120af:	xor    BYTE PTR [rip+0xda12],0x6        # 1fac8 <dlopen@plt+0x34b8>
   120b6:	xor    BYTE PTR [rip+0xda0c],0x6        # 1fac9 <dlopen@plt+0x34b9>
   120bd:	xor    BYTE PTR [rip+0xda06],0x6        # 1faca <dlopen@plt+0x34ba>
   120c4:	ret
   120c5:	int3
   120c6:	int3
   120c7:	int3
   120c8:	int3
   120c9:	int3
   120ca:	int3
   120cb:	int3
   120cc:	int3
   120cd:	int3
   120ce:	int3
   120cf:	int3

00000000000120d0 <decrypt.2d3c4d7814d4c94c@@Base>:
   120d0:	xor    BYTE PTR [rip+0xd9da],0x7a        # 1fab1 <dlopen@plt+0x34a1>
   120d7:	xor    BYTE PTR [rip+0xd9d4],0x7a        # 1fab2 <dlopen@plt+0x34a2>
   120de:	xor    BYTE PTR [rip+0xd9ce],0x7a        # 1fab3 <dlopen@plt+0x34a3>
   120e5:	xor    BYTE PTR [rip+0xd9c8],0x7a        # 1fab4 <dlopen@plt+0x34a4>
   120ec:	xor    BYTE PTR [rip+0xd9c2],0x7a        # 1fab5 <dlopen@plt+0x34a5>
   120f3:	xor    BYTE PTR [rip+0xd9bc],0x7a        # 1fab6 <dlopen@plt+0x34a6>
   120fa:	xor    BYTE PTR [rip+0xd9b6],0x7a        # 1fab7 <dlopen@plt+0x34a7>
   12101:	xor    BYTE PTR [rip+0xd9b0],0x7a        # 1fab8 <dlopen@plt+0x34a8>
   12108:	xor    BYTE PTR [rip+0xd9aa],0x7a        # 1fab9 <dlopen@plt+0x34a9>
   1210f:	xor    BYTE PTR [rip+0xd9a4],0x7a        # 1faba <dlopen@plt+0x34aa>
   12116:	xor    BYTE PTR [rip+0xd99e],0x7a        # 1fabb <dlopen@plt+0x34ab>
   1211d:	xor    BYTE PTR [rip+0xd998],0x7a        # 1fabc <dlopen@plt+0x34ac>
   12124:	xor    BYTE PTR [rip+0xd992],0x7a        # 1fabd <dlopen@plt+0x34ad>
   1212b:	xor    BYTE PTR [rip+0xd98c],0x7a        # 1fabe <dlopen@plt+0x34ae>
   12132:	ret
   12133:	int3
   12134:	int3
   12135:	int3
   12136:	int3
   12137:	int3
   12138:	int3
   12139:	int3
   1213a:	int3
   1213b:	int3
   1213c:	int3
   1213d:	int3
   1213e:	int3
   1213f:	int3

0000000000012140 <decrypt.a4c9ca45bd6edd7e@@Base>:
   12140:	movaps xmm0,XMMWORD PTR [rip+0xd959]        # 1faa0 <dlopen@plt+0x3490>
   12147:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff4b52]        # 6ca0 <decrypt.cb877afcdd0c01fb@@Base-0x3c30>
   1214e:	movaps XMMWORD PTR [rip+0xd94b],xmm0        # 1faa0 <dlopen@plt+0x3490>
   12155:	xor    BYTE PTR [rip+0xd954],0xc4        # 1fab0 <dlopen@plt+0x34a0>
   1215c:	ret
   1215d:	int3
   1215e:	int3
   1215f:	int3

0000000000012160 <decrypt.2d1d167f64b72080@@Base>:
   12160:	movaps xmm0,XMMWORD PTR [rip+0xd919]        # 1fa80 <dlopen@plt+0x3470>
   12167:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff5142]        # 72b0 <decrypt.cb877afcdd0c01fb@@Base-0x3620>
   1216e:	movaps XMMWORD PTR [rip+0xd90b],xmm0        # 1fa80 <dlopen@plt+0x3470>
   12175:	xor    BYTE PTR [rip+0xd914],0x50        # 1fa90 <dlopen@plt+0x3480>
   1217c:	xor    BYTE PTR [rip+0xd90e],0x50        # 1fa91 <dlopen@plt+0x3481>
   12183:	xor    BYTE PTR [rip+0xd908],0x50        # 1fa92 <dlopen@plt+0x3482>
   1218a:	xor    BYTE PTR [rip+0xd902],0x50        # 1fa93 <dlopen@plt+0x3483>
   12191:	xor    BYTE PTR [rip+0xd8fc],0x50        # 1fa94 <dlopen@plt+0x3484>
   12198:	xor    BYTE PTR [rip+0xd8f6],0x50        # 1fa95 <dlopen@plt+0x3485>
   1219f:	xor    BYTE PTR [rip+0xd8f0],0x50        # 1fa96 <dlopen@plt+0x3486>
   121a6:	ret
   121a7:	int3
   121a8:	int3
   121a9:	int3
   121aa:	int3
   121ab:	int3
   121ac:	int3
   121ad:	int3
   121ae:	int3
   121af:	int3

00000000000121b0 <decrypt.a2f23f860edb74@@Base>:
   121b0:	movaps xmm0,XMMWORD PTR [rip+0xd8a9]        # 1fa60 <dlopen@plt+0x3450>
   121b7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff51a2]        # 7360 <decrypt.cb877afcdd0c01fb@@Base-0x3570>
   121be:	movaps XMMWORD PTR [rip+0xd89b],xmm0        # 1fa60 <dlopen@plt+0x3450>
   121c5:	xor    BYTE PTR [rip+0xd8a4],0x7b        # 1fa70 <dlopen@plt+0x3460>
   121cc:	xor    BYTE PTR [rip+0xd89e],0x7b        # 1fa71 <dlopen@plt+0x3461>
   121d3:	ret
   121d4:	int3
   121d5:	int3
   121d6:	int3
   121d7:	int3
   121d8:	int3
   121d9:	int3
   121da:	int3
   121db:	int3
   121dc:	int3
   121dd:	int3
   121de:	int3
   121df:	int3

00000000000121e0 <decrypt.c1ef42097a856648@@Base>:
   121e0:	movaps xmm0,XMMWORD PTR [rip+0xd859]        # 1fa40 <dlopen@plt+0x3430>
   121e7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff5032]        # 7220 <decrypt.cb877afcdd0c01fb@@Base-0x36b0>
   121ee:	movaps XMMWORD PTR [rip+0xd84b],xmm0        # 1fa40 <dlopen@plt+0x3430>
   121f5:	xor    BYTE PTR [rip+0xd854],0x10        # 1fa50 <dlopen@plt+0x3440>
   121fc:	xor    BYTE PTR [rip+0xd84e],0x10        # 1fa51 <dlopen@plt+0x3441>
   12203:	xor    BYTE PTR [rip+0xd848],0x10        # 1fa52 <dlopen@plt+0x3442>
   1220a:	xor    BYTE PTR [rip+0xd842],0x10        # 1fa53 <dlopen@plt+0x3443>
   12211:	xor    BYTE PTR [rip+0xd83c],0x10        # 1fa54 <dlopen@plt+0x3444>
   12218:	xor    BYTE PTR [rip+0xd836],0x10        # 1fa55 <dlopen@plt+0x3445>
   1221f:	ret

0000000000012220 <decrypt.b05cb32628a699e7@@Base>:
   12220:	movaps xmm0,XMMWORD PTR [rip+0xd7f9]        # 1fa20 <dlopen@plt+0x3410>
   12227:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff4a72]        # 6ca0 <decrypt.cb877afcdd0c01fb@@Base-0x3c30>
   1222e:	movaps XMMWORD PTR [rip+0xd7eb],xmm0        # 1fa20 <dlopen@plt+0x3410>
   12235:	movsd  xmm0,QWORD PTR [rip+0xd7f3]        # 1fa30 <dlopen@plt+0x3420>
   1223d:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff49cc]        # 6c10 <decrypt.cb877afcdd0c01fb@@Base-0x3cc0>
   12244:	movlps QWORD PTR [rip+0xd7e5],xmm0        # 1fa30 <dlopen@plt+0x3420>
   1224b:	xor    BYTE PTR [rip+0xd7e6],0xc4        # 1fa38 <dlopen@plt+0x3428>
   12252:	xor    BYTE PTR [rip+0xd7e0],0xc4        # 1fa39 <dlopen@plt+0x3429>
   12259:	xor    BYTE PTR [rip+0xd7da],0xc4        # 1fa3a <dlopen@plt+0x342a>
   12260:	xor    BYTE PTR [rip+0xd7d4],0xc4        # 1fa3b <dlopen@plt+0x342b>
   12267:	xor    BYTE PTR [rip+0xd7ce],0xc4        # 1fa3c <dlopen@plt+0x342c>
   1226e:	xor    BYTE PTR [rip+0xd7c8],0xc4        # 1fa3d <dlopen@plt+0x342d>
   12275:	xor    BYTE PTR [rip+0xd7c2],0xc4        # 1fa3e <dlopen@plt+0x342e>
   1227c:	ret
   1227d:	int3
   1227e:	int3
   1227f:	int3

0000000000012280 <decrypt.81d8f942298de1c4@@Base>:
   12280:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff4949]        # 6bd0 <decrypt.cb877afcdd0c01fb@@Base-0x3d00>
   12287:	movaps xmm1,XMMWORD PTR [rip+0xd762]        # 1f9f0 <dlopen@plt+0x33e0>
   1228e:	xorps  xmm1,xmm0
   12291:	movaps XMMWORD PTR [rip+0xd758],xmm1        # 1f9f0 <dlopen@plt+0x33e0>
   12298:	xorps  xmm0,XMMWORD PTR [rip+0xd761]        # 1fa00 <dlopen@plt+0x33f0>
   1229f:	movaps XMMWORD PTR [rip+0xd75a],xmm0        # 1fa00 <dlopen@plt+0x33f0>
   122a6:	xor    BYTE PTR [rip+0xd763],0x62        # 1fa10 <dlopen@plt+0x3400>
   122ad:	xor    BYTE PTR [rip+0xd75d],0x62        # 1fa11 <dlopen@plt+0x3401>
   122b4:	xor    BYTE PTR [rip+0xd757],0x62        # 1fa12 <dlopen@plt+0x3402>
   122bb:	xor    BYTE PTR [rip+0xd751],0x62        # 1fa13 <dlopen@plt+0x3403>
   122c2:	xor    BYTE PTR [rip+0xd74b],0x62        # 1fa14 <dlopen@plt+0x3404>
   122c9:	ret
   122ca:	int3
   122cb:	int3
   122cc:	int3
   122cd:	int3
   122ce:	int3
   122cf:	int3

00000000000122d0 <decrypt.a303d2587b1a766a@@Base>:
   122d0:	movaps xmm0,XMMWORD PTR [rip+0xd6f9]        # 1f9d0 <dlopen@plt+0x33c0>
   122d7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff5142]        # 7420 <decrypt.cb877afcdd0c01fb@@Base-0x34b0>
   122de:	movaps XMMWORD PTR [rip+0xd6eb],xmm0        # 1f9d0 <dlopen@plt+0x33c0>
   122e5:	xor    BYTE PTR [rip+0xd6f4],0x4        # 1f9e0 <dlopen@plt+0x33d0>
   122ec:	xor    BYTE PTR [rip+0xd6ee],0x4        # 1f9e1 <dlopen@plt+0x33d1>
   122f3:	xor    BYTE PTR [rip+0xd6e8],0x4        # 1f9e2 <dlopen@plt+0x33d2>
   122fa:	xor    BYTE PTR [rip+0xd6e2],0x4        # 1f9e3 <dlopen@plt+0x33d3>
   12301:	xor    BYTE PTR [rip+0xd6dc],0x4        # 1f9e4 <dlopen@plt+0x33d4>
   12308:	xor    BYTE PTR [rip+0xd6d6],0x4        # 1f9e5 <dlopen@plt+0x33d5>
   1230f:	ret

0000000000012310 <decrypt.58b0471c635f25c6@@Base>:
   12310:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff49c9]        # 6ce0 <decrypt.cb877afcdd0c01fb@@Base-0x3bf0>
   12317:	movaps xmm1,XMMWORD PTR [rip+0xd672]        # 1f990 <dlopen@plt+0x3380>
   1231e:	xorps  xmm1,xmm0
   12321:	movaps XMMWORD PTR [rip+0xd668],xmm1        # 1f990 <dlopen@plt+0x3380>
   12328:	movaps xmm1,XMMWORD PTR [rip+0xd671]        # 1f9a0 <dlopen@plt+0x3390>
   1232f:	xorps  xmm1,xmm0
   12332:	movaps XMMWORD PTR [rip+0xd667],xmm1        # 1f9a0 <dlopen@plt+0x3390>
   12339:	xorps  xmm0,XMMWORD PTR [rip+0xd670]        # 1f9b0 <dlopen@plt+0x33a0>
   12340:	movaps XMMWORD PTR [rip+0xd669],xmm0        # 1f9b0 <dlopen@plt+0x33a0>
   12347:	xor    BYTE PTR [rip+0xd672],0x6c        # 1f9c0 <dlopen@plt+0x33b0>
   1234e:	ret
   1234f:	int3

0000000000012350 <decrypt.dc03f8e855cf5caa@@Base>:
   12350:	xor    BYTE PTR [rip+0xd625],0x45        # 1f97c <dlopen@plt+0x336c>
   12357:	xor    BYTE PTR [rip+0xd61f],0x45        # 1f97d <dlopen@plt+0x336d>
   1235e:	xor    BYTE PTR [rip+0xd619],0x45        # 1f97e <dlopen@plt+0x336e>
   12365:	xor    BYTE PTR [rip+0xd613],0x45        # 1f97f <dlopen@plt+0x336f>
   1236c:	xor    BYTE PTR [rip+0xd60d],0x45        # 1f980 <dlopen@plt+0x3370>
   12373:	xor    BYTE PTR [rip+0xd607],0x45        # 1f981 <dlopen@plt+0x3371>
   1237a:	xor    BYTE PTR [rip+0xd601],0x45        # 1f982 <dlopen@plt+0x3372>
   12381:	xor    BYTE PTR [rip+0xd5fb],0x45        # 1f983 <dlopen@plt+0x3373>
   12388:	xor    BYTE PTR [rip+0xd5f5],0x45        # 1f984 <dlopen@plt+0x3374>
   1238f:	xor    BYTE PTR [rip+0xd5ef],0x45        # 1f985 <dlopen@plt+0x3375>
   12396:	xor    BYTE PTR [rip+0xd5e9],0x45        # 1f986 <dlopen@plt+0x3376>
   1239d:	xor    BYTE PTR [rip+0xd5e3],0x45        # 1f987 <dlopen@plt+0x3377>
   123a4:	xor    BYTE PTR [rip+0xd5dd],0x45        # 1f988 <dlopen@plt+0x3378>
   123ab:	xor    BYTE PTR [rip+0xd5d7],0x45        # 1f989 <dlopen@plt+0x3379>
   123b2:	xor    BYTE PTR [rip+0xd5d1],0x45        # 1f98a <dlopen@plt+0x337a>
   123b9:	ret
   123ba:	int3
   123bb:	int3
   123bc:	int3
   123bd:	int3
   123be:	int3
   123bf:	int3

00000000000123c0 <decrypt.88dbbb98f0e0a341@@Base>:
   123c0:	movaps xmm0,XMMWORD PTR [rip+0xd599]        # 1f960 <dlopen@plt+0x3350>
   123c7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff5012]        # 73e0 <decrypt.cb877afcdd0c01fb@@Base-0x34f0>
   123ce:	movaps XMMWORD PTR [rip+0xd58b],xmm0        # 1f960 <dlopen@plt+0x3350>
   123d5:	xor    BYTE PTR [rip+0xd594],0x85        # 1f970 <dlopen@plt+0x3360>
   123dc:	xor    BYTE PTR [rip+0xd58e],0x85        # 1f971 <dlopen@plt+0x3361>
   123e3:	xor    BYTE PTR [rip+0xd588],0x85        # 1f972 <dlopen@plt+0x3362>
   123ea:	xor    BYTE PTR [rip+0xd582],0x85        # 1f973 <dlopen@plt+0x3363>
   123f1:	xor    BYTE PTR [rip+0xd57c],0x85        # 1f974 <dlopen@plt+0x3364>
   123f8:	xor    BYTE PTR [rip+0xd576],0x85        # 1f975 <dlopen@plt+0x3365>
   123ff:	xor    BYTE PTR [rip+0xd570],0x85        # 1f976 <dlopen@plt+0x3366>
   12406:	xor    BYTE PTR [rip+0xd56a],0x85        # 1f977 <dlopen@plt+0x3367>
   1240d:	xor    BYTE PTR [rip+0xd564],0x85        # 1f978 <dlopen@plt+0x3368>
   12414:	xor    BYTE PTR [rip+0xd55e],0x85        # 1f979 <dlopen@plt+0x3369>
   1241b:	xor    BYTE PTR [rip+0xd558],0x85        # 1f97a <dlopen@plt+0x336a>
   12422:	xor    BYTE PTR [rip+0xd552],0x85        # 1f97b <dlopen@plt+0x336b>
   12429:	ret
   1242a:	int3
   1242b:	int3
   1242c:	int3
   1242d:	int3
   1242e:	int3
   1242f:	int3

0000000000012430 <decrypt.b26ec844c33efb8f@@Base>:
   12430:	xor    BYTE PTR [rip+0xd516],0x39        # 1f94d <dlopen@plt+0x333d>
   12437:	xor    BYTE PTR [rip+0xd510],0x39        # 1f94e <dlopen@plt+0x333e>
   1243e:	xor    BYTE PTR [rip+0xd50a],0x39        # 1f94f <dlopen@plt+0x333f>
   12445:	xor    BYTE PTR [rip+0xd504],0x39        # 1f950 <dlopen@plt+0x3340>
   1244c:	xor    BYTE PTR [rip+0xd4fe],0x39        # 1f951 <dlopen@plt+0x3341>
   12453:	xor    BYTE PTR [rip+0xd4f8],0x39        # 1f952 <dlopen@plt+0x3342>
   1245a:	xor    BYTE PTR [rip+0xd4f2],0x39        # 1f953 <dlopen@plt+0x3343>
   12461:	xor    BYTE PTR [rip+0xd4ec],0x39        # 1f954 <dlopen@plt+0x3344>
   12468:	xor    BYTE PTR [rip+0xd4e6],0x39        # 1f955 <dlopen@plt+0x3345>
   1246f:	ret

0000000000012470 <decrypt.b4aadfab661ad7df@@Base>:
   12470:	movaps xmm0,XMMWORD PTR [rip+0xd4b9]        # 1f930 <dlopen@plt+0x3320>
   12477:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff47d2]        # 6c50 <decrypt.cb877afcdd0c01fb@@Base-0x3c80>
   1247e:	movaps XMMWORD PTR [rip+0xd4ab],xmm0        # 1f930 <dlopen@plt+0x3320>
   12485:	xor    BYTE PTR [rip+0xd4b4],0x65        # 1f940 <dlopen@plt+0x3330>
   1248c:	xor    BYTE PTR [rip+0xd4ae],0x65        # 1f941 <dlopen@plt+0x3331>
   12493:	xor    BYTE PTR [rip+0xd4a8],0x65        # 1f942 <dlopen@plt+0x3332>
   1249a:	xor    BYTE PTR [rip+0xd4a2],0x65        # 1f943 <dlopen@plt+0x3333>
   124a1:	xor    BYTE PTR [rip+0xd49c],0x65        # 1f944 <dlopen@plt+0x3334>
   124a8:	xor    BYTE PTR [rip+0xd496],0x65        # 1f945 <dlopen@plt+0x3335>
   124af:	xor    BYTE PTR [rip+0xd490],0x65        # 1f946 <dlopen@plt+0x3336>
   124b6:	xor    BYTE PTR [rip+0xd48a],0x65        # 1f947 <dlopen@plt+0x3337>
   124bd:	xor    BYTE PTR [rip+0xd484],0x65        # 1f948 <dlopen@plt+0x3338>
   124c4:	xor    BYTE PTR [rip+0xd47e],0x65        # 1f949 <dlopen@plt+0x3339>
   124cb:	xor    BYTE PTR [rip+0xd478],0x65        # 1f94a <dlopen@plt+0x333a>
   124d2:	xor    BYTE PTR [rip+0xd472],0x65        # 1f94b <dlopen@plt+0x333b>
   124d9:	xor    BYTE PTR [rip+0xd46c],0x65        # 1f94c <dlopen@plt+0x333c>
   124e0:	ret
   124e1:	int3
   124e2:	int3
   124e3:	int3
   124e4:	int3
   124e5:	int3
   124e6:	int3
   124e7:	int3
   124e8:	int3
   124e9:	int3
   124ea:	int3
   124eb:	int3
   124ec:	int3
   124ed:	int3
   124ee:	int3
   124ef:	int3
   124f0:	push   rbp
   124f1:	push   r15
   124f3:	push   r14
   124f5:	push   r13
   124f7:	push   r12
   124f9:	push   rbx
   124fa:	sub    rsp,0x28
   124fe:	mov    rbx,rdi
   12501:	mov    al,BYTE PTR [rip+0xe63d]        # 20b44 <dlopen@plt+0x4534>
   12507:	mov    BYTE PTR [rsp+0xf],al
   1250b:	mov    eax,0x37113260
   12510:	lea    r15,[rip+0xd5fd]        # 1fb14 <dlopen@plt+0x3504>
   12517:	lea    r13,[rip+0xd5c2]        # 1fae0 <dlopen@plt+0x34d0>
   1251e:	lea    r12,[rip+0xd63b]        # 1fb60 <dlopen@plt+0x3550>
   12525:	lea    r14,[rip+0xd614]        # 1fb40 <dlopen@plt+0x3530>
   1252c:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   1252e:	mov    rax,QWORD PTR [rbx]
   12531:	mov    rdi,rbx
   12534:	call   QWORD PTR [rax+0x88]
   1253a:	mov    eax,0xa0725376
   1253f:	nop
   12540:	cmp    eax,0x20f56b7b
   12545:	jg     12590 <decrypt.b4aadfab661ad7df@@Base+0x120>
   12547:	cmp    eax,0xcac3c08e
   1254c:	jg     125d0 <decrypt.b4aadfab661ad7df@@Base+0x160>
   12552:	cmp    eax,0xa0725376
   12557:	je     12682 <decrypt.b4aadfab661ad7df@@Base+0x212>
   1255d:	cmp    eax,0xa668f238
   12562:	je     1252e <decrypt.b4aadfab661ad7df@@Base+0xbe>
   12564:	cmp    eax,0xc5c22109
   12569:	jne    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   1256b:	mov    rsi,QWORD PTR [rsp+0x20]
   12570:	mov    rax,QWORD PTR [rbx]
   12573:	mov    rdi,rbx
   12576:	call   QWORD PTR [rax+0xa8]
   1257c:	mov    QWORD PTR [rip+0xe625],rax        # 20ba8 <dlopen@plt+0x4598>
   12583:	mov    eax,0x4323abc3
   12588:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   1258a:	nop    WORD PTR [rax+rax*1+0x0]
   12590:	cmp    eax,0x4a4d9dfc
   12595:	jg     12613 <decrypt.b4aadfab661ad7df@@Base+0x1a3>
   12597:	cmp    eax,0x20f56b7c
   1259c:	je     1268c <decrypt.b4aadfab661ad7df@@Base+0x21c>
   125a2:	cmp    eax,0x37113260
   125a7:	je     127e9 <decrypt.b4aadfab661ad7df@@Base+0x379>
   125ad:	cmp    eax,0x4323abc3
   125b2:	jne    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   125b4:	cmp    QWORD PTR [rip+0xe58c],0x0        # 20b48 <dlopen@plt+0x4538>
   125bc:	setne  BYTE PTR [rip+0xe5ed]        # 20bb0 <dlopen@plt+0x45a0>
   125c3:	mov    eax,0xa0725376
   125c8:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   125cd:	nop    DWORD PTR [rax]
   125d0:	cmp    eax,0xcac3c08f
   125d5:	je     12800 <decrypt.b4aadfab661ad7df@@Base+0x390>
   125db:	cmp    eax,0xdcd13700
   125e0:	je     12834 <decrypt.b4aadfab661ad7df@@Base+0x3c4>
   125e6:	cmp    eax,0xfa9f92e4
   125eb:	jne    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   125f1:	mov    rsi,QWORD PTR [rsp+0x18]
   125f6:	mov    rax,QWORD PTR [rbx]
   125f9:	mov    rdi,rbx
   125fc:	call   QWORD PTR [rax+0xa8]
   12602:	mov    QWORD PTR [rip+0xe557],rax        # 20b60 <dlopen@plt+0x4550>
   12609:	mov    eax,0x20f56b7c
   1260e:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   12613:	cmp    eax,0x4a4d9dfd
   12618:	je     1252e <decrypt.b4aadfab661ad7df@@Base+0xbe>
   1261e:	cmp    eax,0x4b4efcb1
   12623:	jne    12885 <decrypt.b4aadfab661ad7df@@Base+0x415>
   12629:	mov    rax,QWORD PTR [rbx]
   1262c:	mov    rdi,rbx
   1262f:	lea    rsi,[rip+0xd56a]        # 1fba0 <dlopen@plt+0x3590>
   12636:	call   QWORD PTR [rax+0x30]
   12639:	mov    rbp,QWORD PTR [rbx]
   1263c:	mov    rdi,rbx
   1263f:	mov    rsi,rax
   12642:	lea    rdx,[rip+0xd543]        # 1fb8c <dlopen@plt+0x357c>
   12649:	mov    rcx,r12
   1264c:	call   QWORD PTR [rbp+0x108]
   12652:	mov    QWORD PTR [rip+0xe4ff],rax        # 20b58 <dlopen@plt+0x4548>
   12659:	mov    rax,QWORD PTR [rbx]
   1265c:	mov    rdi,rbx
   1265f:	mov    rsi,r14
   12662:	call   QWORD PTR [rax+0x30]
   12665:	mov    QWORD PTR [rsp+0x18],rax
   1266a:	cmp    QWORD PTR [rsp+0x18],0x0
   12670:	mov    eax,0xfa9f92e4
   12675:	mov    ecx,0x20f56b7c
   1267a:	cmove  eax,ecx
   1267d:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   12682:	mov    eax,0x75cb27e8
   12687:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   1268c:	mov    rsi,QWORD PTR [rip+0xe4cd]        # 20b60 <dlopen@plt+0x4550>
   12693:	mov    rax,QWORD PTR [rbx]
   12696:	mov    rdi,rbx
   12699:	lea    rdx,[rip+0xd496]        # 1fb36 <dlopen@plt+0x3526>
   126a0:	lea    rcx,[rip+0xd479]        # 1fb20 <dlopen@plt+0x3510>
   126a7:	call   QWORD PTR [rax+0x388]
   126ad:	mov    QWORD PTR [rip+0xe4b4],rax        # 20b68 <dlopen@plt+0x4558>
   126b4:	mov    rsi,QWORD PTR [rip+0xe4a5]        # 20b60 <dlopen@plt+0x4550>
   126bb:	mov    rax,QWORD PTR [rbx]
   126be:	mov    rdi,rbx
   126c1:	lea    rdx,[rip+0xd450]        # 1fb18 <dlopen@plt+0x3508>
   126c8:	mov    rcx,r15
   126cb:	call   QWORD PTR [rax+0x108]
   126d1:	mov    QWORD PTR [rip+0xe498],rax        # 20b70 <dlopen@plt+0x4560>
   126d8:	mov    rsi,QWORD PTR [rip+0xe481]        # 20b60 <dlopen@plt+0x4550>
   126df:	mov    rax,QWORD PTR [rbx]
   126e2:	mov    rdi,rbx
   126e5:	lea    rdx,[rip+0xd414]        # 1fb00 <dlopen@plt+0x34f0>
   126ec:	mov    rcx,r13
   126ef:	call   QWORD PTR [rax+0x108]
   126f5:	mov    QWORD PTR [rip+0xe47c],rax        # 20b78 <dlopen@plt+0x4568>
   126fc:	mov    rsi,QWORD PTR [rip+0xe45d]        # 20b60 <dlopen@plt+0x4550>
   12703:	mov    rax,QWORD PTR [rbx]
   12706:	mov    rdi,rbx
   12709:	lea    rdx,[rip+0xd3c0]        # 1fad0 <dlopen@plt+0x34c0>
   12710:	lea    rcx,[rip+0xd3b4]        # 1facb <dlopen@plt+0x34bb>
   12717:	call   QWORD PTR [rax+0x108]
   1271d:	mov    QWORD PTR [rip+0xe45c],rax        # 20b80 <dlopen@plt+0x4570>
   12724:	mov    rsi,QWORD PTR [rip+0xe435]        # 20b60 <dlopen@plt+0x4550>
   1272b:	mov    rax,QWORD PTR [rbx]
   1272e:	mov    rdi,rbx
   12731:	lea    rdx,[rip+0xd387]        # 1fabf <dlopen@plt+0x34af>
   12738:	mov    rcx,r13
   1273b:	call   QWORD PTR [rax+0x108]
   12741:	mov    QWORD PTR [rip+0xe440],rax        # 20b88 <dlopen@plt+0x4578>
   12748:	mov    rsi,QWORD PTR [rip+0xe411]        # 20b60 <dlopen@plt+0x4550>
   1274f:	mov    rax,QWORD PTR [rbx]
   12752:	mov    rdi,rbx
   12755:	lea    rdx,[rip+0xd355]        # 1fab1 <dlopen@plt+0x34a1>
   1275c:	mov    rcx,r15
   1275f:	call   QWORD PTR [rax+0x108]
   12765:	mov    QWORD PTR [rip+0xe424],rax        # 20b90 <dlopen@plt+0x4580>
   1276c:	mov    rsi,QWORD PTR [rip+0xe3ed]        # 20b60 <dlopen@plt+0x4550>
   12773:	mov    rax,QWORD PTR [rbx]
   12776:	mov    rdi,rbx
   12779:	lea    rdx,[rip+0xd320]        # 1faa0 <dlopen@plt+0x3490>
   12780:	lea    rcx,[rip+0xd2f9]        # 1fa80 <dlopen@plt+0x3470>
   12787:	call   QWORD PTR [rax+0x108]
   1278d:	mov    QWORD PTR [rip+0xe404],rax        # 20b98 <dlopen@plt+0x4588>
   12794:	mov    rsi,QWORD PTR [rip+0xe3c5]        # 20b60 <dlopen@plt+0x4550>
   1279b:	mov    rax,QWORD PTR [rbx]
   1279e:	mov    rdi,rbx
   127a1:	lea    rdx,[rip+0xd2b8]        # 1fa60 <dlopen@plt+0x3450>
   127a8:	lea    rcx,[rip+0xd291]        # 1fa40 <dlopen@plt+0x3430>
   127af:	call   QWORD PTR [rax+0x108]
   127b5:	mov    QWORD PTR [rip+0xe3e4],rax        # 20ba0 <dlopen@plt+0x4590>
   127bc:	mov    rax,QWORD PTR [rbx]
   127bf:	mov    rdi,rbx
   127c2:	lea    rsi,[rip+0xd257]        # 1fa20 <dlopen@plt+0x3410>
   127c9:	call   QWORD PTR [rax+0x30]
   127cc:	mov    QWORD PTR [rsp+0x20],rax
   127d1:	cmp    QWORD PTR [rsp+0x20],0x0
   127d7:	mov    eax,0xc5c22109
   127dc:	mov    ecx,0x4323abc3
   127e1:	cmove  eax,ecx
   127e4:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   127e9:	cmp    BYTE PTR [rsp+0xf],0x0
   127ee:	mov    eax,0xcac3c08f
   127f3:	mov    ecx,0x75cb27e8
   127f8:	cmovne eax,ecx
   127fb:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   12800:	mov    BYTE PTR [rip+0xe33d],0x1        # 20b44 <dlopen@plt+0x4534>
   12807:	mov    rax,QWORD PTR [rbx]
   1280a:	mov    rdi,rbx
   1280d:	lea    rsi,[rip+0xd3ec]        # 1fc00 <dlopen@plt+0x35f0>
   12814:	call   QWORD PTR [rax+0x30]
   12817:	mov    QWORD PTR [rsp+0x10],rax
   1281c:	cmp    QWORD PTR [rsp+0x10],0x0
   12822:	mov    eax,0xdcd13700
   12827:	mov    ecx,0x4a4d9dfd
   1282c:	cmove  eax,ecx
   1282f:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   12834:	mov    rsi,QWORD PTR [rsp+0x10]
   12839:	mov    rax,QWORD PTR [rbx]
   1283c:	mov    rdi,rbx
   1283f:	call   QWORD PTR [rax+0xa8]
   12845:	mov    QWORD PTR [rip+0xe2fc],rax        # 20b48 <dlopen@plt+0x4538>
   1284c:	mov    rbp,QWORD PTR [rbx]
   1284f:	mov    rdi,rbx
   12852:	mov    rsi,rax
   12855:	lea    rdx,[rip+0xd38d]        # 1fbe9 <dlopen@plt+0x35d9>
   1285c:	lea    rcx,[rip+0xd35d]        # 1fbc0 <dlopen@plt+0x35b0>
   12863:	call   QWORD PTR [rbp+0x388]
   12869:	mov    QWORD PTR [rip+0xe2e0],rax        # 20b50 <dlopen@plt+0x4540>
   12870:	test   rax,rax
   12873:	mov    eax,0x4b4efcb1
   12878:	mov    ecx,0xa668f238
   1287d:	cmove  eax,ecx
   12880:	jmp    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   12885:	cmp    eax,0x75cb27e8
   1288a:	jne    12540 <decrypt.b4aadfab661ad7df@@Base+0xd0>
   12890:	add    rsp,0x28
   12894:	pop    rbx
   12895:	pop    r12
   12897:	pop    r13
   12899:	pop    r14
   1289b:	pop    r15
   1289d:	pop    rbp
   1289e:	ret
   1289f:	int3
   128a0:	push   rbp
   128a1:	push   r15
   128a3:	push   r14
   128a5:	push   r13
   128a7:	push   r12
   128a9:	push   rbx
   128aa:	sub    rsp,0x48
   128ae:	cmp    BYTE PTR [rip+0xe2fb],0x0        # 20bb0 <dlopen@plt+0x45a0>
   128b5:	setne  BYTE PTR [rsp+0xe]
   128ba:	mov    QWORD PTR [rsp+0x40],rsi
   128bf:	test   rsi,rsi
   128c2:	mov    eax,0x4a368ad3
   128c7:	mov    ebx,0xc842875f
   128cc:	cmove  ebx,eax
   128cf:	mov    DWORD PTR [rsp+0x1c],r8d
   128d4:	mov    QWORD PTR [rsp+0x38],rcx
   128d9:	mov    QWORD PTR [rsp+0x30],rdx
   128de:	mov    rbp,rdi
   128e1:	mov    eax,0xe8560933
   128e6:	cs nop WORD PTR [rax+rax*1+0x0]
   128f0:	cmp    eax,0x2b6d0da5
   128f5:	jle    12920 <decrypt.b4aadfab661ad7df@@Base+0x4b0>
   128f7:	cmp    eax,0x4a368ad2
   128fc:	jg     129a0 <decrypt.b4aadfab661ad7df@@Base+0x530>
   12902:	cmp    eax,0x2b6d0da6
   12907:	je     12b0a <decrypt.b4aadfab661ad7df@@Base+0x69a>
   1290d:	cmp    eax,0x3a05a565
   12912:	jne    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   12914:	jmp    12bec <decrypt.b4aadfab661ad7df@@Base+0x77c>
   12919:	nop    DWORD PTR [rax+0x0]
   12920:	cmp    eax,0xc842875f
   12925:	je     12b21 <decrypt.b4aadfab661ad7df@@Base+0x6b1>
   1292b:	cmp    eax,0xe8560933
   12930:	je     12b40 <decrypt.b4aadfab661ad7df@@Base+0x6d0>
   12936:	cmp    eax,0x168a53e2
   1293b:	jne    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   1293d:	mov    rsi,QWORD PTR [rip+0xe21c]        # 20b60 <dlopen@plt+0x4550>
   12944:	mov    rdx,QWORD PTR [rip+0xe21d]        # 20b68 <dlopen@plt+0x4558>
   1294b:	mov    rdi,rbp
   1294e:	xor    eax,eax
   12950:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   12955:	mov    QWORD PTR [rsp+0x10],rax
   1295a:	mov    rax,QWORD PTR [rbp+0x0]
   1295e:	mov    rdi,rbp
   12961:	lea    rsi,[rip+0xd088]        # 1f9f0 <dlopen@plt+0x33e0>
   12968:	call   QWORD PTR [rax+0x538]
   1296e:	mov    QWORD PTR [rsp+0x20],rax
   12973:	mov    rdx,QWORD PTR [rip+0xe1fe]        # 20b78 <dlopen@plt+0x4568>
   1297a:	mov    rsi,QWORD PTR [rsp+0x10]
   1297f:	mov    rcx,QWORD PTR [rsp+0x20]
   12984:	mov    rdi,rbp
   12987:	xor    eax,eax
   12989:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   1298e:	xor    r13d,r13d
   12991:	mov    eax,ebx
   12993:	jmp    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   12998:	nop    DWORD PTR [rax+rax*1+0x0]
   129a0:	cmp    eax,0x4a368ad3
   129a5:	je     12b57 <decrypt.b4aadfab661ad7df@@Base+0x6e7>
   129ab:	cmp    eax,0x5f915d50
   129b0:	jne    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   129b6:	mov    rdx,QWORD PTR [rip+0xe1cb]        # 20b88 <dlopen@plt+0x4578>
   129bd:	mov    rsi,QWORD PTR [rsp+0x10]
   129c2:	mov    rdi,rbp
   129c5:	mov    rcx,r13
   129c8:	xor    eax,eax
   129ca:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   129cf:	mov    rax,QWORD PTR [rbp+0x0]
   129d3:	mov    rdi,rbp
   129d6:	mov    rsi,QWORD PTR [rsp+0x38]
   129db:	call   QWORD PTR [rax+0x538]
   129e1:	mov    r14,rax
   129e4:	mov    rdx,QWORD PTR [rip+0xe19d]        # 20b88 <dlopen@plt+0x4578>
   129eb:	mov    rsi,QWORD PTR [rsp+0x10]
   129f0:	mov    rdi,rbp
   129f3:	mov    rcx,rax
   129f6:	xor    eax,eax
   129f8:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   129fd:	mov    rax,QWORD PTR [rbp+0x0]
   12a01:	mov    rdi,rbp
   12a04:	mov    rsi,QWORD PTR [rsp+0x30]
   12a09:	call   QWORD PTR [rax+0x538]
   12a0f:	mov    r15,rax
   12a12:	mov    rdx,QWORD PTR [rip+0xe16f]        # 20b88 <dlopen@plt+0x4578>
   12a19:	mov    rsi,QWORD PTR [rsp+0x10]
   12a1e:	mov    rdi,rbp
   12a21:	mov    rcx,rax
   12a24:	xor    eax,eax
   12a26:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   12a2b:	mov    rdx,QWORD PTR [rip+0xe14e]        # 20b80 <dlopen@plt+0x4570>
   12a32:	mov    rsi,QWORD PTR [rsp+0x10]
   12a37:	mov    rdi,rbp
   12a3a:	mov    ecx,DWORD PTR [rsp+0x1c]
   12a3e:	xor    eax,eax
   12a40:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   12a45:	mov    r12,QWORD PTR [rsp+0x10]
   12a4a:	mov    rdi,rbp
   12a4d:	xor    esi,esi
   12a4f:	call   12c90 <decrypt.b4aadfab661ad7df@@Base+0x820>
   12a54:	mov    QWORD PTR [rsp+0x28],rax
   12a59:	cmp    QWORD PTR [rsp+0x28],0x0
   12a5f:	setne  BYTE PTR [rsp+0xf]
   12a64:	mov    eax,0x2c3adff4
   12a69:	nop    DWORD PTR [rax+0x0]
   12a70:	cmp    eax,0xf49a9f8a
   12a75:	jg     12ac0 <decrypt.b4aadfab661ad7df@@Base+0x650>
   12a77:	cmp    eax,0xa6c2a4a8
   12a7c:	je     12ae6 <decrypt.b4aadfab661ad7df@@Base+0x676>
   12a7e:	cmp    eax,0xa9237bd8
   12a83:	jne    12a70 <decrypt.b4aadfab661ad7df@@Base+0x600>
   12a85:	mov    rsi,QWORD PTR [rsp+0x28]
   12a8a:	mov    DWORD PTR [rsp],0x1
   12a91:	mov    rdi,rbp
   12a94:	mov    edx,0x2711
   12a99:	mov    rcx,r12
   12a9c:	xor    r8d,r8d
   12a9f:	mov    r9d,0x1
   12aa5:	call   13110 <decrypt.b4aadfab661ad7df@@Base+0xca0>
   12aaa:	mov    eax,0xf49a9f8b
   12aaf:	jmp    12a70 <decrypt.b4aadfab661ad7df@@Base+0x600>
   12ab1:	cs nop WORD PTR [rax+rax*1+0x0]
   12abb:	nop    DWORD PTR [rax+rax*1+0x0]
   12ac0:	cmp    eax,0xf49a9f8b
   12ac5:	je     12b78 <decrypt.b4aadfab661ad7df@@Base+0x708>
   12acb:	cmp    eax,0x2c3adff4
   12ad0:	jne    12a70 <decrypt.b4aadfab661ad7df@@Base+0x600>
   12ad2:	cmp    BYTE PTR [rsp+0xf],0x0
   12ad7:	mov    eax,0xa6c2a4a8
   12adc:	mov    ecx,0xa9237bd8
   12ae1:	cmovne eax,ecx
   12ae4:	jmp    12a70 <decrypt.b4aadfab661ad7df@@Base+0x600>
   12ae6:	mov    edi,0x6
   12aeb:	lea    rsi,[rip+0xcede]        # 1f9d0 <dlopen@plt+0x33c0>
   12af2:	lea    rdx,[rip+0xce83]        # 1f97c <dlopen@plt+0x336c>
   12af9:	xor    eax,eax
   12afb:	call   1c180 <__android_log_print@plt>
   12b00:	mov    eax,0xf49a9f8b
   12b05:	jmp    12a70 <decrypt.b4aadfab661ad7df@@Base+0x600>
   12b0a:	mov    rax,QWORD PTR [rbp+0x0]
   12b0e:	mov    rdi,rbp
   12b11:	call   QWORD PTR [rax+0x88]
   12b17:	mov    eax,0x5f915d50
   12b1c:	jmp    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   12b21:	mov    rax,QWORD PTR [rbp+0x0]
   12b25:	mov    rdi,rbp
   12b28:	mov    rsi,QWORD PTR [rsp+0x40]
   12b2d:	call   QWORD PTR [rax+0x538]
   12b33:	mov    r13,rax
   12b36:	mov    eax,0x4a368ad3
   12b3b:	jmp    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   12b40:	cmp    BYTE PTR [rsp+0xe],0x0
   12b45:	mov    eax,0x3a05a565
   12b4a:	mov    ecx,0x168a53e2
   12b4f:	cmovne eax,ecx
   12b52:	jmp    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   12b57:	mov    rax,QWORD PTR [rbp+0x0]
   12b5b:	mov    rdi,rbp
   12b5e:	call   QWORD PTR [rax+0x720]
   12b64:	test   al,al
   12b66:	mov    eax,0x2b6d0da6
   12b6b:	mov    ecx,0x5f915d50
   12b70:	cmove  eax,ecx
   12b73:	jmp    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   12b78:	mov    rdx,QWORD PTR [rip+0xdff1]        # 20b70 <dlopen@plt+0x4560>
   12b7f:	mov    rsi,QWORD PTR [rsp+0x10]
   12b84:	mov    rdi,rbp
   12b87:	xor    eax,eax
   12b89:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   12b8e:	mov    rax,QWORD PTR [rbp+0x0]
   12b92:	mov    rdi,rbp
   12b95:	mov    rsi,r15
   12b98:	call   QWORD PTR [rax+0xb8]
   12b9e:	mov    rax,QWORD PTR [rbp+0x0]
   12ba2:	mov    rdi,rbp
   12ba5:	mov    rsi,r14
   12ba8:	call   QWORD PTR [rax+0xb8]
   12bae:	mov    rax,QWORD PTR [rbp+0x0]
   12bb2:	mov    rdi,rbp
   12bb5:	mov    rsi,r13
   12bb8:	call   QWORD PTR [rax+0xb8]
   12bbe:	mov    rsi,QWORD PTR [rsp+0x20]
   12bc3:	mov    rax,QWORD PTR [rbp+0x0]
   12bc7:	mov    rdi,rbp
   12bca:	call   QWORD PTR [rax+0xb8]
   12bd0:	mov    rsi,QWORD PTR [rsp+0x10]
   12bd5:	mov    rax,QWORD PTR [rbp+0x0]
   12bd9:	mov    rdi,rbp
   12bdc:	call   QWORD PTR [rax+0xb8]
   12be2:	mov    eax,0x3a05a565
   12be7:	jmp    128f0 <decrypt.b4aadfab661ad7df@@Base+0x480>
   12bec:	add    rsp,0x48
   12bf0:	pop    rbx
   12bf1:	pop    r12
   12bf3:	pop    r13
   12bf5:	pop    r14
   12bf7:	pop    r15
   12bf9:	pop    rbp
   12bfa:	ret
   12bfb:	int3
   12bfc:	int3
   12bfd:	int3
   12bfe:	int3
   12bff:	int3
   12c00:	sub    rsp,0xd8
   12c07:	test   al,al
   12c09:	je     12c42 <decrypt.b4aadfab661ad7df@@Base+0x7d2>
   12c0b:	movaps XMMWORD PTR [rsp+0x50],xmm0
   12c10:	movaps XMMWORD PTR [rsp+0x60],xmm1
   12c15:	movaps XMMWORD PTR [rsp+0x70],xmm2
   12c1a:	movaps XMMWORD PTR [rsp+0x80],xmm3
   12c22:	movaps XMMWORD PTR [rsp+0x90],xmm4
   12c2a:	movaps XMMWORD PTR [rsp+0xa0],xmm5
   12c32:	movaps XMMWORD PTR [rsp+0xb0],xmm6
   12c3a:	movaps XMMWORD PTR [rsp+0xc0],xmm7
   12c42:	mov    QWORD PTR [rsp+0x38],rcx
   12c47:	mov    QWORD PTR [rsp+0x40],r8
   12c4c:	mov    QWORD PTR [rsp+0x48],r9
   12c51:	lea    rax,[rsp+0x20]
   12c56:	mov    QWORD PTR [rsp+0x10],rax
   12c5b:	lea    rax,[rsp+0xe0]
   12c63:	mov    QWORD PTR [rsp+0x8],rax
   12c68:	movabs rax,0x3000000018
   12c72:	mov    QWORD PTR [rsp],rax
   12c76:	mov    rax,QWORD PTR [rdi]
   12c79:	mov    rcx,rsp
   12c7c:	call   QWORD PTR [rax+0x1f0]
   12c82:	add    rsp,0xd8
   12c89:	ret
   12c8a:	int3
   12c8b:	int3
   12c8c:	int3
   12c8d:	int3
   12c8e:	int3
   12c8f:	int3
   12c90:	push   rbp
   12c91:	push   r15
   12c93:	push   r14
   12c95:	push   r13
   12c97:	push   r12
   12c99:	push   rbx
   12c9a:	sub    rsp,0x58
   12c9e:	mov    rax,QWORD PTR [rip+0xdf13]        # 20bb8 <dlopen@plt+0x45a8>
   12ca5:	mov    QWORD PTR [rsp+0x30],rax
   12caa:	cmp    QWORD PTR [rsp+0x30],0x0
   12cb0:	setne  BYTE PTR [rsp+0x16]
   12cb5:	mov    rbx,rdi
   12cb8:	test   esi,esi
   12cba:	mov    eax,0xd2c40223
   12cbf:	mov    ebp,0xf913c4a2
   12cc4:	cmovne ebp,eax
   12cc7:	mov    eax,0x427be763
   12ccc:	mov    r13d,0x817ab187
   12cd2:	lea    r15,[rip+0xcc57]        # 1f930 <dlopen@plt+0x3320>
   12cd9:	mov    r14d,0x1cff2a14
   12cdf:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12ce1:	cmp    eax,0x817ab187
   12ce6:	je     12ed6 <decrypt.b4aadfab661ad7df@@Base+0xa66>
   12cec:	cmp    eax,0x904d3680
   12cf1:	jne    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12cf3:	mov    rax,QWORD PTR [rbx]
   12cf6:	mov    rdi,rbx
   12cf9:	call   QWORD PTR [rax+0x88]
   12cff:	mov    eax,0x993c6d8d
   12d04:	cs nop WORD PTR [rax+rax*1+0x0]
   12d0e:	xchg   ax,ax
   12d10:	cmp    eax,0x10c3f430
   12d15:	jle    12d80 <decrypt.b4aadfab661ad7df@@Base+0x910>
   12d17:	cmp    eax,0x3d3c32a2
   12d1c:	jle    12dd0 <decrypt.b4aadfab661ad7df@@Base+0x960>
   12d22:	cmp    eax,0x6240eb91
   12d27:	jle    12e38 <decrypt.b4aadfab661ad7df@@Base+0x9c8>
   12d2d:	cmp    eax,0x6240eb92
   12d32:	je     12ef6 <decrypt.b4aadfab661ad7df@@Base+0xa86>
   12d38:	cmp    eax,0x71397be6
   12d3d:	je     12cf3 <decrypt.b4aadfab661ad7df@@Base+0x883>
   12d3f:	cmp    eax,0x7e8fd917
   12d44:	jne    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12d46:	mov    rdx,QWORD PTR [rip+0xde4b]        # 20b98 <dlopen@plt+0x4588>
   12d4d:	mov    rsi,QWORD PTR [rsp+0x20]
   12d52:	mov    rdi,rbx
   12d55:	xor    eax,eax
   12d57:	call   11c10 <decrypt.9b9a9e2b0a436510@@Base+0xc90>
   12d5c:	mov    QWORD PTR [rsp+0x48],rax
   12d61:	cmp    QWORD PTR [rsp+0x48],0x0
   12d67:	mov    eax,0xf0e8e169
   12d6c:	cmove  eax,r13d
   12d70:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12d72:	cs nop WORD PTR [rax+rax*1+0x0]
   12d7c:	nop    DWORD PTR [rax+0x0]
   12d80:	cmp    eax,0xd2c40222
   12d85:	jle    12e10 <decrypt.b4aadfab661ad7df@@Base+0x9a0>
   12d8b:	cmp    eax,0xf7736390
   12d90:	jg     12e65 <decrypt.b4aadfab661ad7df@@Base+0x9f5>
   12d96:	cmp    eax,0xd2c40223
   12d9b:	je     12fc6 <decrypt.b4aadfab661ad7df@@Base+0xb56>
   12da1:	cmp    eax,0xf0e8e169
   12da6:	jne    130f1 <decrypt.b4aadfab661ad7df@@Base+0xc81>
   12dac:	mov    rax,QWORD PTR [rip+0xde05]        # 20bb8 <dlopen@plt+0x45a8>
   12db3:	mov    QWORD PTR [rsp+0x50],rax
   12db8:	cmp    QWORD PTR [rsp+0x50],0x0
   12dbe:	mov    eax,0x37c47e9c
   12dc3:	mov    ecx,0xf7736391
   12dc8:	cmove  eax,ecx
   12dcb:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12dd0:	cmp    eax,0x37c47e9b
   12dd5:	jg     12e8a <decrypt.b4aadfab661ad7df@@Base+0xa1a>
   12ddb:	cmp    eax,0x10c3f431
   12de0:	je     13018 <decrypt.b4aadfab661ad7df@@Base+0xba8>
   12de6:	cmp    eax,0x1cff2a14
   12deb:	jne    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12df1:	cmp    BYTE PTR [rsp+0x17],0x0
   12df6:	mov    eax,0x3a124f3e
   12dfb:	cmove  eax,r13d
   12dff:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12e04:	cs nop WORD PTR [rax+rax*1+0x0]
   12e0e:	xchg   ax,ax
   12e10:	cmp    eax,0x993c6d8c
   12e15:	jle    12ce1 <decrypt.b4aadfab661ad7df@@Base+0x871>
   12e1b:	cmp    eax,0x993c6d8d
   12e20:	je     1303a <decrypt.b4aadfab661ad7df@@Base+0xbca>
   12e26:	cmp    eax,0xa998b877
   12e2b:	jne    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12e31:	mov    eax,ebp
   12e33:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12e38:	cmp    eax,0x3d3c32a3
   12e3d:	je     12cf3 <decrypt.b4aadfab661ad7df@@Base+0x883>
   12e43:	cmp    eax,0x427be763
   12e48:	jne    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12e4e:	cmp    BYTE PTR [rsp+0x16],0x0
   12e53:	mov    eax,0xd2c40223
   12e58:	mov    ecx,0xa998b877
   12e5d:	cmovne eax,ecx
   12e60:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12e65:	cmp    eax,0xf7736391
   12e6a:	je     130b4 <decrypt.b4aadfab661ad7df@@Base+0xc44>
   12e70:	cmp    eax,0xf913c4a2
   12e75:	jne    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12e7b:	mov    eax,0xd75462d3
   12e80:	mov    r12,QWORD PTR [rsp+0x30]
   12e85:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12e8a:	cmp    eax,0x37c47e9c
   12e8f:	je     130d6 <decrypt.b4aadfab661ad7df@@Base+0xc66>
   12e95:	cmp    eax,0x3a124f3e
   12e9a:	jne    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12ea0:	mov    rdx,QWORD PTR [rip+0xdce9]        # 20b90 <dlopen@plt+0x4580>
   12ea7:	mov    rsi,QWORD PTR [rsp+0x20]
   12eac:	mov    rdi,rbx
   12eaf:	xor    eax,eax
   12eb1:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   12eb6:	mov    rax,QWORD PTR [rbx]
   12eb9:	mov    rdi,rbx
   12ebc:	call   QWORD PTR [rax+0x720]
   12ec2:	test   al,al
   12ec4:	mov    eax,0x904d3680
   12ec9:	mov    ecx,0x7e8fd917
   12ece:	cmove  eax,ecx
   12ed1:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12ed6:	mov    rax,QWORD PTR [rbx]
   12ed9:	mov    rdi,rbx
   12edc:	call   QWORD PTR [rax+0x720]
   12ee2:	test   al,al
   12ee4:	mov    eax,0x71397be6
   12ee9:	mov    ecx,0x993c6d8d
   12eee:	cmove  eax,ecx
   12ef1:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12ef6:	mov    rsi,QWORD PTR [rip+0xdc63]        # 20b60 <dlopen@plt+0x4550>
   12efd:	mov    rdx,QWORD PTR [rip+0xdc64]        # 20b68 <dlopen@plt+0x4558>
   12f04:	mov    rdi,rbx
   12f07:	xor    eax,eax
   12f09:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   12f0e:	mov    QWORD PTR [rsp+0x18],rax
   12f13:	mov    rsi,QWORD PTR [rip+0xdc46]        # 20b60 <dlopen@plt+0x4550>
   12f1a:	mov    rdx,QWORD PTR [rip+0xdc47]        # 20b68 <dlopen@plt+0x4558>
   12f21:	mov    rdi,rbx
   12f24:	xor    eax,eax
   12f26:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   12f2b:	mov    QWORD PTR [rsp+0x20],rax
   12f30:	mov    rax,QWORD PTR [rbx]
   12f33:	mov    rdi,rbx
   12f36:	mov    rsi,r15
   12f39:	call   QWORD PTR [rax+0x538]
   12f3f:	mov    QWORD PTR [rsp+0x40],rax
   12f44:	mov    rdx,QWORD PTR [rip+0xdc2d]        # 20b78 <dlopen@plt+0x4568>
   12f4b:	mov    rsi,QWORD PTR [rsp+0x18]
   12f50:	mov    rcx,QWORD PTR [rsp+0x40]
   12f55:	mov    rdi,rbx
   12f58:	xor    eax,eax
   12f5a:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   12f5f:	mov    rdx,QWORD PTR [rip+0xdc1a]        # 20b80 <dlopen@plt+0x4570>
   12f66:	mov    rsi,QWORD PTR [rsp+0x18]
   12f6b:	mov    rdi,rbx
   12f6e:	mov    ecx,0x2
   12f73:	xor    eax,eax
   12f75:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   12f7a:	mov    rdx,QWORD PTR [rip+0xdbd7]        # 20b58 <dlopen@plt+0x4548>
   12f81:	mov    rsi,QWORD PTR [rsp+0x28]
   12f86:	mov    r8,QWORD PTR [rsp+0x18]
   12f8b:	mov    r9,QWORD PTR [rsp+0x20]
   12f90:	mov    DWORD PTR [rsp],0x0
   12f97:	mov    rdi,rbx
   12f9a:	mov    ecx,0x5f5f5352
   12f9f:	xor    eax,eax
   12fa1:	call   13390 <decrypt.b4aadfab661ad7df@@Base+0xf20>
   12fa6:	mov    BYTE PTR [rsp+0x17],al
   12faa:	mov    rax,QWORD PTR [rbx]
   12fad:	mov    rdi,rbx
   12fb0:	call   QWORD PTR [rax+0x720]
   12fb6:	test   al,al
   12fb8:	mov    eax,0x3d3c32a3
   12fbd:	cmove  eax,r14d
   12fc1:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   12fc6:	mov    rax,QWORD PTR [rbx]
   12fc9:	mov    rdi,rbx
   12fcc:	lea    rsi,[rip+0xc97a]        # 1f94d <dlopen@plt+0x333d>
   12fd3:	call   QWORD PTR [rax+0x538]
   12fd9:	mov    QWORD PTR [rsp+0x38],rax
   12fde:	mov    rsi,QWORD PTR [rip+0xdb63]        # 20b48 <dlopen@plt+0x4538>
   12fe5:	mov    rdx,QWORD PTR [rip+0xdb64]        # 20b50 <dlopen@plt+0x4540>
   12fec:	mov    rcx,QWORD PTR [rsp+0x38]
   12ff1:	mov    rdi,rbx
   12ff4:	xor    eax,eax
   12ff6:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   12ffb:	mov    QWORD PTR [rsp+0x28],rax
   13000:	cmp    QWORD PTR [rsp+0x28],0x0
   13006:	mov    eax,0x6240eb92
   1300b:	mov    ecx,0x10c3f431
   13010:	cmove  eax,ecx
   13013:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   13018:	mov    rsi,QWORD PTR [rsp+0x38]
   1301d:	mov    rax,QWORD PTR [rbx]
   13020:	mov    rdi,rbx
   13023:	call   QWORD PTR [rax+0xb8]
   13029:	mov    eax,0xd75462d3
   1302e:	mov    r12,QWORD PTR [rip+0xdb83]        # 20bb8 <dlopen@plt+0x45a8>
   13035:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   1303a:	mov    rdx,QWORD PTR [rip+0xdb2f]        # 20b70 <dlopen@plt+0x4560>
   13041:	mov    rsi,QWORD PTR [rsp+0x18]
   13046:	mov    rdi,rbx
   13049:	xor    eax,eax
   1304b:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13050:	mov    rdx,QWORD PTR [rip+0xdb19]        # 20b70 <dlopen@plt+0x4560>
   13057:	mov    rsi,QWORD PTR [rsp+0x20]
   1305c:	mov    rdi,rbx
   1305f:	xor    eax,eax
   13061:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13066:	mov    rsi,QWORD PTR [rsp+0x40]
   1306b:	mov    rax,QWORD PTR [rbx]
   1306e:	mov    rdi,rbx
   13071:	call   QWORD PTR [rax+0xb8]
   13077:	mov    rsi,QWORD PTR [rsp+0x20]
   1307c:	mov    rax,QWORD PTR [rbx]
   1307f:	mov    rdi,rbx
   13082:	call   QWORD PTR [rax+0xb8]
   13088:	mov    rsi,QWORD PTR [rsp+0x18]
   1308d:	mov    rax,QWORD PTR [rbx]
   13090:	mov    rdi,rbx
   13093:	call   QWORD PTR [rax+0xb8]
   13099:	mov    rsi,QWORD PTR [rsp+0x28]
   1309e:	mov    rax,QWORD PTR [rbx]
   130a1:	mov    rdi,rbx
   130a4:	call   QWORD PTR [rax+0xb8]
   130aa:	mov    eax,0x10c3f431
   130af:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   130b4:	mov    rsi,QWORD PTR [rsp+0x48]
   130b9:	mov    rax,QWORD PTR [rbx]
   130bc:	mov    rdi,rbx
   130bf:	call   QWORD PTR [rax+0xa8]
   130c5:	mov    QWORD PTR [rip+0xdaec],rax        # 20bb8 <dlopen@plt+0x45a8>
   130cc:	mov    eax,0x817ab187
   130d1:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   130d6:	mov    rsi,QWORD PTR [rsp+0x50]
   130db:	mov    rax,QWORD PTR [rbx]
   130de:	mov    rdi,rbx
   130e1:	call   QWORD PTR [rax+0xb0]
   130e7:	mov    eax,0xf7736391
   130ec:	jmp    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   130f1:	cmp    eax,0xd75462d3
   130f6:	jne    12d10 <decrypt.b4aadfab661ad7df@@Base+0x8a0>
   130fc:	mov    rax,r12
   130ff:	add    rsp,0x58
   13103:	pop    rbx
   13104:	pop    r12
   13106:	pop    r13
   13108:	pop    r14
   1310a:	pop    r15
   1310c:	pop    rbp
   1310d:	ret
   1310e:	int3
   1310f:	int3
   13110:	push   rbp
   13111:	push   r15
   13113:	push   r14
   13115:	push   r13
   13117:	push   r12
   13119:	push   rbx
   1311a:	sub    rsp,0x48
   1311e:	mov    rax,r8
   13121:	mov    r8,rcx
   13124:	mov    ecx,edx
   13126:	mov    rbp,rdi
   13129:	mov    bl,BYTE PTR [rsp+0x80]
   13130:	mov    rdx,QWORD PTR [rip+0xda21]        # 20b58 <dlopen@plt+0x4548>
   13137:	mov    DWORD PTR [rsp+0x24],r9d
   1313c:	mov    DWORD PTR [rsp],r9d
   13140:	mov    DWORD PTR [rsp+0x20],ecx
   13144:	mov    QWORD PTR [rsp+0x38],r8
   13149:	mov    QWORD PTR [rsp+0x40],rax
   1314e:	mov    r9,rax
   13151:	xor    eax,eax
   13153:	call   13390 <decrypt.b4aadfab661ad7df@@Base+0xf20>
   13158:	mov    BYTE PTR [rsp+0x16],al
   1315c:	mov    rax,QWORD PTR [rbp+0x0]
   13160:	mov    rdi,rbp
   13163:	call   QWORD PTR [rax+0x78]
   13166:	mov    QWORD PTR [rsp+0x28],rax
   1316b:	cmp    QWORD PTR [rsp+0x28],0x0
   13171:	setne  BYTE PTR [rsp+0x17]
   13176:	test   bl,bl
   13178:	mov    eax,0x61a01f16
   1317d:	mov    ecx,0x852a23c
   13182:	cmove  eax,ecx
   13185:	mov    DWORD PTR [rsp+0x1c],eax
   13189:	mov    eax,0x8a58b722
   1318e:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   13190:	mov    eax,0x531197fc
   13195:	mov    r12d,r13d
   13198:	nop    DWORD PTR [rax+rax*1+0x0]
   131a0:	cmp    eax,0x531197fb
   131a5:	jg     131e0 <decrypt.b4aadfab661ad7df@@Base+0xd70>
   131a7:	cmp    eax,0xec7ac904
   131ac:	jle    13260 <decrypt.b4aadfab661ad7df@@Base+0xdf0>
   131b2:	cmp    eax,0xec7ac905
   131b7:	je     13190 <decrypt.b4aadfab661ad7df@@Base+0xd20>
   131b9:	cmp    eax,0xf22400a2
   131be:	je     132da <decrypt.b4aadfab661ad7df@@Base+0xe6a>
   131c4:	cmp    eax,0x852a23c
   131c9:	jne    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   131cb:	mov    eax,0x585c6f97
   131d0:	mov    DWORD PTR [rsp+0x18],0x0
   131d8:	mov    r15d,r14d
   131db:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   131dd:	nop    DWORD PTR [rax]
   131e0:	cmp    eax,0x61a01f15
   131e5:	jg     13290 <decrypt.b4aadfab661ad7df@@Base+0xe20>
   131eb:	cmp    eax,0x585c6f97
   131f0:	je     1330c <decrypt.b4aadfab661ad7df@@Base+0xe9c>
   131f6:	cmp    eax,0x5e27770c
   131fb:	jne    13370 <decrypt.b4aadfab661ad7df@@Base+0xf00>
   13201:	mov    rax,QWORD PTR [rbp+0x0]
   13205:	mov    rdi,rbp
   13208:	call   QWORD PTR [rax+0x88]
   1320e:	mov    rbx,QWORD PTR [rsp+0x28]
   13213:	mov    rdx,QWORD PTR [rip+0xd98e]        # 20ba8 <dlopen@plt+0x4598>
   1321a:	mov    rax,QWORD PTR [rbp+0x0]
   1321e:	mov    rdi,rbp
   13221:	mov    rsi,rbx
   13224:	call   QWORD PTR [rax+0x100]
   1322a:	mov    r14d,eax
   1322d:	mov    rax,QWORD PTR [rbp+0x0]
   13231:	mov    rdi,rbp
   13234:	mov    rsi,rbx
   13237:	call   QWORD PTR [rax+0xb8]
   1323d:	test   r14b,r14b
   13240:	mov    eax,0x927fbac0
   13245:	mov    ecx,0x852a23c
   1324a:	cmove  eax,ecx
   1324d:	movzx  r14d,BYTE PTR [rsp+0x16]
   13253:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   13258:	nop    DWORD PTR [rax+rax*1+0x0]
   13260:	cmp    eax,0x8a58b722
   13265:	je     13329 <decrypt.b4aadfab661ad7df@@Base+0xeb9>
   1326b:	cmp    eax,0x927fbac0
   13270:	jne    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   13276:	movzx  r14d,BYTE PTR [rsp+0x16]
   1327c:	mov    eax,DWORD PTR [rsp+0x1c]
   13280:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   13285:	cs nop WORD PTR [rax+rax*1+0x0]
   1328f:	nop
   13290:	cmp    eax,0x61a01f16
   13295:	je     13346 <decrypt.b4aadfab661ad7df@@Base+0xed6>
   1329b:	cmp    eax,0x7ad45819
   132a0:	jne    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   132a6:	mov    rsi,QWORD PTR [rsp+0x30]
   132ab:	mov    DWORD PTR [rsp],0x0
   132b2:	mov    rdi,rbp
   132b5:	mov    edx,DWORD PTR [rsp+0x20]
   132b9:	mov    rcx,QWORD PTR [rsp+0x38]
   132be:	mov    r8,QWORD PTR [rsp+0x40]
   132c3:	mov    r9d,DWORD PTR [rsp+0x24]
   132c8:	call   13110 <decrypt.b4aadfab661ad7df@@Base+0xca0>
   132cd:	mov    r14d,eax
   132d0:	mov    eax,0x852a23c
   132d5:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   132da:	mov    edi,0x6
   132df:	lea    rsi,[rip+0xc6ea]        # 1f9d0 <dlopen@plt+0x33c0>
   132e6:	lea    rdx,[rip+0xc68f]        # 1f97c <dlopen@plt+0x336c>
   132ed:	xor    eax,eax
   132ef:	call   1c180 <__android_log_print@plt>
   132f4:	mov    eax,0x585c6f97
   132f9:	mov    DWORD PTR [rsp+0x18],0x1
   13301:	movzx  r15d,BYTE PTR [rsp+0x16]
   13307:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   1330c:	cmp    DWORD PTR [rsp+0x18],0x0
   13311:	mov    eax,0x531197fc
   13316:	mov    ecx,0xec7ac905
   1331b:	cmove  eax,ecx
   1331e:	xor    r12d,r12d
   13321:	mov    r13d,r15d
   13324:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   13329:	cmp    BYTE PTR [rsp+0x17],0x0
   1332e:	mov    eax,0xec7ac905
   13333:	mov    ecx,0x5e27770c
   13338:	cmovne eax,ecx
   1333b:	movzx  r13d,BYTE PTR [rsp+0x16]
   13341:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   13346:	mov    rdi,rbp
   13349:	mov    esi,0x1
   1334e:	call   12c90 <decrypt.b4aadfab661ad7df@@Base+0x820>
   13353:	mov    QWORD PTR [rsp+0x30],rax
   13358:	cmp    QWORD PTR [rsp+0x30],0x0
   1335e:	mov    eax,0x7ad45819
   13363:	mov    ecx,0xf22400a2
   13368:	cmove  eax,ecx
   1336b:	jmp    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   13370:	cmp    eax,0x531197fc
   13375:	jne    131a0 <decrypt.b4aadfab661ad7df@@Base+0xd30>
   1337b:	mov    eax,r12d
   1337e:	add    rsp,0x48
   13382:	pop    rbx
   13383:	pop    r12
   13385:	pop    r13
   13387:	pop    r14
   13389:	pop    r15
   1338b:	pop    rbp
   1338c:	ret
   1338d:	int3
   1338e:	int3
   1338f:	int3
   13390:	sub    rsp,0xd8
   13397:	test   al,al
   13399:	je     133d2 <decrypt.b4aadfab661ad7df@@Base+0xf62>
   1339b:	movaps XMMWORD PTR [rsp+0x50],xmm0
   133a0:	movaps XMMWORD PTR [rsp+0x60],xmm1
   133a5:	movaps XMMWORD PTR [rsp+0x70],xmm2
   133aa:	movaps XMMWORD PTR [rsp+0x80],xmm3
   133b2:	movaps XMMWORD PTR [rsp+0x90],xmm4
   133ba:	movaps XMMWORD PTR [rsp+0xa0],xmm5
   133c2:	movaps XMMWORD PTR [rsp+0xb0],xmm6
   133ca:	movaps XMMWORD PTR [rsp+0xc0],xmm7
   133d2:	mov    QWORD PTR [rsp+0x38],rcx
   133d7:	mov    QWORD PTR [rsp+0x40],r8
   133dc:	mov    QWORD PTR [rsp+0x48],r9
   133e1:	lea    rax,[rsp+0x20]
   133e6:	mov    QWORD PTR [rsp+0x10],rax
   133eb:	lea    rax,[rsp+0xe0]
   133f3:	mov    QWORD PTR [rsp+0x8],rax
   133f8:	movabs rax,0x3000000018
   13402:	mov    QWORD PTR [rsp],rax
   13406:	mov    rax,QWORD PTR [rdi]
   13409:	mov    rcx,rsp
   1340c:	call   QWORD PTR [rax+0x130]
   13412:	add    rsp,0xd8
   13419:	ret
   1341a:	int3
   1341b:	int3
   1341c:	int3
   1341d:	int3
   1341e:	int3
   1341f:	int3
   13420:	push   rbp
   13421:	push   r15
   13423:	push   r14
   13425:	push   r13
   13427:	push   r12
   13429:	push   rbx
   1342a:	sub    rsp,0x28
   1342e:	cmp    BYTE PTR [rip+0xd77b],0x0        # 20bb0 <dlopen@plt+0x45a0>
   13435:	setne  BYTE PTR [rsp+0xa]
   1343a:	mov    DWORD PTR [rsp+0xc],r8d
   1343f:	mov    QWORD PTR [rsp+0x20],rcx
   13444:	mov    QWORD PTR [rsp+0x18],rdx
   13449:	mov    ebx,esi
   1344b:	mov    rbp,rdi
   1344e:	mov    eax,0xc0b6222c
   13453:	cs nop WORD PTR [rax+rax*1+0x0]
   1345d:	nop    DWORD PTR [rax]
   13460:	cmp    eax,0xa7df5a45
   13465:	je     13674 <decrypt.b4aadfab661ad7df@@Base+0x1204>
   1346b:	cmp    eax,0x53538c7f
   13470:	je     1348d <decrypt.b4aadfab661ad7df@@Base+0x101d>
   13472:	cmp    eax,0xc0b6222c
   13477:	jne    13460 <decrypt.b4aadfab661ad7df@@Base+0xff0>
   13479:	cmp    BYTE PTR [rsp+0xa],0x0
   1347e:	mov    eax,0xa7df5a45
   13483:	mov    ecx,0x53538c7f
   13488:	cmovne eax,ecx
   1348b:	jmp    13460 <decrypt.b4aadfab661ad7df@@Base+0xff0>
   1348d:	mov    rsi,QWORD PTR [rip+0xd6cc]        # 20b60 <dlopen@plt+0x4550>
   13494:	mov    rdx,QWORD PTR [rip+0xd6cd]        # 20b68 <dlopen@plt+0x4558>
   1349b:	mov    rdi,rbp
   1349e:	xor    eax,eax
   134a0:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   134a5:	mov    r13,rax
   134a8:	mov    rax,QWORD PTR [rbp+0x0]
   134ac:	mov    rdi,rbp
   134af:	lea    rsi,[rip+0xc53a]        # 1f9f0 <dlopen@plt+0x33e0>
   134b6:	call   QWORD PTR [rax+0x538]
   134bc:	mov    r14,rax
   134bf:	mov    rdx,QWORD PTR [rip+0xd6b2]        # 20b78 <dlopen@plt+0x4568>
   134c6:	mov    rdi,rbp
   134c9:	mov    rsi,r13
   134cc:	mov    rcx,rax
   134cf:	xor    eax,eax
   134d1:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   134d6:	mov    rdx,QWORD PTR [rip+0xd6a3]        # 20b80 <dlopen@plt+0x4570>
   134dd:	mov    rdi,rbp
   134e0:	mov    rsi,r13
   134e3:	mov    ecx,ebx
   134e5:	xor    eax,eax
   134e7:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   134ec:	mov    rax,QWORD PTR [rbp+0x0]
   134f0:	mov    rdi,rbp
   134f3:	mov    rsi,QWORD PTR [rsp+0x20]
   134f8:	call   QWORD PTR [rax+0x538]
   134fe:	mov    r15,rax
   13501:	mov    rdx,QWORD PTR [rip+0xd680]        # 20b88 <dlopen@plt+0x4578>
   13508:	mov    rdi,rbp
   1350b:	mov    rsi,r13
   1350e:	mov    rcx,rax
   13511:	xor    eax,eax
   13513:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13518:	mov    rax,QWORD PTR [rbp+0x0]
   1351c:	mov    rdi,rbp
   1351f:	mov    rsi,QWORD PTR [rsp+0x18]
   13524:	call   QWORD PTR [rax+0x538]
   1352a:	mov    r12,rax
   1352d:	mov    rdx,QWORD PTR [rip+0xd654]        # 20b88 <dlopen@plt+0x4578>
   13534:	mov    rdi,rbp
   13537:	mov    rsi,r13
   1353a:	mov    rcx,rax
   1353d:	xor    eax,eax
   1353f:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13544:	mov    rdx,QWORD PTR [rip+0xd635]        # 20b80 <dlopen@plt+0x4570>
   1354b:	mov    rdi,rbp
   1354e:	mov    rsi,r13
   13551:	mov    ecx,DWORD PTR [rsp+0xc]
   13555:	xor    eax,eax
   13557:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   1355c:	mov    rdi,rbp
   1355f:	xor    esi,esi
   13561:	call   12c90 <decrypt.b4aadfab661ad7df@@Base+0x820>
   13566:	mov    QWORD PTR [rsp+0x10],rax
   1356b:	cmp    QWORD PTR [rsp+0x10],0x0
   13571:	setne  BYTE PTR [rsp+0xb]
   13576:	mov    eax,0x2c3adff4
   1357b:	nop    DWORD PTR [rax+rax*1+0x0]
   13580:	cmp    eax,0xf49a9f8a
   13585:	jg     135d0 <decrypt.b4aadfab661ad7df@@Base+0x1160>
   13587:	cmp    eax,0xa6c2a4a8
   1358c:	je     135f2 <decrypt.b4aadfab661ad7df@@Base+0x1182>
   1358e:	cmp    eax,0xa9237bd8
   13593:	jne    13580 <decrypt.b4aadfab661ad7df@@Base+0x1110>
   13595:	mov    rsi,QWORD PTR [rsp+0x10]
   1359a:	mov    DWORD PTR [rsp],0x1
   135a1:	mov    rdi,rbp
   135a4:	mov    edx,0x2716
   135a9:	mov    rcx,r13
   135ac:	xor    r8d,r8d
   135af:	mov    r9d,0x1
   135b5:	call   13110 <decrypt.b4aadfab661ad7df@@Base+0xca0>
   135ba:	mov    eax,0xf49a9f8b
   135bf:	jmp    13580 <decrypt.b4aadfab661ad7df@@Base+0x1110>
   135c1:	cs nop WORD PTR [rax+rax*1+0x0]
   135cb:	nop    DWORD PTR [rax+rax*1+0x0]
   135d0:	cmp    eax,0xf49a9f8b
   135d5:	je     13616 <decrypt.b4aadfab661ad7df@@Base+0x11a6>
   135d7:	cmp    eax,0x2c3adff4
   135dc:	jne    13580 <decrypt.b4aadfab661ad7df@@Base+0x1110>
   135de:	cmp    BYTE PTR [rsp+0xb],0x0
   135e3:	mov    eax,0xa6c2a4a8
   135e8:	mov    ecx,0xa9237bd8
   135ed:	cmovne eax,ecx
   135f0:	jmp    13580 <decrypt.b4aadfab661ad7df@@Base+0x1110>
   135f2:	mov    edi,0x6
   135f7:	lea    rsi,[rip+0xc3d2]        # 1f9d0 <dlopen@plt+0x33c0>
   135fe:	lea    rdx,[rip+0xc377]        # 1f97c <dlopen@plt+0x336c>
   13605:	xor    eax,eax
   13607:	call   1c180 <__android_log_print@plt>
   1360c:	mov    eax,0xf49a9f8b
   13611:	jmp    13580 <decrypt.b4aadfab661ad7df@@Base+0x1110>
   13616:	mov    rdx,QWORD PTR [rip+0xd553]        # 20b70 <dlopen@plt+0x4560>
   1361d:	mov    rdi,rbp
   13620:	mov    rsi,r13
   13623:	xor    eax,eax
   13625:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   1362a:	mov    rax,QWORD PTR [rbp+0x0]
   1362e:	mov    rdi,rbp
   13631:	mov    rsi,r12
   13634:	call   QWORD PTR [rax+0xb8]
   1363a:	mov    rax,QWORD PTR [rbp+0x0]
   1363e:	mov    rdi,rbp
   13641:	mov    rsi,r15
   13644:	call   QWORD PTR [rax+0xb8]
   1364a:	mov    rax,QWORD PTR [rbp+0x0]
   1364e:	mov    rdi,rbp
   13651:	mov    rsi,r14
   13654:	call   QWORD PTR [rax+0xb8]
   1365a:	mov    rax,QWORD PTR [rbp+0x0]
   1365e:	mov    rdi,rbp
   13661:	mov    rsi,r13
   13664:	call   QWORD PTR [rax+0xb8]
   1366a:	mov    eax,0xa7df5a45
   1366f:	jmp    13460 <decrypt.b4aadfab661ad7df@@Base+0xff0>
   13674:	add    rsp,0x28
   13678:	pop    rbx
   13679:	pop    r12
   1367b:	pop    r13
   1367d:	pop    r14
   1367f:	pop    r15
   13681:	pop    rbp
   13682:	ret
   13683:	int3
   13684:	int3
   13685:	int3
   13686:	int3
   13687:	int3
   13688:	int3
   13689:	int3
   1368a:	int3
   1368b:	int3
   1368c:	int3
   1368d:	int3
   1368e:	int3
   1368f:	int3
   13690:	push   rbp
   13691:	push   r15
   13693:	push   r14
   13695:	push   r13
   13697:	push   r12
   13699:	push   rbx
   1369a:	sub    rsp,0x78
   1369e:	cmp    BYTE PTR [rip+0xd50b],0x0        # 20bb0 <dlopen@plt+0x45a0>
   136a5:	setne  BYTE PTR [rsp+0x16]
   136aa:	mov    QWORD PTR [rsp+0x70],rdx
   136af:	test   rdx,rdx
   136b2:	mov    eax,0x65080e4e
   136b7:	mov    ecx,0x8b8cdeda
   136bc:	cmove  ecx,eax
   136bf:	mov    DWORD PTR [rsp+0x40],ecx
   136c3:	mov    rbx,rdi
   136c6:	mov    QWORD PTR [rsp+0x68],rsi
   136cb:	test   rsi,rsi
   136ce:	mov    eax,0x9ced7da0
   136d3:	mov    ecx,0x19452126
   136d8:	cmove  ecx,eax
   136db:	mov    DWORD PTR [rsp+0x3c],ecx
   136df:	mov    eax,0x4fc949f5
   136e4:	lea    r12,[rip+0xc2e5]        # 1f9d0 <dlopen@plt+0x33c0>
   136eb:	mov    r15d,0xa2aa4443
   136f1:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   136f3:	mov    rdx,QWORD PTR [rip+0xd496]        # 20b90 <dlopen@plt+0x4580>
   136fa:	mov    rsi,QWORD PTR [rsp+0x20]
   136ff:	mov    rdi,rbx
   13702:	xor    eax,eax
   13704:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13709:	mov    rax,QWORD PTR [rbx]
   1370c:	mov    rdi,rbx
   1370f:	call   QWORD PTR [rax+0x720]
   13715:	test   al,al
   13717:	mov    eax,0x1ab7f2e
   1371c:	mov    ecx,0x750560ef
   13721:	cmove  eax,ecx
   13724:	cs nop WORD PTR [rax+rax*1+0x0]
   1372e:	xchg   ax,ax
   13730:	cmp    eax,0xee760ee8
   13735:	jg     13780 <decrypt.b4aadfab661ad7df@@Base+0x1310>
   13737:	cmp    eax,0xb0ed0f60
   1373c:	jg     137f0 <decrypt.b4aadfab661ad7df@@Base+0x1380>
   13742:	cmp    eax,0x9ac552c5
   13747:	jg     13939 <decrypt.b4aadfab661ad7df@@Base+0x14c9>
   1374d:	cmp    eax,0x8aa07a43
   13752:	je     13a9a <decrypt.b4aadfab661ad7df@@Base+0x162a>
   13758:	cmp    eax,0x8b8cdeda
   1375d:	je     13ab9 <decrypt.b4aadfab661ad7df@@Base+0x1649>
   13763:	cmp    eax,0x9a01e558
   13768:	jne    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   1376a:	mov    eax,0xc5c591f6
   1376f:	xor    ecx,ecx
   13771:	mov    QWORD PTR [rsp+0x48],rcx
   13776:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13778:	nop    DWORD PTR [rax+rax*1+0x0]
   13780:	cmp    eax,0x4d50f2a2
   13785:	jle    13840 <decrypt.b4aadfab661ad7df@@Base+0x13d0>
   1378b:	cmp    eax,0x65080e4d
   13790:	jg     139ed <decrypt.b4aadfab661ad7df@@Base+0x157d>
   13796:	cmp    eax,0x4d50f2a3
   1379b:	je     13ad7 <decrypt.b4aadfab661ad7df@@Base+0x1667>
   137a1:	cmp    eax,0x4fc949f5
   137a6:	je     13aeb <decrypt.b4aadfab661ad7df@@Base+0x167b>
   137ac:	cmp    eax,0x4fe9ac38
   137b1:	jne    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   137b7:	add    ebp,0xffffffff
   137ba:	mov    edi,0x5
   137bf:	mov    rsi,r12
   137c2:	lea    rdx,[rip+0xc1c7]        # 1f990 <dlopen@plt+0x3380>
   137c9:	mov    ecx,ebp
   137cb:	xor    eax,eax
   137cd:	call   1c180 <__android_log_print@plt>
   137d2:	mov    edi,0x186a0
   137d7:	call   1c520 <usleep@plt>
   137dc:	mov    eax,0x8aa07a43
   137e1:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   137e6:	cs nop WORD PTR [rax+rax*1+0x0]
   137f0:	cmp    eax,0xc5c591f5
   137f5:	jg     13a45 <decrypt.b4aadfab661ad7df@@Base+0x15d5>
   137fb:	cmp    eax,0xb0ed0f61
   13800:	je     13b02 <decrypt.b4aadfab661ad7df@@Base+0x1692>
   13806:	cmp    eax,0xb7b9797d
   1380b:	je     13b1a <decrypt.b4aadfab661ad7df@@Base+0x16aa>
   13811:	cmp    eax,0xc21c7356
   13816:	jne    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   1381c:	cmp    ebp,0x3c
   1381f:	mov    eax,0x9ac552c6
   13824:	mov    ecx,0x48b68fb2
   13829:	cmove  eax,ecx
   1382c:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13831:	cs nop WORD PTR [rax+rax*1+0x0]
   1383b:	nop    DWORD PTR [rax+rax*1+0x0]
   13840:	cmp    eax,0x19452125
   13845:	jle    13a71 <decrypt.b4aadfab661ad7df@@Base+0x1601>
   1384b:	cmp    eax,0x19452126
   13850:	je     13b3a <decrypt.b4aadfab661ad7df@@Base+0x16ca>
   13856:	cmp    eax,0x252c3735
   1385b:	je     13b5a <decrypt.b4aadfab661ad7df@@Base+0x16ea>
   13861:	cmp    eax,0x48b68fb2
   13866:	jne    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   1386c:	mov    DWORD PTR [rsp+0x44],ebp
   13870:	mov    rbp,r12
   13873:	mov    r15,QWORD PTR [rsp+0x18]
   13878:	mov    r12,QWORD PTR [rsp+0x20]
   1387d:	mov    rdi,rbx
   13880:	xor    esi,esi
   13882:	call   12c90 <decrypt.b4aadfab661ad7df@@Base+0x820>
   13887:	mov    QWORD PTR [rsp+0x60],rax
   1388c:	cmp    QWORD PTR [rsp+0x60],0x0
   13892:	setne  BYTE PTR [rsp+0x17]
   13897:	mov    eax,0x2c3adff4
   1389c:	nop    DWORD PTR [rax+0x0]
   138a0:	cmp    eax,0xf49a9f8a
   138a5:	jg     138f0 <decrypt.b4aadfab661ad7df@@Base+0x1480>
   138a7:	cmp    eax,0xa6c2a4a8
   138ac:	je     13916 <decrypt.b4aadfab661ad7df@@Base+0x14a6>
   138ae:	cmp    eax,0xa9237bd8
   138b3:	jne    138a0 <decrypt.b4aadfab661ad7df@@Base+0x1430>
   138b5:	mov    rsi,QWORD PTR [rsp+0x60]
   138ba:	mov    DWORD PTR [rsp],0x1
   138c1:	mov    rdi,rbx
   138c4:	mov    edx,0x2715
   138c9:	mov    rcx,r15
   138cc:	mov    r8,r12
   138cf:	xor    r9d,r9d
   138d2:	call   13110 <decrypt.b4aadfab661ad7df@@Base+0xca0>
   138d7:	mov    r13d,eax
   138da:	mov    eax,0xf49a9f8b
   138df:	jmp    138a0 <decrypt.b4aadfab661ad7df@@Base+0x1430>
   138e1:	cs nop WORD PTR [rax+rax*1+0x0]
   138eb:	nop    DWORD PTR [rax+rax*1+0x0]
   138f0:	cmp    eax,0xf49a9f8b
   138f5:	je     13b9d <decrypt.b4aadfab661ad7df@@Base+0x172d>
   138fb:	cmp    eax,0x2c3adff4
   13900:	jne    138a0 <decrypt.b4aadfab661ad7df@@Base+0x1430>
   13902:	cmp    BYTE PTR [rsp+0x17],0x0
   13907:	mov    eax,0xa6c2a4a8
   1390c:	mov    ecx,0xa9237bd8
   13911:	cmovne eax,ecx
   13914:	jmp    138a0 <decrypt.b4aadfab661ad7df@@Base+0x1430>
   13916:	xor    r13d,r13d
   13919:	mov    edi,0x6
   1391e:	mov    rsi,rbp
   13921:	lea    rdx,[rip+0xc054]        # 1f97c <dlopen@plt+0x336c>
   13928:	xor    eax,eax
   1392a:	call   1c180 <__android_log_print@plt>
   1392f:	mov    eax,0xf49a9f8b
   13934:	jmp    138a0 <decrypt.b4aadfab661ad7df@@Base+0x1430>
   13939:	cmp    eax,0x9ac552c6
   1393e:	je     13bb4 <decrypt.b4aadfab661ad7df@@Base+0x1744>
   13944:	cmp    eax,0x9ced7da0
   13949:	je     13bdb <decrypt.b4aadfab661ad7df@@Base+0x176b>
   1394f:	cmp    eax,0xa2aa4443
   13954:	jne    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   1395a:	mov    rdx,QWORD PTR [rip+0xd20f]        # 20b70 <dlopen@plt+0x4560>
   13961:	mov    rsi,QWORD PTR [rsp+0x18]
   13966:	mov    rdi,rbx
   13969:	xor    eax,eax
   1396b:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13970:	mov    rdx,QWORD PTR [rip+0xd1f9]        # 20b70 <dlopen@plt+0x4560>
   13977:	mov    rsi,QWORD PTR [rsp+0x20]
   1397c:	mov    rdi,rbx
   1397f:	xor    eax,eax
   13981:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13986:	mov    rax,QWORD PTR [rbx]
   13989:	mov    rdi,rbx
   1398c:	mov    rsi,r14
   1398f:	call   QWORD PTR [rax+0xb8]
   13995:	mov    rax,QWORD PTR [rbx]
   13998:	mov    rdi,rbx
   1399b:	mov    rsi,QWORD PTR [rsp+0x30]
   139a0:	call   QWORD PTR [rax+0xb8]
   139a6:	mov    rsi,QWORD PTR [rsp+0x50]
   139ab:	mov    rax,QWORD PTR [rbx]
   139ae:	mov    rdi,rbx
   139b1:	call   QWORD PTR [rax+0xb8]
   139b7:	mov    rsi,QWORD PTR [rsp+0x20]
   139bc:	mov    rax,QWORD PTR [rbx]
   139bf:	mov    rdi,rbx
   139c2:	call   QWORD PTR [rax+0xb8]
   139c8:	mov    rsi,QWORD PTR [rsp+0x18]
   139cd:	mov    rax,QWORD PTR [rbx]
   139d0:	mov    rdi,rbx
   139d3:	call   QWORD PTR [rax+0xb8]
   139d9:	mov    eax,0xc5c591f6
   139de:	mov    rcx,QWORD PTR [rsp+0x28]
   139e3:	mov    QWORD PTR [rsp+0x48],rcx
   139e8:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   139ed:	cmp    eax,0x65080e4e
   139f2:	je     13be7 <decrypt.b4aadfab661ad7df@@Base+0x1777>
   139f8:	cmp    eax,0x7145eb3b
   139fd:	je     136f3 <decrypt.b4aadfab661ad7df@@Base+0x1283>
   13a03:	cmp    eax,0x750560ef
   13a08:	jne    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13a0e:	mov    rdx,QWORD PTR [rip+0xd18b]        # 20ba0 <dlopen@plt+0x4590>
   13a15:	mov    rsi,QWORD PTR [rsp+0x20]
   13a1a:	mov    rdi,rbx
   13a1d:	xor    eax,eax
   13a1f:	call   11c10 <decrypt.9b9a9e2b0a436510@@Base+0xc90>
   13a24:	mov    QWORD PTR [rsp+0x58],rax
   13a29:	mov    rax,QWORD PTR [rbx]
   13a2c:	mov    rdi,rbx
   13a2f:	call   QWORD PTR [rax+0x720]
   13a35:	test   al,al
   13a37:	mov    eax,0xb7b9797d
   13a3c:	cmove  eax,r15d
   13a40:	jmp    13b2b <decrypt.b4aadfab661ad7df@@Base+0x16bb>
   13a45:	cmp    eax,0xd2a37041
   13a4a:	je     13c07 <decrypt.b4aadfab661ad7df@@Base+0x1797>
   13a50:	cmp    eax,0xd786e196
   13a55:	jne    13cc2 <decrypt.b4aadfab661ad7df@@Base+0x1852>
   13a5b:	mov    rax,QWORD PTR [rbx]
   13a5e:	mov    rdi,rbx
   13a61:	call   QWORD PTR [rax+0x88]
   13a67:	mov    eax,0x252c3735
   13a6c:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13a71:	cmp    eax,0xee760ee9
   13a76:	je     13c9f <decrypt.b4aadfab661ad7df@@Base+0x182f>
   13a7c:	cmp    eax,0x1ab7f2e
   13a81:	jne    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13a87:	mov    rax,QWORD PTR [rbx]
   13a8a:	mov    rdi,rbx
   13a8d:	call   QWORD PTR [rax+0x88]
   13a93:	mov    eax,0xa2aa4443
   13a98:	jmp    13b0e <decrypt.b4aadfab661ad7df@@Base+0x169e>
   13a9a:	mov    rdi,rbx
   13a9d:	xor    esi,esi
   13a9f:	call   12c90 <decrypt.b4aadfab661ad7df@@Base+0x820>
   13aa4:	test   rax,rax
   13aa7:	mov    eax,0xc21c7356
   13aac:	mov    ecx,0x4d50f2a3
   13ab1:	cmove  eax,ecx
   13ab4:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13ab9:	mov    rax,QWORD PTR [rbx]
   13abc:	mov    rdi,rbx
   13abf:	mov    rsi,QWORD PTR [rsp+0x70]
   13ac4:	call   QWORD PTR [rax+0x538]
   13aca:	mov    r14,rax
   13acd:	mov    eax,0x65080e4e
   13ad2:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13ad7:	test   ebp,ebp
   13ad9:	mov    eax,0xee760ee9
   13ade:	mov    ecx,0x4fe9ac38
   13ae3:	cmovg  eax,ecx
   13ae6:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13aeb:	cmp    BYTE PTR [rsp+0x16],0x0
   13af0:	mov    eax,0x9a01e558
   13af5:	mov    ecx,0xd2a37041
   13afa:	cmovne eax,ecx
   13afd:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13b02:	test   r13b,r13b
   13b05:	mov    eax,0x7145eb3b
   13b0a:	cmove  eax,r15d
   13b0e:	xor    ecx,ecx
   13b10:	mov    QWORD PTR [rsp+0x28],rcx
   13b15:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13b1a:	mov    rax,QWORD PTR [rbx]
   13b1d:	mov    rdi,rbx
   13b20:	call   QWORD PTR [rax+0x88]
   13b26:	mov    eax,0xa2aa4443
   13b2b:	mov    rcx,QWORD PTR [rsp+0x58]
   13b30:	mov    QWORD PTR [rsp+0x28],rcx
   13b35:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13b3a:	mov    rax,QWORD PTR [rbx]
   13b3d:	mov    rdi,rbx
   13b40:	mov    rsi,QWORD PTR [rsp+0x68]
   13b45:	call   QWORD PTR [rax+0x538]
   13b4b:	mov    QWORD PTR [rsp+0x30],rax
   13b50:	mov    eax,0x9ced7da0
   13b55:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13b5a:	mov    rdx,QWORD PTR [rip+0xd027]        # 20b88 <dlopen@plt+0x4578>
   13b61:	mov    rsi,QWORD PTR [rsp+0x18]
   13b66:	mov    rdi,rbx
   13b69:	mov    rcx,QWORD PTR [rsp+0x30]
   13b6e:	xor    eax,eax
   13b70:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13b75:	mov    rdx,QWORD PTR [rip+0xd00c]        # 20b88 <dlopen@plt+0x4578>
   13b7c:	mov    rsi,QWORD PTR [rsp+0x18]
   13b81:	mov    rdi,rbx
   13b84:	mov    rcx,r14
   13b87:	xor    eax,eax
   13b89:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13b8e:	mov    eax,0x8aa07a43
   13b93:	mov    ebp,0x3c
   13b98:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13b9d:	mov    eax,0xb0ed0f61
   13ba2:	mov    r12,rbp
   13ba5:	mov    r15d,0xa2aa4443
   13bab:	mov    ebp,DWORD PTR [rsp+0x44]
   13baf:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13bb4:	mov    ecx,0x3c
   13bb9:	sub    ecx,ebp
   13bbb:	mov    edi,0x5
   13bc0:	mov    rsi,r12
   13bc3:	lea    rdx,[rip+0xbd96]        # 1f960 <dlopen@plt+0x3350>
   13bca:	xor    eax,eax
   13bcc:	call   1c180 <__android_log_print@plt>
   13bd1:	mov    eax,0x48b68fb2
   13bd6:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13bdb:	xor    r14d,r14d
   13bde:	mov    eax,DWORD PTR [rsp+0x40]
   13be2:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13be7:	mov    rax,QWORD PTR [rbx]
   13bea:	mov    rdi,rbx
   13bed:	call   QWORD PTR [rax+0x720]
   13bf3:	test   al,al
   13bf5:	mov    eax,0xd786e196
   13bfa:	mov    ecx,0x252c3735
   13bff:	cmove  eax,ecx
   13c02:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13c07:	mov    rsi,QWORD PTR [rip+0xcf52]        # 20b60 <dlopen@plt+0x4550>
   13c0e:	mov    rdx,QWORD PTR [rip+0xcf53]        # 20b68 <dlopen@plt+0x4558>
   13c15:	mov    rdi,rbx
   13c18:	xor    eax,eax
   13c1a:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   13c1f:	mov    QWORD PTR [rsp+0x18],rax
   13c24:	mov    rsi,QWORD PTR [rip+0xcf35]        # 20b60 <dlopen@plt+0x4550>
   13c2b:	mov    rdx,QWORD PTR [rip+0xcf36]        # 20b68 <dlopen@plt+0x4558>
   13c32:	mov    rdi,rbx
   13c35:	xor    eax,eax
   13c37:	call   119e0 <decrypt.9b9a9e2b0a436510@@Base+0xa60>
   13c3c:	mov    QWORD PTR [rsp+0x20],rax
   13c41:	mov    rax,QWORD PTR [rbx]
   13c44:	mov    rdi,rbx
   13c47:	lea    rsi,[rip+0xbda2]        # 1f9f0 <dlopen@plt+0x33e0>
   13c4e:	call   QWORD PTR [rax+0x538]
   13c54:	mov    QWORD PTR [rsp+0x50],rax
   13c59:	mov    rdx,QWORD PTR [rip+0xcf18]        # 20b78 <dlopen@plt+0x4568>
   13c60:	mov    rsi,QWORD PTR [rsp+0x18]
   13c65:	mov    rcx,QWORD PTR [rsp+0x50]
   13c6a:	mov    rdi,rbx
   13c6d:	xor    eax,eax
   13c6f:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13c74:	mov    rdx,QWORD PTR [rip+0xcf05]        # 20b80 <dlopen@plt+0x4570>
   13c7b:	mov    rsi,QWORD PTR [rsp+0x18]
   13c80:	mov    rdi,rbx
   13c83:	mov    ecx,0x59
   13c88:	xor    eax,eax
   13c8a:	call   12c00 <decrypt.b4aadfab661ad7df@@Base+0x790>
   13c8f:	xor    eax,eax
   13c91:	mov    QWORD PTR [rsp+0x30],rax
   13c96:	mov    eax,DWORD PTR [rsp+0x3c]
   13c9a:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13c9f:	xor    r13d,r13d
   13ca2:	mov    edi,0x6
   13ca7:	mov    rsi,r12
   13caa:	lea    rdx,[rip+0xbccb]        # 1f97c <dlopen@plt+0x336c>
   13cb1:	xor    eax,eax
   13cb3:	call   1c180 <__android_log_print@plt>
   13cb8:	mov    eax,0xb0ed0f61
   13cbd:	jmp    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13cc2:	cmp    eax,0xc5c591f6
   13cc7:	jne    13730 <decrypt.b4aadfab661ad7df@@Base+0x12c0>
   13ccd:	mov    rax,QWORD PTR [rsp+0x48]
   13cd2:	add    rsp,0x78
   13cd6:	pop    rbx
   13cd7:	pop    r12
   13cd9:	pop    r13
   13cdb:	pop    r14
   13cdd:	pop    r15
   13cdf:	pop    rbp
   13ce0:	ret
   13ce1:	int3
   13ce2:	int3
   13ce3:	int3
   13ce4:	int3
   13ce5:	int3
   13ce6:	int3
   13ce7:	int3
   13ce8:	int3
   13ce9:	int3
   13cea:	int3
   13ceb:	int3
   13cec:	int3
   13ced:	int3
   13cee:	int3
   13cef:	int3
   13cf0:	push   rbp
   13cf1:	push   rbx
   13cf2:	sub    rsp,0x18
   13cf6:	movsxd rdi,edi
   13cf9:	movsxd rdx,edx
   13cfc:	movsxd rbx,ecx
   13cff:	mov    eax,0x101
   13d04:	mov    r10,rbx
   13d07:	syscall
   13d09:	mov    QWORD PTR [rsp+0x10],rax
   13d0e:	mov    rax,QWORD PTR [rsp+0x10]
   13d13:	cmp    rax,0xfffffffffffff000
   13d19:	seta   BYTE PTR [rsp+0xf]
   13d1e:	mov    ecx,0x8c482d90
   13d23:	mov    ebp,0xff44ae0c
   13d28:	nop    DWORD PTR [rax+rax*1+0x0]
   13d30:	cmp    ecx,0x799827f6
   13d36:	je     13d78 <decrypt.b4aadfab661ad7df@@Base+0x1908>
   13d38:	cmp    ecx,0xff44ae0c
   13d3e:	je     13d5c <decrypt.b4aadfab661ad7df@@Base+0x18ec>
   13d40:	cmp    ecx,0x8c482d90
   13d46:	jne    13d30 <decrypt.b4aadfab661ad7df@@Base+0x18c0>
   13d48:	cmp    BYTE PTR [rsp+0xf],0x0
   13d4d:	mov    ecx,0x799827f6
   13d52:	cmovne ecx,ebp
   13d55:	mov    rax,QWORD PTR [rsp+0x10]
   13d5a:	jmp    13d30 <decrypt.b4aadfab661ad7df@@Base+0x18c0>
   13d5c:	mov    rbx,QWORD PTR [rsp+0x10]
   13d61:	neg    ebx
   13d63:	call   1c350 <__errno@plt>
   13d68:	mov    DWORD PTR [rax],ebx
   13d6a:	mov    ecx,0x799827f6
   13d6f:	mov    rax,0xffffffffffffffff
   13d76:	jmp    13d30 <decrypt.b4aadfab661ad7df@@Base+0x18c0>
   13d78:	add    rsp,0x18
   13d7c:	pop    rbx
   13d7d:	pop    rbp
   13d7e:	ret
   13d7f:	int3

0000000000013d80 <decrypt.2a2f55f5fbc45428@@Base>:
   13d80:	movaps xmm0,XMMWORD PTR [rip+0xc229]        # 1ffb0 <dlopen@plt+0x39a0>
   13d87:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2f92]        # 6d20 <decrypt.cb877afcdd0c01fb@@Base-0x3bb0>
   13d8e:	movaps XMMWORD PTR [rip+0xc21b],xmm0        # 1ffb0 <dlopen@plt+0x39a0>
   13d95:	xor    BYTE PTR [rip+0xc224],0xba        # 1ffc0 <dlopen@plt+0x39b0>
   13d9c:	xor    BYTE PTR [rip+0xc21e],0xba        # 1ffc1 <dlopen@plt+0x39b1>
   13da3:	xor    BYTE PTR [rip+0xc218],0xba        # 1ffc2 <dlopen@plt+0x39b2>
   13daa:	xor    BYTE PTR [rip+0xc212],0xba        # 1ffc3 <dlopen@plt+0x39b3>
   13db1:	xor    BYTE PTR [rip+0xc20c],0xba        # 1ffc4 <dlopen@plt+0x39b4>
   13db8:	xor    BYTE PTR [rip+0xc206],0xba        # 1ffc5 <dlopen@plt+0x39b5>
   13dbf:	ret

0000000000013dc0 <decrypt.cd09674d4045c46c@@Base>:
   13dc0:	movaps xmm0,XMMWORD PTR [rip+0xc1c9]        # 1ff90 <dlopen@plt+0x3980>
   13dc7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2e02]        # 6bd0 <decrypt.cb877afcdd0c01fb@@Base-0x3d00>
   13dce:	movaps XMMWORD PTR [rip+0xc1bb],xmm0        # 1ff90 <dlopen@plt+0x3980>
   13dd5:	xor    BYTE PTR [rip+0xc1c4],0x62        # 1ffa0 <dlopen@plt+0x3990>
   13ddc:	xor    BYTE PTR [rip+0xc1be],0x62        # 1ffa1 <dlopen@plt+0x3991>
   13de3:	xor    BYTE PTR [rip+0xc1b8],0x62        # 1ffa2 <dlopen@plt+0x3992>
   13dea:	xor    BYTE PTR [rip+0xc1b2],0x62        # 1ffa3 <dlopen@plt+0x3993>
   13df1:	xor    BYTE PTR [rip+0xc1ac],0x62        # 1ffa4 <dlopen@plt+0x3994>
   13df8:	xor    BYTE PTR [rip+0xc1a6],0x62        # 1ffa5 <dlopen@plt+0x3995>
   13dff:	xor    BYTE PTR [rip+0xc1a0],0x62        # 1ffa6 <dlopen@plt+0x3996>
   13e06:	xor    BYTE PTR [rip+0xc19a],0x62        # 1ffa7 <dlopen@plt+0x3997>
   13e0d:	xor    BYTE PTR [rip+0xc194],0x62        # 1ffa8 <dlopen@plt+0x3998>
   13e14:	xor    BYTE PTR [rip+0xc18e],0x62        # 1ffa9 <dlopen@plt+0x3999>
   13e1b:	ret
   13e1c:	int3
   13e1d:	int3
   13e1e:	int3
   13e1f:	int3

0000000000013e20 <decrypt.b6cecf50374d28cf@@Base>:
   13e20:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff2f29]        # 6d50 <decrypt.cb877afcdd0c01fb@@Base-0x3b80>
   13e27:	movaps xmm1,XMMWORD PTR [rip+0xc132]        # 1ff60 <dlopen@plt+0x3950>
   13e2e:	xorps  xmm1,xmm0
   13e31:	movaps XMMWORD PTR [rip+0xc128],xmm1        # 1ff60 <dlopen@plt+0x3950>
   13e38:	xorps  xmm0,XMMWORD PTR [rip+0xc131]        # 1ff70 <dlopen@plt+0x3960>
   13e3f:	movaps XMMWORD PTR [rip+0xc12a],xmm0        # 1ff70 <dlopen@plt+0x3960>
   13e46:	xor    BYTE PTR [rip+0xc133],0x1        # 1ff80 <dlopen@plt+0x3970>
   13e4d:	xor    BYTE PTR [rip+0xc12d],0x1        # 1ff81 <dlopen@plt+0x3971>
   13e54:	ret
   13e55:	int3
   13e56:	int3
   13e57:	int3
   13e58:	int3
   13e59:	int3
   13e5a:	int3
   13e5b:	int3
   13e5c:	int3
   13e5d:	int3
   13e5e:	int3
   13e5f:	int3

0000000000013e60 <decrypt.4c263a145aedaad6@@Base>:
   13e60:	movaps xmm0,XMMWORD PTR [rip+0xc0d9]        # 1ff40 <dlopen@plt+0x3930>
   13e67:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2fd2]        # 6e40 <decrypt.cb877afcdd0c01fb@@Base-0x3a90>
   13e6e:	movaps XMMWORD PTR [rip+0xc0cb],xmm0        # 1ff40 <dlopen@plt+0x3930>
   13e75:	xor    BYTE PTR [rip+0xc0d4],0x60        # 1ff50 <dlopen@plt+0x3940>
   13e7c:	xor    BYTE PTR [rip+0xc0ce],0x60        # 1ff51 <dlopen@plt+0x3941>
   13e83:	ret
   13e84:	int3
   13e85:	int3
   13e86:	int3
   13e87:	int3
   13e88:	int3
   13e89:	int3
   13e8a:	int3
   13e8b:	int3
   13e8c:	int3
   13e8d:	int3
   13e8e:	int3
   13e8f:	int3

0000000000013e90 <decrypt.5714c3ac12d7ac9@@Base>:
   13e90:	xor    BYTE PTR [rip+0xc09c],0xfa        # 1ff33 <dlopen@plt+0x3923>
   13e97:	xor    BYTE PTR [rip+0xc096],0xfa        # 1ff34 <dlopen@plt+0x3924>
   13e9e:	xor    BYTE PTR [rip+0xc090],0xfa        # 1ff35 <dlopen@plt+0x3925>
   13ea5:	xor    BYTE PTR [rip+0xc08a],0xfa        # 1ff36 <dlopen@plt+0x3926>
   13eac:	xor    BYTE PTR [rip+0xc084],0xfa        # 1ff37 <dlopen@plt+0x3927>
   13eb3:	xor    BYTE PTR [rip+0xc07e],0xfa        # 1ff38 <dlopen@plt+0x3928>
   13eba:	xor    BYTE PTR [rip+0xc078],0xfa        # 1ff39 <dlopen@plt+0x3929>
   13ec1:	xor    BYTE PTR [rip+0xc072],0xfa        # 1ff3a <dlopen@plt+0x392a>
   13ec8:	ret
   13ec9:	int3
   13eca:	int3
   13ecb:	int3
   13ecc:	int3
   13ecd:	int3
   13ece:	int3
   13ecf:	int3

0000000000013ed0 <decrypt.bae127d763a00c0a@@Base>:
   13ed0:	xor    BYTE PTR [rip+0xc057],0x29        # 1ff2e <dlopen@plt+0x391e>
   13ed7:	xor    BYTE PTR [rip+0xc051],0x29        # 1ff2f <dlopen@plt+0x391f>
   13ede:	xor    BYTE PTR [rip+0xc04b],0x29        # 1ff30 <dlopen@plt+0x3920>
   13ee5:	xor    BYTE PTR [rip+0xc045],0x29        # 1ff31 <dlopen@plt+0x3921>
   13eec:	xor    BYTE PTR [rip+0xc03f],0x29        # 1ff32 <dlopen@plt+0x3922>
   13ef3:	ret
   13ef4:	int3
   13ef5:	int3
   13ef6:	int3
   13ef7:	int3
   13ef8:	int3
   13ef9:	int3
   13efa:	int3
   13efb:	int3
   13efc:	int3
   13efd:	int3
   13efe:	int3
   13eff:	int3

0000000000013f00 <decrypt.ba5f2d59a927d911@@Base>:
   13f00:	movaps xmm0,XMMWORD PTR [rip+0xc009]        # 1ff10 <dlopen@plt+0x3900>
   13f07:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff33e2]        # 72f0 <decrypt.cb877afcdd0c01fb@@Base-0x35e0>
   13f0e:	movaps XMMWORD PTR [rip+0xbffb],xmm0        # 1ff10 <dlopen@plt+0x3900>
   13f15:	movsd  xmm0,QWORD PTR [rip+0xc003]        # 1ff20 <dlopen@plt+0x3910>
   13f1d:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff303c]        # 6f60 <decrypt.cb877afcdd0c01fb@@Base-0x3970>
   13f24:	movlps QWORD PTR [rip+0xbff5],xmm0        # 1ff20 <dlopen@plt+0x3910>
   13f2b:	xor    BYTE PTR [rip+0xbff6],0x96        # 1ff28 <dlopen@plt+0x3918>
   13f32:	xor    BYTE PTR [rip+0xbff0],0x96        # 1ff29 <dlopen@plt+0x3919>
   13f39:	xor    BYTE PTR [rip+0xbfea],0x96        # 1ff2a <dlopen@plt+0x391a>
   13f40:	xor    BYTE PTR [rip+0xbfe4],0x96        # 1ff2b <dlopen@plt+0x391b>
   13f47:	xor    BYTE PTR [rip+0xbfde],0x96        # 1ff2c <dlopen@plt+0x391c>
   13f4e:	xor    BYTE PTR [rip+0xbfd8],0x96        # 1ff2d <dlopen@plt+0x391d>
   13f55:	ret
   13f56:	int3
   13f57:	int3
   13f58:	int3
   13f59:	int3
   13f5a:	int3
   13f5b:	int3
   13f5c:	int3
   13f5d:	int3
   13f5e:	int3
   13f5f:	int3

0000000000013f60 <decrypt.2dbc3199530094b4@@Base>:
   13f60:	xor    BYTE PTR [rip+0xbf99],0xc0        # 1ff00 <dlopen@plt+0x38f0>
   13f67:	xor    BYTE PTR [rip+0xbf93],0xc0        # 1ff01 <dlopen@plt+0x38f1>
   13f6e:	xor    BYTE PTR [rip+0xbf8d],0xc0        # 1ff02 <dlopen@plt+0x38f2>
   13f75:	xor    BYTE PTR [rip+0xbf87],0xc0        # 1ff03 <dlopen@plt+0x38f3>
   13f7c:	xor    BYTE PTR [rip+0xbf81],0xc0        # 1ff04 <dlopen@plt+0x38f4>
   13f83:	xor    BYTE PTR [rip+0xbf7b],0xc0        # 1ff05 <dlopen@plt+0x38f5>
   13f8a:	xor    BYTE PTR [rip+0xbf75],0xc0        # 1ff06 <dlopen@plt+0x38f6>
   13f91:	ret
   13f92:	int3
   13f93:	int3
   13f94:	int3
   13f95:	int3
   13f96:	int3
   13f97:	int3
   13f98:	int3
   13f99:	int3
   13f9a:	int3
   13f9b:	int3
   13f9c:	int3
   13f9d:	int3
   13f9e:	int3
   13f9f:	int3

0000000000013fa0 <decrypt.51d9595b1f1175ca@@Base>:
   13fa0:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff3059]        # 7000 <decrypt.cb877afcdd0c01fb@@Base-0x38d0>
   13fa7:	movaps xmm1,XMMWORD PTR [rip+0xbf32]        # 1fee0 <dlopen@plt+0x38d0>
   13fae:	xorps  xmm1,xmm0
   13fb1:	movaps XMMWORD PTR [rip+0xbf28],xmm1        # 1fee0 <dlopen@plt+0x38d0>
   13fb8:	xorps  xmm0,XMMWORD PTR [rip+0xbf31]        # 1fef0 <dlopen@plt+0x38e0>
   13fbf:	movaps XMMWORD PTR [rip+0xbf2a],xmm0        # 1fef0 <dlopen@plt+0x38e0>
   13fc6:	ret
   13fc7:	int3
   13fc8:	int3
   13fc9:	int3
   13fca:	int3
   13fcb:	int3
   13fcc:	int3
   13fcd:	int3
   13fce:	int3
   13fcf:	int3

0000000000013fd0 <decrypt.3569c4b804c7475a@@Base>:
   13fd0:	xor    BYTE PTR [rip+0xbef9],0xd1        # 1fed0 <dlopen@plt+0x38c0>
   13fd7:	xor    BYTE PTR [rip+0xbef3],0xd1        # 1fed1 <dlopen@plt+0x38c1>
   13fde:	xor    BYTE PTR [rip+0xbeed],0xd1        # 1fed2 <dlopen@plt+0x38c2>
   13fe5:	xor    BYTE PTR [rip+0xbee7],0xd1        # 1fed3 <dlopen@plt+0x38c3>
   13fec:	xor    BYTE PTR [rip+0xbee1],0xd1        # 1fed4 <dlopen@plt+0x38c4>
   13ff3:	xor    BYTE PTR [rip+0xbedb],0xd1        # 1fed5 <dlopen@plt+0x38c5>
   13ffa:	xor    BYTE PTR [rip+0xbed5],0xd1        # 1fed6 <dlopen@plt+0x38c6>
   14001:	ret
   14002:	int3
   14003:	int3
   14004:	int3
   14005:	int3
   14006:	int3
   14007:	int3
   14008:	int3
   14009:	int3
   1400a:	int3
   1400b:	int3
   1400c:	int3
   1400d:	int3
   1400e:	int3
   1400f:	int3

0000000000014010 <decrypt.c8936bc825c81dc7@@Base>:
   14010:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff32e9]        # 7300 <decrypt.cb877afcdd0c01fb@@Base-0x35d0>
   14017:	movaps xmm1,XMMWORD PTR [rip+0xbe92]        # 1feb0 <dlopen@plt+0x38a0>
   1401e:	xorps  xmm1,xmm0
   14021:	movaps XMMWORD PTR [rip+0xbe88],xmm1        # 1feb0 <dlopen@plt+0x38a0>
   14028:	xorps  xmm0,XMMWORD PTR [rip+0xbe91]        # 1fec0 <dlopen@plt+0x38b0>
   1402f:	movaps XMMWORD PTR [rip+0xbe8a],xmm0        # 1fec0 <dlopen@plt+0x38b0>
   14036:	ret
   14037:	int3
   14038:	int3
   14039:	int3
   1403a:	int3
   1403b:	int3
   1403c:	int3
   1403d:	int3
   1403e:	int3
   1403f:	int3

0000000000014040 <decrypt.db73ece235f0e1dc@@Base>:
   14040:	xor    BYTE PTR [rip+0xbe5b],0x49        # 1fea2 <dlopen@plt+0x3892>
   14047:	xor    BYTE PTR [rip+0xbe55],0x49        # 1fea3 <dlopen@plt+0x3893>
   1404e:	xor    BYTE PTR [rip+0xbe4f],0x49        # 1fea4 <dlopen@plt+0x3894>
   14055:	xor    BYTE PTR [rip+0xbe49],0x49        # 1fea5 <dlopen@plt+0x3895>
   1405c:	xor    BYTE PTR [rip+0xbe43],0x49        # 1fea6 <dlopen@plt+0x3896>
   14063:	xor    BYTE PTR [rip+0xbe3d],0x49        # 1fea7 <dlopen@plt+0x3897>
   1406a:	xor    BYTE PTR [rip+0xbe37],0x49        # 1fea8 <dlopen@plt+0x3898>
   14071:	xor    BYTE PTR [rip+0xbe31],0x49        # 1fea9 <dlopen@plt+0x3899>
   14078:	xor    BYTE PTR [rip+0xbe2b],0x49        # 1feaa <dlopen@plt+0x389a>
   1407f:	ret

0000000000014080 <decrypt.7206126e7c1056d1@@Base>:
   14080:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff2d49]        # 6dd0 <decrypt.cb877afcdd0c01fb@@Base-0x3b00>
   14087:	movaps xmm1,XMMWORD PTR [rip+0xbdf2]        # 1fe80 <dlopen@plt+0x3870>
   1408e:	xorps  xmm1,xmm0
   14091:	movaps XMMWORD PTR [rip+0xbde8],xmm1        # 1fe80 <dlopen@plt+0x3870>
   14098:	xorps  xmm0,XMMWORD PTR [rip+0xbdf1]        # 1fe90 <dlopen@plt+0x3880>
   1409f:	movaps XMMWORD PTR [rip+0xbdea],xmm0        # 1fe90 <dlopen@plt+0x3880>
   140a6:	xor    BYTE PTR [rip+0xbdf3],0xc3        # 1fea0 <dlopen@plt+0x3890>
   140ad:	xor    BYTE PTR [rip+0xbded],0xc3        # 1fea1 <dlopen@plt+0x3891>
   140b4:	ret
   140b5:	int3
   140b6:	int3
   140b7:	int3
   140b8:	int3
   140b9:	int3
   140ba:	int3
   140bb:	int3
   140bc:	int3
   140bd:	int3
   140be:	int3
   140bf:	int3

00000000000140c0 <decrypt.dc1f73c87c85cfce@@Base>:
   140c0:	xor    BYTE PTR [rip+0xbda8],0xd4        # 1fe6f <dlopen@plt+0x385f>
   140c7:	xor    BYTE PTR [rip+0xbda2],0xd4        # 1fe70 <dlopen@plt+0x3860>
   140ce:	xor    BYTE PTR [rip+0xbd9c],0xd4        # 1fe71 <dlopen@plt+0x3861>
   140d5:	xor    BYTE PTR [rip+0xbd96],0xd4        # 1fe72 <dlopen@plt+0x3862>
   140dc:	xor    BYTE PTR [rip+0xbd90],0xd4        # 1fe73 <dlopen@plt+0x3863>
   140e3:	xor    BYTE PTR [rip+0xbd8a],0xd4        # 1fe74 <dlopen@plt+0x3864>
   140ea:	ret
   140eb:	int3
   140ec:	int3
   140ed:	int3
   140ee:	int3
   140ef:	int3

00000000000140f0 <decrypt.f6f846a6ebdf6840@@Base>:
   140f0:	movaps xmm0,XMMWORD PTR [rip+0xbd59]        # 1fe50 <dlopen@plt+0x3840>
   140f7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff3272]        # 7370 <decrypt.cb877afcdd0c01fb@@Base-0x3560>
   140fe:	movaps XMMWORD PTR [rip+0xbd4b],xmm0        # 1fe50 <dlopen@plt+0x3840>
   14105:	movsd  xmm0,QWORD PTR [rip+0xbd53]        # 1fe60 <dlopen@plt+0x3850>
   1410d:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2b4c]        # 6c60 <decrypt.cb877afcdd0c01fb@@Base-0x3c70>
   14114:	movlps QWORD PTR [rip+0xbd45],xmm0        # 1fe60 <dlopen@plt+0x3850>
   1411b:	xor    BYTE PTR [rip+0xbd46],0x6b        # 1fe68 <dlopen@plt+0x3858>
   14122:	xor    BYTE PTR [rip+0xbd40],0x6b        # 1fe69 <dlopen@plt+0x3859>
   14129:	xor    BYTE PTR [rip+0xbd3a],0x6b        # 1fe6a <dlopen@plt+0x385a>
   14130:	xor    BYTE PTR [rip+0xbd34],0x6b        # 1fe6b <dlopen@plt+0x385b>
   14137:	xor    BYTE PTR [rip+0xbd2e],0x6b        # 1fe6c <dlopen@plt+0x385c>
   1413e:	xor    BYTE PTR [rip+0xbd28],0x6b        # 1fe6d <dlopen@plt+0x385d>
   14145:	xor    BYTE PTR [rip+0xbd22],0x6b        # 1fe6e <dlopen@plt+0x385e>
   1414c:	ret
   1414d:	int3
   1414e:	int3
   1414f:	int3

0000000000014150 <decrypt.b937445eec658026@@Base>:
   14150:	xor    BYTE PTR [rip+0xbcea],0x22        # 1fe41 <dlopen@plt+0x3831>
   14157:	xor    BYTE PTR [rip+0xbce4],0x22        # 1fe42 <dlopen@plt+0x3832>
   1415e:	xor    BYTE PTR [rip+0xbcde],0x22        # 1fe43 <dlopen@plt+0x3833>
   14165:	xor    BYTE PTR [rip+0xbcd8],0x22        # 1fe44 <dlopen@plt+0x3834>
   1416c:	xor    BYTE PTR [rip+0xbcd2],0x22        # 1fe45 <dlopen@plt+0x3835>
   14173:	xor    BYTE PTR [rip+0xbccc],0x22        # 1fe46 <dlopen@plt+0x3836>
   1417a:	xor    BYTE PTR [rip+0xbcc6],0x22        # 1fe47 <dlopen@plt+0x3837>
   14181:	xor    BYTE PTR [rip+0xbcc0],0x22        # 1fe48 <dlopen@plt+0x3838>
   14188:	ret
   14189:	int3
   1418a:	int3
   1418b:	int3
   1418c:	int3
   1418d:	int3
   1418e:	int3
   1418f:	int3

0000000000014190 <decrypt.14150b5d8c81fa7f@@Base>:
   14190:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff2ea9]        # 7040 <decrypt.cb877afcdd0c01fb@@Base-0x3890>
   14197:	movaps xmm1,XMMWORD PTR [rip+0xbc82]        # 1fe20 <dlopen@plt+0x3810>
   1419e:	xorps  xmm1,xmm0
   141a1:	movaps XMMWORD PTR [rip+0xbc78],xmm1        # 1fe20 <dlopen@plt+0x3810>
   141a8:	xorps  xmm0,XMMWORD PTR [rip+0xbc81]        # 1fe30 <dlopen@plt+0x3820>
   141af:	movaps XMMWORD PTR [rip+0xbc7a],xmm0        # 1fe30 <dlopen@plt+0x3820>
   141b6:	xor    BYTE PTR [rip+0xbc83],0xe        # 1fe40 <dlopen@plt+0x3830>
   141bd:	ret
   141be:	int3
   141bf:	int3

00000000000141c0 <decrypt.6225d91d8c7af956@@Base>:
   141c0:	xor    BYTE PTR [rip+0xbc48],0xca        # 1fe0f <dlopen@plt+0x37ff>
   141c7:	xor    BYTE PTR [rip+0xbc42],0xca        # 1fe10 <dlopen@plt+0x3800>
   141ce:	xor    BYTE PTR [rip+0xbc3c],0xca        # 1fe11 <dlopen@plt+0x3801>
   141d5:	xor    BYTE PTR [rip+0xbc36],0xca        # 1fe12 <dlopen@plt+0x3802>
   141dc:	xor    BYTE PTR [rip+0xbc30],0xca        # 1fe13 <dlopen@plt+0x3803>
   141e3:	xor    BYTE PTR [rip+0xbc2a],0xca        # 1fe14 <dlopen@plt+0x3804>
   141ea:	ret
   141eb:	int3
   141ec:	int3
   141ed:	int3
   141ee:	int3
   141ef:	int3

00000000000141f0 <decrypt.531c983161dc121a@@Base>:
   141f0:	movaps xmm0,XMMWORD PTR [rip+0xbbf9]        # 1fdf0 <dlopen@plt+0x37e0>
   141f7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff3042]        # 7240 <decrypt.cb877afcdd0c01fb@@Base-0x3690>
   141fe:	movaps XMMWORD PTR [rip+0xbbeb],xmm0        # 1fdf0 <dlopen@plt+0x37e0>
   14205:	movsd  xmm0,QWORD PTR [rip+0xbbf3]        # 1fe00 <dlopen@plt+0x37f0>
   1420d:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2b7c]        # 6d90 <decrypt.cb877afcdd0c01fb@@Base-0x3b40>
   14214:	movlps QWORD PTR [rip+0xbbe5],xmm0        # 1fe00 <dlopen@plt+0x37f0>
   1421b:	xor    BYTE PTR [rip+0xbbe6],0x64        # 1fe08 <dlopen@plt+0x37f8>
   14222:	xor    BYTE PTR [rip+0xbbe0],0x64        # 1fe09 <dlopen@plt+0x37f9>
   14229:	xor    BYTE PTR [rip+0xbbda],0x64        # 1fe0a <dlopen@plt+0x37fa>
   14230:	xor    BYTE PTR [rip+0xbbd4],0x64        # 1fe0b <dlopen@plt+0x37fb>
   14237:	xor    BYTE PTR [rip+0xbbce],0x64        # 1fe0c <dlopen@plt+0x37fc>
   1423e:	xor    BYTE PTR [rip+0xbbc8],0x64        # 1fe0d <dlopen@plt+0x37fd>
   14245:	xor    BYTE PTR [rip+0xbbc2],0x64        # 1fe0e <dlopen@plt+0x37fe>
   1424c:	ret
   1424d:	int3
   1424e:	int3
   1424f:	int3

0000000000014250 <decrypt.e545e7fd6d6735df@@Base>:
   14250:	xor    BYTE PTR [rip+0xbb8a],0x94        # 1fde1 <dlopen@plt+0x37d1>
   14257:	xor    BYTE PTR [rip+0xbb84],0x94        # 1fde2 <dlopen@plt+0x37d2>
   1425e:	xor    BYTE PTR [rip+0xbb7e],0x94        # 1fde3 <dlopen@plt+0x37d3>
   14265:	xor    BYTE PTR [rip+0xbb78],0x94        # 1fde4 <dlopen@plt+0x37d4>
   1426c:	xor    BYTE PTR [rip+0xbb72],0x94        # 1fde5 <dlopen@plt+0x37d5>
   14273:	xor    BYTE PTR [rip+0xbb6c],0x94        # 1fde6 <dlopen@plt+0x37d6>
   1427a:	xor    BYTE PTR [rip+0xbb66],0x94        # 1fde7 <dlopen@plt+0x37d7>
   14281:	xor    BYTE PTR [rip+0xbb60],0x94        # 1fde8 <dlopen@plt+0x37d8>
   14288:	ret
   14289:	int3
   1428a:	int3
   1428b:	int3
   1428c:	int3
   1428d:	int3
   1428e:	int3
   1428f:	int3

0000000000014290 <decrypt.64cbbad7199f71e@@Base>:
   14290:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff2aa9]        # 6d40 <decrypt.cb877afcdd0c01fb@@Base-0x3b90>
   14297:	movaps xmm1,XMMWORD PTR [rip+0xbb22]        # 1fdc0 <dlopen@plt+0x37b0>
   1429e:	xorps  xmm1,xmm0
   142a1:	movaps XMMWORD PTR [rip+0xbb18],xmm1        # 1fdc0 <dlopen@plt+0x37b0>
   142a8:	xorps  xmm0,XMMWORD PTR [rip+0xbb21]        # 1fdd0 <dlopen@plt+0x37c0>
   142af:	movaps XMMWORD PTR [rip+0xbb1a],xmm0        # 1fdd0 <dlopen@plt+0x37c0>
   142b6:	xor    BYTE PTR [rip+0xbb23],0xc2        # 1fde0 <dlopen@plt+0x37d0>
   142bd:	ret
   142be:	int3
   142bf:	int3

00000000000142c0 <decrypt.eba149696645c446@@Base>:
   142c0:	xor    BYTE PTR [rip+0xbae9],0x2f        # 1fdb0 <dlopen@plt+0x37a0>
   142c7:	xor    BYTE PTR [rip+0xbae3],0x2f        # 1fdb1 <dlopen@plt+0x37a1>
   142ce:	xor    BYTE PTR [rip+0xbadd],0x2f        # 1fdb2 <dlopen@plt+0x37a2>
   142d5:	xor    BYTE PTR [rip+0xbad7],0x2f        # 1fdb3 <dlopen@plt+0x37a3>
   142dc:	xor    BYTE PTR [rip+0xbad1],0x2f        # 1fdb4 <dlopen@plt+0x37a4>
   142e3:	xor    BYTE PTR [rip+0xbacb],0x2f        # 1fdb5 <dlopen@plt+0x37a5>
   142ea:	xor    BYTE PTR [rip+0xbac5],0x2f        # 1fdb6 <dlopen@plt+0x37a6>
   142f1:	ret
   142f2:	int3
   142f3:	int3
   142f4:	int3
   142f5:	int3
   142f6:	int3
   142f7:	int3
   142f8:	int3
   142f9:	int3
   142fa:	int3
   142fb:	int3
   142fc:	int3
   142fd:	int3
   142fe:	int3
   142ff:	int3

0000000000014300 <decrypt.feb749bcbe03cb51@@Base>:
   14300:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff2b19]        # 6e20 <decrypt.cb877afcdd0c01fb@@Base-0x3ab0>
   14307:	movaps xmm1,XMMWORD PTR [rip+0xba82]        # 1fd90 <dlopen@plt+0x3780>
   1430e:	xorps  xmm1,xmm0
   14311:	movaps XMMWORD PTR [rip+0xba78],xmm1        # 1fd90 <dlopen@plt+0x3780>
   14318:	xorps  xmm0,XMMWORD PTR [rip+0xba81]        # 1fda0 <dlopen@plt+0x3790>
   1431f:	movaps XMMWORD PTR [rip+0xba7a],xmm0        # 1fda0 <dlopen@plt+0x3790>
   14326:	ret
   14327:	int3
   14328:	int3
   14329:	int3
   1432a:	int3
   1432b:	int3
   1432c:	int3
   1432d:	int3
   1432e:	int3
   1432f:	int3

0000000000014330 <decrypt.73782b878c0e4d46@@Base>:
   14330:	xor    BYTE PTR [rip+0xba4b],0xbb        # 1fd82 <dlopen@plt+0x3772>
   14337:	xor    BYTE PTR [rip+0xba45],0xbb        # 1fd83 <dlopen@plt+0x3773>
   1433e:	xor    BYTE PTR [rip+0xba3f],0xbb        # 1fd84 <dlopen@plt+0x3774>
   14345:	xor    BYTE PTR [rip+0xba39],0xbb        # 1fd85 <dlopen@plt+0x3775>
   1434c:	xor    BYTE PTR [rip+0xba33],0xbb        # 1fd86 <dlopen@plt+0x3776>
   14353:	xor    BYTE PTR [rip+0xba2d],0xbb        # 1fd87 <dlopen@plt+0x3777>
   1435a:	xor    BYTE PTR [rip+0xba27],0xbb        # 1fd88 <dlopen@plt+0x3778>
   14361:	xor    BYTE PTR [rip+0xba21],0xbb        # 1fd89 <dlopen@plt+0x3779>
   14368:	xor    BYTE PTR [rip+0xba1b],0xbb        # 1fd8a <dlopen@plt+0x377a>
   1436f:	ret

0000000000014370 <decrypt.390446941d3939d7@@Base>:
   14370:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff30b9]        # 7430 <decrypt.cb877afcdd0c01fb@@Base-0x34a0>
   14377:	movaps xmm1,XMMWORD PTR [rip+0xb9e2]        # 1fd60 <dlopen@plt+0x3750>
   1437e:	xorps  xmm1,xmm0
   14381:	movaps XMMWORD PTR [rip+0xb9d8],xmm1        # 1fd60 <dlopen@plt+0x3750>
   14388:	xorps  xmm0,XMMWORD PTR [rip+0xb9e1]        # 1fd70 <dlopen@plt+0x3760>
   1438f:	movaps XMMWORD PTR [rip+0xb9da],xmm0        # 1fd70 <dlopen@plt+0x3760>
   14396:	xor    BYTE PTR [rip+0xb9e3],0x75        # 1fd80 <dlopen@plt+0x3770>
   1439d:	xor    BYTE PTR [rip+0xb9dd],0x75        # 1fd81 <dlopen@plt+0x3771>
   143a4:	ret
   143a5:	int3
   143a6:	int3
   143a7:	int3
   143a8:	int3
   143a9:	int3
   143aa:	int3
   143ab:	int3
   143ac:	int3
   143ad:	int3
   143ae:	int3
   143af:	int3

00000000000143b0 <decrypt.401e562d8c82cb47@@Base>:
   143b0:	xor    BYTE PTR [rip+0xb990],0xec        # 1fd47 <dlopen@plt+0x3737>
   143b7:	xor    BYTE PTR [rip+0xb98a],0xec        # 1fd48 <dlopen@plt+0x3738>
   143be:	xor    BYTE PTR [rip+0xb984],0xec        # 1fd49 <dlopen@plt+0x3739>
   143c5:	xor    BYTE PTR [rip+0xb97e],0xec        # 1fd4a <dlopen@plt+0x373a>
   143cc:	xor    BYTE PTR [rip+0xb978],0xec        # 1fd4b <dlopen@plt+0x373b>
   143d3:	xor    BYTE PTR [rip+0xb972],0xec        # 1fd4c <dlopen@plt+0x373c>
   143da:	xor    BYTE PTR [rip+0xb96c],0xec        # 1fd4d <dlopen@plt+0x373d>
   143e1:	xor    BYTE PTR [rip+0xb966],0xec        # 1fd4e <dlopen@plt+0x373e>
   143e8:	xor    BYTE PTR [rip+0xb960],0xec        # 1fd4f <dlopen@plt+0x373f>
   143ef:	xor    BYTE PTR [rip+0xb95a],0xec        # 1fd50 <dlopen@plt+0x3740>
   143f6:	xor    BYTE PTR [rip+0xb954],0xec        # 1fd51 <dlopen@plt+0x3741>
   143fd:	ret
   143fe:	int3
   143ff:	int3

0000000000014400 <decrypt.15e263c41434b7c4@@Base>:
   14400:	xor    BYTE PTR [rip+0xb933],0xa        # 1fd3a <dlopen@plt+0x372a>
   14407:	xor    BYTE PTR [rip+0xb92d],0xa        # 1fd3b <dlopen@plt+0x372b>
   1440e:	xor    BYTE PTR [rip+0xb927],0xa        # 1fd3c <dlopen@plt+0x372c>
   14415:	xor    BYTE PTR [rip+0xb921],0xa        # 1fd3d <dlopen@plt+0x372d>
   1441c:	xor    BYTE PTR [rip+0xb91b],0xa        # 1fd3e <dlopen@plt+0x372e>
   14423:	xor    BYTE PTR [rip+0xb915],0xa        # 1fd3f <dlopen@plt+0x372f>
   1442a:	xor    BYTE PTR [rip+0xb90f],0xa        # 1fd40 <dlopen@plt+0x3730>
   14431:	xor    BYTE PTR [rip+0xb909],0xa        # 1fd41 <dlopen@plt+0x3731>
   14438:	xor    BYTE PTR [rip+0xb903],0xa        # 1fd42 <dlopen@plt+0x3732>
   1443f:	xor    BYTE PTR [rip+0xb8fd],0xa        # 1fd43 <dlopen@plt+0x3733>
   14446:	xor    BYTE PTR [rip+0xb8f7],0xa        # 1fd44 <dlopen@plt+0x3734>
   1444d:	xor    BYTE PTR [rip+0xb8f1],0xa        # 1fd45 <dlopen@plt+0x3735>
   14454:	xor    BYTE PTR [rip+0xb8eb],0xa        # 1fd46 <dlopen@plt+0x3736>
   1445b:	ret
   1445c:	int3
   1445d:	int3
   1445e:	int3
   1445f:	int3

0000000000014460 <decrypt.1c9b36385a92201e@@Base>:
   14460:	movaps xmm0,XMMWORD PTR [rip+0xb8b9]        # 1fd20 <dlopen@plt+0x3710>
   14467:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2f82]        # 73f0 <decrypt.cb877afcdd0c01fb@@Base-0x34e0>
   1446e:	movaps XMMWORD PTR [rip+0xb8ab],xmm0        # 1fd20 <dlopen@plt+0x3710>
   14475:	xor    BYTE PTR [rip+0xb8b4],0xb1        # 1fd30 <dlopen@plt+0x3720>
   1447c:	xor    BYTE PTR [rip+0xb8ae],0xb1        # 1fd31 <dlopen@plt+0x3721>
   14483:	xor    BYTE PTR [rip+0xb8a8],0xb1        # 1fd32 <dlopen@plt+0x3722>
   1448a:	xor    BYTE PTR [rip+0xb8a2],0xb1        # 1fd33 <dlopen@plt+0x3723>
   14491:	xor    BYTE PTR [rip+0xb89c],0xb1        # 1fd34 <dlopen@plt+0x3724>
   14498:	xor    BYTE PTR [rip+0xb896],0xb1        # 1fd35 <dlopen@plt+0x3725>
   1449f:	xor    BYTE PTR [rip+0xb890],0xb1        # 1fd36 <dlopen@plt+0x3726>
   144a6:	xor    BYTE PTR [rip+0xb88a],0xb1        # 1fd37 <dlopen@plt+0x3727>
   144ad:	xor    BYTE PTR [rip+0xb884],0xb1        # 1fd38 <dlopen@plt+0x3728>
   144b4:	xor    BYTE PTR [rip+0xb87e],0xb1        # 1fd39 <dlopen@plt+0x3729>
   144bb:	ret
   144bc:	int3
   144bd:	int3
   144be:	int3
   144bf:	int3

00000000000144c0 <decrypt.a67aed86d4679231@@Base>:
   144c0:	movaps xmm0,XMMWORD PTR [rip+0xb839]        # 1fd00 <dlopen@plt+0x36f0>
   144c7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2b82]        # 7050 <decrypt.cb877afcdd0c01fb@@Base-0x3880>
   144ce:	movaps XMMWORD PTR [rip+0xb82b],xmm0        # 1fd00 <dlopen@plt+0x36f0>
   144d5:	xor    BYTE PTR [rip+0xb834],0x58        # 1fd10 <dlopen@plt+0x3700>
   144dc:	xor    BYTE PTR [rip+0xb82e],0x58        # 1fd11 <dlopen@plt+0x3701>
   144e3:	xor    BYTE PTR [rip+0xb828],0x58        # 1fd12 <dlopen@plt+0x3702>
   144ea:	xor    BYTE PTR [rip+0xb822],0x58        # 1fd13 <dlopen@plt+0x3703>
   144f1:	xor    BYTE PTR [rip+0xb81c],0x58        # 1fd14 <dlopen@plt+0x3704>
   144f8:	xor    BYTE PTR [rip+0xb816],0x58        # 1fd15 <dlopen@plt+0x3705>
   144ff:	xor    BYTE PTR [rip+0xb810],0x58        # 1fd16 <dlopen@plt+0x3706>
   14506:	ret
   14507:	int3
   14508:	int3
   14509:	int3
   1450a:	int3
   1450b:	int3
   1450c:	int3
   1450d:	int3
   1450e:	int3
   1450f:	int3

0000000000014510 <decrypt.c5b4d83a9befef36@@Base>:
   14510:	movaps xmm0,XMMWORD PTR [rip+0xb7c9]        # 1fce0 <dlopen@plt+0x36d0>
   14517:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2842]        # 6d60 <decrypt.cb877afcdd0c01fb@@Base-0x3b70>
   1451e:	movaps XMMWORD PTR [rip+0xb7bb],xmm0        # 1fce0 <dlopen@plt+0x36d0>
   14525:	xor    BYTE PTR [rip+0xb7c4],0x44        # 1fcf0 <dlopen@plt+0x36e0>
   1452c:	xor    BYTE PTR [rip+0xb7be],0x44        # 1fcf1 <dlopen@plt+0x36e1>
   14533:	xor    BYTE PTR [rip+0xb7b8],0x44        # 1fcf2 <dlopen@plt+0x36e2>
   1453a:	xor    BYTE PTR [rip+0xb7b2],0x44        # 1fcf3 <dlopen@plt+0x36e3>
   14541:	xor    BYTE PTR [rip+0xb7ac],0x44        # 1fcf4 <dlopen@plt+0x36e4>
   14548:	xor    BYTE PTR [rip+0xb7a6],0x44        # 1fcf5 <dlopen@plt+0x36e5>
   1454f:	ret

0000000000014550 <decrypt.fbbf9b1b7a91e7b1@@Base>:
   14550:	xor    BYTE PTR [rip+0xb76f],0xfd        # 1fcc6 <dlopen@plt+0x36b6>
   14557:	xor    BYTE PTR [rip+0xb769],0xfd        # 1fcc7 <dlopen@plt+0x36b7>
   1455e:	xor    BYTE PTR [rip+0xb763],0xfd        # 1fcc8 <dlopen@plt+0x36b8>
   14565:	xor    BYTE PTR [rip+0xb75d],0xfd        # 1fcc9 <dlopen@plt+0x36b9>
   1456c:	xor    BYTE PTR [rip+0xb757],0xfd        # 1fcca <dlopen@plt+0x36ba>
   14573:	xor    BYTE PTR [rip+0xb751],0xfd        # 1fccb <dlopen@plt+0x36bb>
   1457a:	xor    BYTE PTR [rip+0xb74b],0xfd        # 1fccc <dlopen@plt+0x36bc>
   14581:	xor    BYTE PTR [rip+0xb745],0xfd        # 1fccd <dlopen@plt+0x36bd>
   14588:	xor    BYTE PTR [rip+0xb73f],0xfd        # 1fcce <dlopen@plt+0x36be>
   1458f:	xor    BYTE PTR [rip+0xb739],0xfd        # 1fccf <dlopen@plt+0x36bf>
   14596:	xor    BYTE PTR [rip+0xb733],0xfd        # 1fcd0 <dlopen@plt+0x36c0>
   1459d:	xor    BYTE PTR [rip+0xb72d],0xfd        # 1fcd1 <dlopen@plt+0x36c1>
   145a4:	xor    BYTE PTR [rip+0xb727],0xfd        # 1fcd2 <dlopen@plt+0x36c2>
   145ab:	xor    BYTE PTR [rip+0xb721],0xfd        # 1fcd3 <dlopen@plt+0x36c3>
   145b2:	xor    BYTE PTR [rip+0xb71b],0xfd        # 1fcd4 <dlopen@plt+0x36c4>
   145b9:	ret
   145ba:	int3
   145bb:	int3
   145bc:	int3
   145bd:	int3
   145be:	int3
   145bf:	int3

00000000000145c0 <decrypt.b48829c36c8641d2@@Base>:
   145c0:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff2b09]        # 70d0 <decrypt.cb877afcdd0c01fb@@Base-0x3800>
   145c7:	movaps xmm1,XMMWORD PTR [rip+0xb6c2]        # 1fc90 <dlopen@plt+0x3680>
   145ce:	xorps  xmm1,xmm0
   145d1:	movaps XMMWORD PTR [rip+0xb6b8],xmm1        # 1fc90 <dlopen@plt+0x3680>
   145d8:	movaps xmm1,XMMWORD PTR [rip+0xb6c1]        # 1fca0 <dlopen@plt+0x3690>
   145df:	xorps  xmm1,xmm0
   145e2:	movaps XMMWORD PTR [rip+0xb6b7],xmm1        # 1fca0 <dlopen@plt+0x3690>
   145e9:	xorps  xmm0,XMMWORD PTR [rip+0xb6c0]        # 1fcb0 <dlopen@plt+0x36a0>
   145f0:	movaps XMMWORD PTR [rip+0xb6b9],xmm0        # 1fcb0 <dlopen@plt+0x36a0>
   145f7:	xor    BYTE PTR [rip+0xb6c2],0x9e        # 1fcc0 <dlopen@plt+0x36b0>
   145fe:	xor    BYTE PTR [rip+0xb6bc],0x9e        # 1fcc1 <dlopen@plt+0x36b1>
   14605:	xor    BYTE PTR [rip+0xb6b6],0x9e        # 1fcc2 <dlopen@plt+0x36b2>
   1460c:	xor    BYTE PTR [rip+0xb6b0],0x9e        # 1fcc3 <dlopen@plt+0x36b3>
   14613:	xor    BYTE PTR [rip+0xb6aa],0x9e        # 1fcc4 <dlopen@plt+0x36b4>
   1461a:	xor    BYTE PTR [rip+0xb6a4],0x9e        # 1fcc5 <dlopen@plt+0x36b5>
   14621:	ret
   14622:	int3
   14623:	int3
   14624:	int3
   14625:	int3
   14626:	int3
   14627:	int3
   14628:	int3
   14629:	int3
   1462a:	int3
   1462b:	int3
   1462c:	int3
   1462d:	int3
   1462e:	int3
   1462f:	int3

0000000000014630 <decrypt.f98292c28adf4949@@Base>:
   14630:	xor    BYTE PTR [rip+0xb647],0x1e        # 1fc7e <dlopen@plt+0x366e>
   14637:	xor    BYTE PTR [rip+0xb641],0x1e        # 1fc7f <dlopen@plt+0x366f>
   1463e:	xor    BYTE PTR [rip+0xb63b],0x1e        # 1fc80 <dlopen@plt+0x3670>
   14645:	xor    BYTE PTR [rip+0xb635],0x1e        # 1fc81 <dlopen@plt+0x3671>
   1464c:	xor    BYTE PTR [rip+0xb62f],0x1e        # 1fc82 <dlopen@plt+0x3672>
   14653:	xor    BYTE PTR [rip+0xb629],0x1e        # 1fc83 <dlopen@plt+0x3673>
   1465a:	xor    BYTE PTR [rip+0xb623],0x1e        # 1fc84 <dlopen@plt+0x3674>
   14661:	xor    BYTE PTR [rip+0xb61d],0x1e        # 1fc85 <dlopen@plt+0x3675>
   14668:	xor    BYTE PTR [rip+0xb617],0x1e        # 1fc86 <dlopen@plt+0x3676>
   1466f:	ret

0000000000014670 <decrypt.b4503504f315f35b@@Base>:
   14670:	xor    BYTE PTR [rip+0xb5fc],0xea        # 1fc73 <dlopen@plt+0x3663>
   14677:	xor    BYTE PTR [rip+0xb5f6],0xea        # 1fc74 <dlopen@plt+0x3664>
   1467e:	xor    BYTE PTR [rip+0xb5f0],0xea        # 1fc75 <dlopen@plt+0x3665>
   14685:	xor    BYTE PTR [rip+0xb5ea],0xea        # 1fc76 <dlopen@plt+0x3666>
   1468c:	xor    BYTE PTR [rip+0xb5e4],0xea        # 1fc77 <dlopen@plt+0x3667>
   14693:	xor    BYTE PTR [rip+0xb5de],0xea        # 1fc78 <dlopen@plt+0x3668>
   1469a:	xor    BYTE PTR [rip+0xb5d8],0xea        # 1fc79 <dlopen@plt+0x3669>
   146a1:	xor    BYTE PTR [rip+0xb5d2],0xea        # 1fc7a <dlopen@plt+0x366a>
   146a8:	xor    BYTE PTR [rip+0xb5cc],0xea        # 1fc7b <dlopen@plt+0x366b>
   146af:	xor    BYTE PTR [rip+0xb5c6],0xea        # 1fc7c <dlopen@plt+0x366c>
   146b6:	xor    BYTE PTR [rip+0xb5c0],0xea        # 1fc7d <dlopen@plt+0x366d>
   146bd:	ret
   146be:	int3
   146bf:	int3

00000000000146c0 <decrypt.3de0873bd2589105@@Base>:
   146c0:	movaps xmm0,XMMWORD PTR [rip+0xb599]        # 1fc60 <dlopen@plt+0x3650>
   146c7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff28f2]        # 6fc0 <decrypt.cb877afcdd0c01fb@@Base-0x3910>
   146ce:	movaps XMMWORD PTR [rip+0xb58b],xmm0        # 1fc60 <dlopen@plt+0x3650>
   146d5:	xor    BYTE PTR [rip+0xb594],0x80        # 1fc70 <dlopen@plt+0x3660>
   146dc:	xor    BYTE PTR [rip+0xb58e],0x80        # 1fc71 <dlopen@plt+0x3661>
   146e3:	xor    BYTE PTR [rip+0xb588],0x80        # 1fc72 <dlopen@plt+0x3662>
   146ea:	ret
   146eb:	int3
   146ec:	int3
   146ed:	int3
   146ee:	int3
   146ef:	int3

00000000000146f0 <decrypt.17727ec453bfe211@@Base>:
   146f0:	movaps xmm0,XMMWORD PTR [rip+0xb549]        # 1fc40 <dlopen@plt+0x3630>
   146f7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff27b2]        # 6eb0 <decrypt.cb877afcdd0c01fb@@Base-0x3a20>
   146fe:	movaps XMMWORD PTR [rip+0xb53b],xmm0        # 1fc40 <dlopen@plt+0x3630>
   14705:	xor    BYTE PTR [rip+0xb544],0x6d        # 1fc50 <dlopen@plt+0x3640>
   1470c:	xor    BYTE PTR [rip+0xb53e],0x6d        # 1fc51 <dlopen@plt+0x3641>
   14713:	xor    BYTE PTR [rip+0xb538],0x6d        # 1fc52 <dlopen@plt+0x3642>
   1471a:	ret
   1471b:	int3
   1471c:	int3
   1471d:	int3
   1471e:	int3
   1471f:	int3

0000000000014720 <decrypt.7607de0dc2205b73@@Base>:
   14720:	movaps xmm0,XMMWORD PTR [rip+0xb4f9]        # 1fc20 <dlopen@plt+0x3610>
   14727:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff2ce2]        # 7410 <decrypt.cb877afcdd0c01fb@@Base-0x34c0>
   1472e:	movaps XMMWORD PTR [rip+0xb4eb],xmm0        # 1fc20 <dlopen@plt+0x3610>
   14735:	xor    BYTE PTR [rip+0xb4f4],0x84        # 1fc30 <dlopen@plt+0x3620>
   1473c:	xor    BYTE PTR [rip+0xb4ee],0x84        # 1fc31 <dlopen@plt+0x3621>
   14743:	xor    BYTE PTR [rip+0xb4e8],0x84        # 1fc32 <dlopen@plt+0x3622>
   1474a:	xor    BYTE PTR [rip+0xb4e2],0x84        # 1fc33 <dlopen@plt+0x3623>
   14751:	xor    BYTE PTR [rip+0xb4dc],0x84        # 1fc34 <dlopen@plt+0x3624>
   14758:	xor    BYTE PTR [rip+0xb4d6],0x84        # 1fc35 <dlopen@plt+0x3625>
   1475f:	xor    BYTE PTR [rip+0xb4d0],0x84        # 1fc36 <dlopen@plt+0x3626>
   14766:	xor    BYTE PTR [rip+0xb4ca],0x84        # 1fc37 <dlopen@plt+0x3627>
   1476d:	xor    BYTE PTR [rip+0xb4c4],0x84        # 1fc38 <dlopen@plt+0x3628>
   14774:	xor    BYTE PTR [rip+0xb4be],0x84        # 1fc39 <dlopen@plt+0x3629>
   1477b:	xor    BYTE PTR [rip+0xb4b8],0x84        # 1fc3a <dlopen@plt+0x362a>
   14782:	ret
   14783:	int3
   14784:	int3
   14785:	int3
   14786:	int3
   14787:	int3
   14788:	int3
   14789:	int3
   1478a:	int3
   1478b:	int3
   1478c:	int3
   1478d:	int3
   1478e:	int3
   1478f:	int3
   14790:	push   rbp
   14791:	push   r14
   14793:	push   rbx
   14794:	sub    rsp,0x100
   1479b:	mov    r11,rcx
   1479e:	mov    ecx,esi
   147a0:	mov    r10,rdi
   147a3:	test   al,al
   147a5:	je     147e1 <decrypt.7607de0dc2205b73@@Base+0xc1>
   147a7:	movaps XMMWORD PTR [rsp+0x60],xmm0
   147ac:	movaps XMMWORD PTR [rsp+0x70],xmm1
   147b1:	movaps XMMWORD PTR [rsp+0x80],xmm2
   147b9:	movaps XMMWORD PTR [rsp+0x90],xmm3
   147c1:	movaps XMMWORD PTR [rsp+0xa0],xmm4
   147c9:	movaps XMMWORD PTR [rsp+0xb0],xmm5
   147d1:	movaps XMMWORD PTR [rsp+0xc0],xmm6
   147d9:	movaps XMMWORD PTR [rsp+0xd0],xmm7
   147e1:	mov    QWORD PTR [rsp+0x40],rdx
   147e6:	mov    QWORD PTR [rsp+0x48],r11
   147eb:	mov    QWORD PTR [rsp+0x50],r8
   147f0:	mov    QWORD PTR [rsp+0x58],r9
   147f5:	mov    eax,ecx
   147f7:	and    eax,0x40
   147fa:	shr    eax,0x6
   147fd:	mov    edx,ecx
   147ff:	and    edx,0x410000
   14805:	cmp    edx,0x410000
   1480b:	sete   dl
   1480e:	or     dl,al
   14810:	mov    BYTE PTR [rsp+0xb],dl
   14814:	mov    ebp,0x6d91b214
   14819:	lea    rax,[rsp+0xe0]
   14821:	lea    r9,[rsp+0x30]
   14826:	lea    r11,[rsp+0x120]
   1482e:	movabs r14,0x3000000010
   14838:	mov    edx,0xc58e8ada
   1483d:	mov    esi,0xe84647e9
   14842:	cs nop WORD PTR [rax+rax*1+0x0]
   1484c:	nop    DWORD PTR [rax+0x0]
   14850:	cmp    ebp,0x43a10475
   14856:	jg     148d0 <decrypt.7607de0dc2205b73@@Base+0x1b0>
   14858:	cmp    ebp,0xc58e8ada
   1485e:	je     14905 <decrypt.7607de0dc2205b73@@Base+0x1e5>
   14864:	cmp    ebp,0xd9c7ee09
   1486a:	je     1492b <decrypt.7607de0dc2205b73@@Base+0x20b>
   14870:	cmp    ebp,0xe84647e9
   14876:	jne    14850 <decrypt.7607de0dc2205b73@@Base+0x130>
   14878:	mov    QWORD PTR [rsp+0x18],rax
   1487d:	mov    rbp,QWORD PTR [rsp+0x18]
   14882:	mov    QWORD PTR [rsp+0x10],rax
   14887:	mov    rbp,QWORD PTR [rsp+0x10]
   1488c:	mov    QWORD PTR [rsp+0x20],rbp
   14891:	mov    rbp,QWORD PTR [rsp+0x20]
   14896:	mov    QWORD PTR [rbp+0x10],r9
   1489a:	mov    QWORD PTR [rbp+0x8],r11
   1489e:	mov    QWORD PTR [rbp+0x0],r14
   148a2:	mov    rbp,QWORD PTR [rsp+0x10]
   148a7:	mov    QWORD PTR [rsp+0x28],rbp
   148ac:	mov    rbp,QWORD PTR [rsp+0x28]
   148b1:	mov    ebp,DWORD PTR [rbp+0x0]
   148b4:	mov    DWORD PTR [rsp+0xc],ebp
   148b8:	mov    ebp,DWORD PTR [rsp+0xc]
   148bc:	cmp    ebp,0x29
   148bf:	mov    ebp,0x62cab627
   148c4:	cmovb  ebp,edx
   148c7:	jmp    14850 <decrypt.7607de0dc2205b73@@Base+0x130>
   148c9:	nop    DWORD PTR [rax+0x0]
   148d0:	cmp    ebp,0x43a10476
   148d6:	je     1495d <decrypt.7607de0dc2205b73@@Base+0x23d>
   148dc:	cmp    ebp,0x62cab627
   148e2:	je     14942 <decrypt.7607de0dc2205b73@@Base+0x222>
   148e4:	cmp    ebp,0x6d91b214
   148ea:	jne    14850 <decrypt.7607de0dc2205b73@@Base+0x130>
   148f0:	cmp    BYTE PTR [rsp+0xb],0x0
   148f5:	mov    ebp,0x43a10476
   148fa:	cmovne ebp,esi
   148fd:	xor    r8d,r8d
   14900:	jmp    14850 <decrypt.7607de0dc2205b73@@Base+0x130>
   14905:	mov    rbp,QWORD PTR [rsp+0x10]
   1490a:	movsxd rbx,DWORD PTR [rsp+0xc]
   1490f:	add    rbx,QWORD PTR [rbp+0x10]
   14913:	mov    ebp,DWORD PTR [rsp+0xc]
   14917:	add    ebp,0x8
   1491a:	mov    rdi,QWORD PTR [rsp+0x28]
   1491f:	mov    DWORD PTR [rdi],ebp
   14921:	mov    ebp,0xd9c7ee09
   14926:	jmp    14850 <decrypt.7607de0dc2205b73@@Base+0x130>
   1492b:	mov    r8d,DWORD PTR [rbx]
   1492e:	mov    rdi,QWORD PTR [rsp+0x20]
   14933:	mov    rdi,QWORD PTR [rsp+0x18]
   14938:	mov    ebp,0x43a10476
   1493d:	jmp    14850 <decrypt.7607de0dc2205b73@@Base+0x130>
   14942:	mov    rdi,QWORD PTR [rsp+0x10]
   14947:	mov    rbx,QWORD PTR [rdi+0x8]
   1494b:	lea    rbp,[rbx+0x8]
   1494f:	mov    QWORD PTR [rdi+0x8],rbp
   14953:	mov    ebp,0xd9c7ee09
   14958:	jmp    14850 <decrypt.7607de0dc2205b73@@Base+0x130>
   1495d:	lea    rdi,[rip+0xb5ca]        # 1ff2e <dlopen@plt+0x391e>
   14964:	mov    esi,0xffffff9c
   14969:	mov    rdx,r10
   1496c:	call   15e70 <decrypt.7607de0dc2205b73@@Base+0x1750>
   14971:	add    rsp,0x100
   14978:	pop    rbx
   14979:	pop    r14
   1497b:	pop    rbp
   1497c:	ret
   1497d:	int3
   1497e:	int3
   1497f:	int3
   14980:	push   rbp
   14981:	push   r14
   14983:	push   rbx
   14984:	sub    rsp,0x100
   1498b:	mov    r11,rcx
   1498e:	mov    ecx,esi
   14990:	mov    r10,rdi
   14993:	test   al,al
   14995:	je     149d1 <decrypt.7607de0dc2205b73@@Base+0x2b1>
   14997:	movaps XMMWORD PTR [rsp+0x60],xmm0
   1499c:	movaps XMMWORD PTR [rsp+0x70],xmm1
   149a1:	movaps XMMWORD PTR [rsp+0x80],xmm2
   149a9:	movaps XMMWORD PTR [rsp+0x90],xmm3
   149b1:	movaps XMMWORD PTR [rsp+0xa0],xmm4
   149b9:	movaps XMMWORD PTR [rsp+0xb0],xmm5
   149c1:	movaps XMMWORD PTR [rsp+0xc0],xmm6
   149c9:	movaps XMMWORD PTR [rsp+0xd0],xmm7
   149d1:	mov    QWORD PTR [rsp+0x40],rdx
   149d6:	mov    QWORD PTR [rsp+0x48],r11
   149db:	mov    QWORD PTR [rsp+0x50],r8
   149e0:	mov    QWORD PTR [rsp+0x58],r9
   149e5:	mov    eax,ecx
   149e7:	and    eax,0x40
   149ea:	shr    eax,0x6
   149ed:	mov    edx,ecx
   149ef:	and    edx,0x410000
   149f5:	cmp    edx,0x410000
   149fb:	sete   dl
   149fe:	or     dl,al
   14a00:	mov    BYTE PTR [rsp+0xb],dl
   14a04:	mov    ebp,0xf5eb719b
   14a09:	lea    rax,[rsp+0xe0]
   14a11:	lea    r9,[rsp+0x30]
   14a16:	lea    r11,[rsp+0x120]
   14a1e:	movabs r14,0x3000000010
   14a28:	mov    edx,0x6308226
   14a2d:	mov    esi,0xd58683b1
   14a32:	cs nop WORD PTR [rax+rax*1+0x0]
   14a3c:	nop    DWORD PTR [rax+0x0]
   14a40:	cmp    ebp,0xd58683b0
   14a46:	jg     14a70 <decrypt.7607de0dc2205b73@@Base+0x350>
   14a48:	cmp    ebp,0x8c661451
   14a4e:	je     14a9e <decrypt.7607de0dc2205b73@@Base+0x37e>
   14a50:	cmp    ebp,0xa5a1ba8c
   14a56:	je     14b06 <decrypt.7607de0dc2205b73@@Base+0x3e6>
   14a5c:	cmp    ebp,0xaca926ad
   14a62:	jne    14a40 <decrypt.7607de0dc2205b73@@Base+0x320>
   14a64:	jmp    14b47 <decrypt.7607de0dc2205b73@@Base+0x427>
   14a69:	nop    DWORD PTR [rax+0x0]
   14a70:	cmp    ebp,0xd58683b1
   14a76:	je     14ab2 <decrypt.7607de0dc2205b73@@Base+0x392>
   14a78:	cmp    ebp,0x6308226
   14a7e:	je     14b21 <decrypt.7607de0dc2205b73@@Base+0x401>
   14a84:	cmp    ebp,0xf5eb719b
   14a8a:	jne    14a40 <decrypt.7607de0dc2205b73@@Base+0x320>
   14a8c:	cmp    BYTE PTR [rsp+0xb],0x0
   14a91:	mov    ebp,0xaca926ad
   14a96:	cmovne ebp,esi
   14a99:	xor    r8d,r8d
   14a9c:	jmp    14a40 <decrypt.7607de0dc2205b73@@Base+0x320>
   14a9e:	mov    r8d,DWORD PTR [rbx]
   14aa1:	mov    rdi,QWORD PTR [rsp+0x20]
   14aa6:	mov    rdi,QWORD PTR [rsp+0x18]
   14aab:	mov    ebp,0xaca926ad
   14ab0:	jmp    14a40 <decrypt.7607de0dc2205b73@@Base+0x320>
   14ab2:	mov    QWORD PTR [rsp+0x18],rax
   14ab7:	mov    rbp,QWORD PTR [rsp+0x18]
   14abc:	mov    QWORD PTR [rsp+0x10],rax
   14ac1:	mov    rbp,QWORD PTR [rsp+0x10]
   14ac6:	mov    QWORD PTR [rsp+0x20],rbp
   14acb:	mov    rbp,QWORD PTR [rsp+0x20]
   14ad0:	mov    QWORD PTR [rbp+0x10],r9
   14ad4:	mov    QWORD PTR [rbp+0x8],r11
   14ad8:	mov    QWORD PTR [rbp+0x0],r14
   14adc:	mov    rbp,QWORD PTR [rsp+0x10]
   14ae1:	mov    QWORD PTR [rsp+0x28],rbp
   14ae6:	mov    rbp,QWORD PTR [rsp+0x28]
   14aeb:	mov    ebp,DWORD PTR [rbp+0x0]
   14aee:	mov    DWORD PTR [rsp+0xc],ebp
   14af2:	mov    ebp,DWORD PTR [rsp+0xc]
   14af6:	cmp    ebp,0x29
   14af9:	mov    ebp,0xa5a1ba8c
   14afe:	cmovb  ebp,edx
   14b01:	jmp    14a40 <decrypt.7607de0dc2205b73@@Base+0x320>
   14b06:	mov    rdi,QWORD PTR [rsp+0x10]
   14b0b:	mov    rbx,QWORD PTR [rdi+0x8]
   14b0f:	lea    rbp,[rbx+0x8]
   14b13:	mov    QWORD PTR [rdi+0x8],rbp
   14b17:	mov    ebp,0x8c661451
   14b1c:	jmp    14a40 <decrypt.7607de0dc2205b73@@Base+0x320>
   14b21:	mov    rbp,QWORD PTR [rsp+0x10]
   14b26:	movsxd rbx,DWORD PTR [rsp+0xc]
   14b2b:	add    rbx,QWORD PTR [rbp+0x10]
   14b2f:	mov    ebp,DWORD PTR [rsp+0xc]
   14b33:	add    ebp,0x8
   14b36:	mov    rdi,QWORD PTR [rsp+0x28]
   14b3b:	mov    DWORD PTR [rdi],ebp
   14b3d:	mov    ebp,0x8c661451
   14b42:	jmp    14a40 <decrypt.7607de0dc2205b73@@Base+0x320>
   14b47:	lea    rdi,[rip+0xb3b2]        # 1ff00 <dlopen@plt+0x38f0>
   14b4e:	mov    esi,0xffffff9c
   14b53:	mov    rdx,r10
   14b56:	call   15e70 <decrypt.7607de0dc2205b73@@Base+0x1750>
   14b5b:	add    rsp,0x100
   14b62:	pop    rbx
   14b63:	pop    r14
   14b65:	pop    rbp
   14b66:	ret
   14b67:	int3
   14b68:	int3
   14b69:	int3
   14b6a:	int3
   14b6b:	int3
   14b6c:	int3
   14b6d:	int3
   14b6e:	int3
   14b6f:	int3
   14b70:	push   rbp
   14b71:	push   r15
   14b73:	push   r14
   14b75:	push   rbx
   14b76:	sub    rsp,0xf8
   14b7d:	mov    r10,rcx
   14b80:	mov    ecx,edx
   14b82:	mov    rdx,rsi
   14b85:	mov    esi,edi
   14b87:	test   al,al
   14b89:	je     14bc5 <decrypt.7607de0dc2205b73@@Base+0x4a5>
   14b8b:	movaps XMMWORD PTR [rsp+0x60],xmm0
   14b90:	movaps XMMWORD PTR [rsp+0x70],xmm1
   14b95:	movaps XMMWORD PTR [rsp+0x80],xmm2
   14b9d:	movaps XMMWORD PTR [rsp+0x90],xmm3
   14ba5:	movaps XMMWORD PTR [rsp+0xa0],xmm4
   14bad:	movaps XMMWORD PTR [rsp+0xb0],xmm5
   14bb5:	movaps XMMWORD PTR [rsp+0xc0],xmm6
   14bbd:	movaps XMMWORD PTR [rsp+0xd0],xmm7
   14bc5:	mov    QWORD PTR [rsp+0x48],r10
   14bca:	mov    QWORD PTR [rsp+0x50],r8
   14bcf:	mov    QWORD PTR [rsp+0x58],r9
   14bd4:	mov    eax,ecx
   14bd6:	and    eax,0x40
   14bd9:	shr    eax,0x6
   14bdc:	mov    edi,ecx
   14bde:	and    edi,0x410000
   14be4:	cmp    edi,0x410000
   14bea:	sete   bl
   14bed:	or     bl,al
   14bef:	mov    BYTE PTR [rsp+0xb],bl
   14bf3:	mov    ebp,0xda0711ee
   14bf8:	mov    r9d,0x84f00b7
   14bfe:	lea    rdi,[rsp+0xe0]
   14c06:	lea    r10,[rsp+0x30]
   14c0b:	lea    r11,[rsp+0x120]
   14c13:	movabs r14,0x3000000018
   14c1d:	mov    r15d,0x768897c1
   14c23:	cs nop WORD PTR [rax+rax*1+0x0]
   14c2d:	nop    DWORD PTR [rax]
   14c30:	cmp    ebp,0x84f00b6
   14c36:	jg     14c70 <decrypt.7607de0dc2205b73@@Base+0x550>
   14c38:	cmp    ebp,0xb6317cb6
   14c3e:	je     14caf <decrypt.7607de0dc2205b73@@Base+0x58f>
   14c40:	cmp    ebp,0xb6be0216
   14c46:	je     14d36 <decrypt.7607de0dc2205b73@@Base+0x616>
   14c4c:	cmp    ebp,0xda0711ee
   14c52:	jne    14c30 <decrypt.7607de0dc2205b73@@Base+0x510>
   14c54:	cmp    BYTE PTR [rsp+0xb],0x0
   14c59:	mov    ebp,0xb6be0216
   14c5e:	cmovne ebp,r9d
   14c62:	xor    r8d,r8d
   14c65:	jmp    14c30 <decrypt.7607de0dc2205b73@@Base+0x510>
   14c67:	nop    WORD PTR [rax+rax*1+0x0]
   14c70:	cmp    ebp,0x84f00b7
   14c76:	je     14cc6 <decrypt.7607de0dc2205b73@@Base+0x5a6>
   14c78:	cmp    ebp,0x5adca2a5
   14c7e:	je     14d1b <decrypt.7607de0dc2205b73@@Base+0x5fb>
   14c84:	cmp    ebp,0x768897c1
   14c8a:	jne    14c30 <decrypt.7607de0dc2205b73@@Base+0x510>
   14c8c:	mov    rbp,QWORD PTR [rsp+0x10]
   14c91:	movsxd rax,DWORD PTR [rsp+0xc]
   14c96:	add    rax,QWORD PTR [rbp+0x10]
   14c9a:	mov    ebp,DWORD PTR [rsp+0xc]
   14c9e:	add    ebp,0x8
   14ca1:	mov    rbx,QWORD PTR [rsp+0x28]
   14ca6:	mov    DWORD PTR [rbx],ebp
   14ca8:	mov    ebp,0xb6317cb6
   14cad:	jmp    14c30 <decrypt.7607de0dc2205b73@@Base+0x510>
   14caf:	mov    r8d,DWORD PTR [rax]
   14cb2:	mov    rbx,QWORD PTR [rsp+0x20]
   14cb7:	mov    rbx,QWORD PTR [rsp+0x18]
   14cbc:	mov    ebp,0xb6be0216
   14cc1:	jmp    14c30 <decrypt.7607de0dc2205b73@@Base+0x510>
   14cc6:	mov    QWORD PTR [rsp+0x18],rdi
   14ccb:	mov    rbp,QWORD PTR [rsp+0x18]
   14cd0:	mov    QWORD PTR [rsp+0x10],rdi
   14cd5:	mov    rbp,QWORD PTR [rsp+0x10]
   14cda:	mov    QWORD PTR [rsp+0x20],rbp
   14cdf:	mov    rbp,QWORD PTR [rsp+0x20]
   14ce4:	mov    QWORD PTR [rbp+0x10],r10
   14ce8:	mov    QWORD PTR [rbp+0x8],r11
   14cec:	mov    QWORD PTR [rbp+0x0],r14
   14cf0:	mov    rbp,QWORD PTR [rsp+0x10]
   14cf5:	mov    QWORD PTR [rsp+0x28],rbp
   14cfa:	mov    rbp,QWORD PTR [rsp+0x28]
   14cff:	mov    ebp,DWORD PTR [rbp+0x0]
   14d02:	mov    DWORD PTR [rsp+0xc],ebp
   14d06:	mov    ebp,DWORD PTR [rsp+0xc]
   14d0a:	cmp    ebp,0x29
   14d0d:	mov    ebp,0x5adca2a5
   14d12:	cmovb  ebp,r15d
   14d16:	jmp    14c30 <decrypt.7607de0dc2205b73@@Base+0x510>
   14d1b:	mov    rbx,QWORD PTR [rsp+0x10]
   14d20:	mov    rax,QWORD PTR [rbx+0x8]
   14d24:	lea    rbp,[rax+0x8]
   14d28:	mov    QWORD PTR [rbx+0x8],rbp
   14d2c:	mov    ebp,0xb6317cb6
   14d31:	jmp    14c30 <decrypt.7607de0dc2205b73@@Base+0x510>
   14d36:	lea    rdi,[rip+0xb193]        # 1fed0 <dlopen@plt+0x38c0>
   14d3d:	call   15e70 <decrypt.7607de0dc2205b73@@Base+0x1750>
   14d42:	add    rsp,0xf8
   14d49:	pop    rbx
   14d4a:	pop    r14
   14d4c:	pop    r15
   14d4e:	pop    rbp
   14d4f:	ret
   14d50:	push   rbp
   14d51:	push   r15
   14d53:	push   r14
   14d55:	push   rbx
   14d56:	sub    rsp,0xf8
   14d5d:	mov    r10,rcx
   14d60:	mov    ecx,edx
   14d62:	mov    rdx,rsi
   14d65:	mov    esi,edi
   14d67:	test   al,al
   14d69:	je     14da5 <decrypt.7607de0dc2205b73@@Base+0x685>
   14d6b:	movaps XMMWORD PTR [rsp+0x60],xmm0
   14d70:	movaps XMMWORD PTR [rsp+0x70],xmm1
   14d75:	movaps XMMWORD PTR [rsp+0x80],xmm2
   14d7d:	movaps XMMWORD PTR [rsp+0x90],xmm3
   14d85:	movaps XMMWORD PTR [rsp+0xa0],xmm4
   14d8d:	movaps XMMWORD PTR [rsp+0xb0],xmm5
   14d95:	movaps XMMWORD PTR [rsp+0xc0],xmm6
   14d9d:	movaps XMMWORD PTR [rsp+0xd0],xmm7
   14da5:	mov    QWORD PTR [rsp+0x48],r10
   14daa:	mov    QWORD PTR [rsp+0x50],r8
   14daf:	mov    QWORD PTR [rsp+0x58],r9
   14db4:	mov    eax,ecx
   14db6:	and    eax,0x40
   14db9:	shr    eax,0x6
   14dbc:	mov    edi,ecx
   14dbe:	and    edi,0x410000
   14dc4:	cmp    edi,0x410000
   14dca:	sete   bl
   14dcd:	or     bl,al
   14dcf:	mov    BYTE PTR [rsp+0xb],bl
   14dd3:	mov    ebp,0x515026e1
   14dd8:	lea    rax,[rsp+0xe0]
   14de0:	lea    r9,[rsp+0x30]
   14de5:	lea    r10,[rsp+0x120]
   14ded:	movabs r11,0x3000000018
   14df7:	mov    r14d,0x34f6b4af
   14dfd:	mov    r15d,0x8654496d
   14e03:	cs nop WORD PTR [rax+rax*1+0x0]
   14e0d:	nop    DWORD PTR [rax]
   14e10:	cmp    ebp,0x34f6b4ae
   14e16:	jg     14e40 <decrypt.7607de0dc2205b73@@Base+0x720>
   14e18:	cmp    ebp,0x8654496d
   14e1e:	je     14e6f <decrypt.7607de0dc2205b73@@Base+0x74f>
   14e20:	cmp    ebp,0xe202db58
   14e26:	je     14eea <decrypt.7607de0dc2205b73@@Base+0x7ca>
   14e2c:	cmp    ebp,0x8581d09
   14e32:	jne    14e10 <decrypt.7607de0dc2205b73@@Base+0x6f0>
   14e34:	jmp    14f1c <decrypt.7607de0dc2205b73@@Base+0x7fc>
   14e39:	nop    DWORD PTR [rax+0x0]
   14e40:	cmp    ebp,0x34f6b4af
   14e46:	je     14ec4 <decrypt.7607de0dc2205b73@@Base+0x7a4>
   14e48:	cmp    ebp,0x567f50c4
   14e4e:	je     14f01 <decrypt.7607de0dc2205b73@@Base+0x7e1>
   14e54:	cmp    ebp,0x515026e1
   14e5a:	jne    14e10 <decrypt.7607de0dc2205b73@@Base+0x6f0>
   14e5c:	cmp    BYTE PTR [rsp+0xb],0x0
   14e61:	mov    ebp,0x8581d09
   14e66:	cmovne ebp,r15d
   14e6a:	xor    r8d,r8d
   14e6d:	jmp    14e10 <decrypt.7607de0dc2205b73@@Base+0x6f0>
   14e6f:	mov    QWORD PTR [rsp+0x18],rax
   14e74:	mov    rbp,QWORD PTR [rsp+0x18]
   14e79:	mov    QWORD PTR [rsp+0x10],rax
   14e7e:	mov    rbp,QWORD PTR [rsp+0x10]
   14e83:	mov    QWORD PTR [rsp+0x20],rbp
   14e88:	mov    rbp,QWORD PTR [rsp+0x20]
   14e8d:	mov    QWORD PTR [rbp+0x10],r9
   14e91:	mov    QWORD PTR [rbp+0x8],r10
   14e95:	mov    QWORD PTR [rbp+0x0],r11
   14e99:	mov    rbp,QWORD PTR [rsp+0x10]
   14e9e:	mov    QWORD PTR [rsp+0x28],rbp
   14ea3:	mov    rbp,QWORD PTR [rsp+0x28]
   14ea8:	mov    ebp,DWORD PTR [rbp+0x0]
   14eab:	mov    DWORD PTR [rsp+0xc],ebp
   14eaf:	mov    ebp,DWORD PTR [rsp+0xc]
   14eb3:	cmp    ebp,0x29
   14eb6:	mov    ebp,0x567f50c4
   14ebb:	cmovb  ebp,r14d
   14ebf:	jmp    14e10 <decrypt.7607de0dc2205b73@@Base+0x6f0>
   14ec4:	mov    rbp,QWORD PTR [rsp+0x10]
   14ec9:	movsxd rdi,DWORD PTR [rsp+0xc]
   14ece:	add    rdi,QWORD PTR [rbp+0x10]
   14ed2:	mov    ebp,DWORD PTR [rsp+0xc]
   14ed6:	add    ebp,0x8
   14ed9:	mov    rbx,QWORD PTR [rsp+0x28]
   14ede:	mov    DWORD PTR [rbx],ebp
   14ee0:	mov    ebp,0xe202db58
   14ee5:	jmp    14e10 <decrypt.7607de0dc2205b73@@Base+0x6f0>
   14eea:	mov    r8d,DWORD PTR [rdi]
   14eed:	mov    rbx,QWORD PTR [rsp+0x20]
   14ef2:	mov    rbx,QWORD PTR [rsp+0x18]
   14ef7:	mov    ebp,0x8581d09
   14efc:	jmp    14e10 <decrypt.7607de0dc2205b73@@Base+0x6f0>
   14f01:	mov    rbx,QWORD PTR [rsp+0x10]
   14f06:	mov    rdi,QWORD PTR [rbx+0x8]
   14f0a:	lea    rbp,[rdi+0x8]
   14f0e:	mov    QWORD PTR [rbx+0x8],rbp
   14f12:	mov    ebp,0xe202db58
   14f17:	jmp    14e10 <decrypt.7607de0dc2205b73@@Base+0x6f0>
   14f1c:	lea    rdi,[rip+0xaf7f]        # 1fea2 <dlopen@plt+0x3892>
   14f23:	call   15e70 <decrypt.7607de0dc2205b73@@Base+0x1750>
   14f28:	add    rsp,0xf8
   14f2f:	pop    rbx
   14f30:	pop    r14
   14f32:	pop    r15
   14f34:	pop    rbp
   14f35:	ret
   14f36:	int3
   14f37:	int3
   14f38:	int3
   14f39:	int3
   14f3a:	int3
   14f3b:	int3
   14f3c:	int3
   14f3d:	int3
   14f3e:	int3
   14f3f:	int3
   14f40:	push   rbp
   14f41:	push   r15
   14f43:	push   r14
   14f45:	push   r13
   14f47:	push   r12
   14f49:	push   rbx
   14f4a:	sub    rsp,0x18
   14f4e:	mov    rax,QWORD PTR [rip+0xbcab]        # 20c00 <dlopen@plt+0x45f0>
   14f55:	mov    QWORD PTR [rsp+0x10],rax
   14f5a:	cmp    QWORD PTR [rsp+0x10],0x0
   14f60:	mov    r13d,esi
   14f63:	mov    rbx,rdi
   14f66:	setne  BYTE PTR [rsp+0xb]
   14f6b:	mov    eax,0xa3e60502
   14f70:	lea    r15,[rip+0xacfc]        # 1fc73 <dlopen@plt+0x3663>
   14f77:	lea    r12,[rip+0xaef1]        # 1fe6f <dlopen@plt+0x385f>
   14f7e:	jmp    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   14f80:	mov    rdi,r12
   14f83:	mov    rsi,rbx
   14f86:	mov    edx,r14d
   14f89:	call   15c00 <decrypt.7607de0dc2205b73@@Base+0x14e0>
   14f8e:	mov    eax,0x8520ee18
   14f93:	cs nop WORD PTR [rax+rax*1+0x0]
   14f9d:	nop    DWORD PTR [rax]
   14fa0:	cmp    eax,0x1eac6cac
   14fa5:	jg     14ff0 <decrypt.7607de0dc2205b73@@Base+0x8d0>
   14fa7:	cmp    eax,0xc74830a0
   14fac:	jg     15040 <decrypt.7607de0dc2205b73@@Base+0x920>
   14fb2:	cmp    eax,0xa3e60502
   14fb7:	je     150af <decrypt.7607de0dc2205b73@@Base+0x98f>
   14fbd:	cmp    eax,0xbc350d27
   14fc2:	jne    150f2 <decrypt.7607de0dc2205b73@@Base+0x9d2>
   14fc8:	xor    ecx,ecx
   14fca:	cmp    ebp,0xffffffff
   14fcd:	mov    eax,0x6858aa2e
   14fd2:	mov    edx,0xe4576882
   14fd7:	cmove  eax,edx
   14fda:	sete   cl
   14fdd:	add    ecx,0x1
   14fe0:	mov    DWORD PTR [rsp+0xc],ecx
   14fe4:	mov    r14d,DWORD PTR [rsp+0xc]
   14fe9:	jmp    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   14feb:	nop    DWORD PTR [rax+rax*1+0x0]
   14ff0:	cmp    eax,0x6858aa2d
   14ff5:	jg     15080 <decrypt.7607de0dc2205b73@@Base+0x960>
   14ffb:	cmp    eax,0x1eac6cad
   15000:	je     150c6 <decrypt.7607de0dc2205b73@@Base+0x9a6>
   15006:	cmp    eax,0x3bad7750
   1500b:	jne    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   1500d:	mov    rdi,rbx
   15010:	mov    esi,r13d
   15013:	call   1c530 <creat@plt>
   15018:	mov    ebp,eax
   1501a:	mov    edi,0x5
   1501f:	lea    rsi,[rip+0xaf8a]        # 1ffb0 <dlopen@plt+0x39a0>
   15026:	mov    rdx,r15
   15029:	mov    rcx,r12
   1502c:	xor    eax,eax
   1502e:	call   1c180 <__android_log_print@plt>
   15033:	mov    eax,0xc74830a1
   15038:	jmp    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   1503d:	nop    DWORD PTR [rax]
   15040:	cmp    eax,0xc74830a1
   15045:	je     150d9 <decrypt.7607de0dc2205b73@@Base+0x9b9>
   1504b:	cmp    eax,0xe4576882
   15050:	jne    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   15056:	call   1c350 <__errno@plt>
   1505b:	cmp    DWORD PTR [rax],0x11
   1505e:	mov    eax,0x6858aa2e
   15063:	mov    ecx,0x1eac6cad
   15068:	cmove  eax,ecx
   1506b:	mov    r14d,DWORD PTR [rsp+0xc]
   15070:	jmp    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   15075:	cs nop WORD PTR [rax+rax*1+0x0]
   1507f:	nop
   15080:	cmp    eax,0x6858aa2e
   15085:	je     14f80 <decrypt.7607de0dc2205b73@@Base+0x860>
   1508b:	cmp    eax,0x73dd57d6
   15090:	jne    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   15096:	mov    rax,QWORD PTR [rsp+0x10]
   1509b:	mov    rdi,rbx
   1509e:	mov    esi,r13d
   150a1:	call   rax
   150a3:	mov    ebp,eax
   150a5:	mov    eax,0xc74830a1
   150aa:	jmp    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   150af:	cmp    BYTE PTR [rsp+0xb],0x0
   150b4:	mov    eax,0x3bad7750
   150b9:	mov    ecx,0x73dd57d6
   150be:	cmovne eax,ecx
   150c1:	jmp    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   150c6:	mov    r14d,DWORD PTR [rsp+0xc]
   150cb:	or     r14d,0x20
   150cf:	mov    eax,0x6858aa2e
   150d4:	jmp    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   150d9:	cmp    DWORD PTR [rip+0xbaf4],0x0        # 20bd4 <dlopen@plt+0x45c4>
   150e0:	mov    eax,0xbc350d27
   150e5:	mov    ecx,0x8520ee18
   150ea:	cmove  eax,ecx
   150ed:	jmp    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   150f2:	cmp    eax,0x8520ee18
   150f7:	jne    14fa0 <decrypt.7607de0dc2205b73@@Base+0x880>
   150fd:	mov    eax,ebp
   150ff:	add    rsp,0x18
   15103:	pop    rbx
   15104:	pop    r12
   15106:	pop    r13
   15108:	pop    r14
   1510a:	pop    r15
   1510c:	pop    rbp
   1510d:	ret
   1510e:	int3
   1510f:	int3
   15110:	push   rbp
   15111:	push   r15
   15113:	push   r14
   15115:	push   r13
   15117:	push   r12
   15119:	push   rbx
   1511a:	sub    rsp,0x18
   1511e:	mov    rax,QWORD PTR [rip+0xbae3]        # 20c08 <dlopen@plt+0x45f8>
   15125:	mov    QWORD PTR [rsp+0x10],rax
   1512a:	cmp    QWORD PTR [rsp+0x10],0x0
   15130:	mov    r13d,esi
   15133:	mov    rbx,rdi
   15136:	setne  BYTE PTR [rsp+0xb]
   1513b:	mov    eax,0xab3b6fd3
   15140:	lea    r12,[rip+0xacfa]        # 1fe41 <dlopen@plt+0x3831>
   15147:	mov    r15d,0x85389869
   1514d:	jmp    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   1514f:	call   1c350 <__errno@plt>
   15154:	cmp    DWORD PTR [rax],0x11
   15157:	mov    eax,0x6e756324
   1515c:	mov    ecx,0xaff1aaae
   15161:	cmove  eax,ecx
   15164:	mov    r14d,DWORD PTR [rsp+0xc]
   15169:	nop    DWORD PTR [rax+0x0]
   15170:	cmp    eax,0xea273a1b
   15175:	jg     151c0 <decrypt.7607de0dc2205b73@@Base+0xaa0>
   15177:	cmp    eax,0xab3b6fd2
   1517c:	jg     151f0 <decrypt.7607de0dc2205b73@@Base+0xad0>
   1517e:	cmp    eax,0x8a1b0c52
   15183:	je     1514f <decrypt.7607de0dc2205b73@@Base+0xa2f>
   15185:	cmp    eax,0x923d3024
   1518a:	jne    152aa <decrypt.7607de0dc2205b73@@Base+0xb8a>
   15190:	xor    ecx,ecx
   15192:	cmp    ebp,0xffffffff
   15195:	mov    eax,0x6e756324
   1519a:	mov    edx,0x8a1b0c52
   1519f:	cmove  eax,edx
   151a2:	sete   cl
   151a5:	add    ecx,0x1
   151a8:	mov    DWORD PTR [rsp+0xc],ecx
   151ac:	mov    r14d,DWORD PTR [rsp+0xc]
   151b1:	jmp    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   151b3:	cs nop WORD PTR [rax+rax*1+0x0]
   151bd:	nop    DWORD PTR [rax]
   151c0:	cmp    eax,0x6364980e
   151c5:	jg     15220 <decrypt.7607de0dc2205b73@@Base+0xb00>
   151c7:	cmp    eax,0xea273a1c
   151cc:	je     1524a <decrypt.7607de0dc2205b73@@Base+0xb2a>
   151ce:	cmp    eax,0x4d9bf042
   151d3:	jne    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   151d5:	mov    rax,QWORD PTR [rsp+0x10]
   151da:	mov    rdi,rbx
   151dd:	mov    esi,r13d
   151e0:	call   rax
   151e2:	mov    ebp,eax
   151e4:	mov    eax,0x6364980f
   151e9:	jmp    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   151eb:	nop    DWORD PTR [rax+rax*1+0x0]
   151f0:	cmp    eax,0xab3b6fd3
   151f5:	je     1527e <decrypt.7607de0dc2205b73@@Base+0xb5e>
   151fb:	cmp    eax,0xaff1aaae
   15200:	jne    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   15206:	mov    r14d,DWORD PTR [rsp+0xc]
   1520b:	or     r14d,0x20
   1520f:	mov    eax,0x6e756324
   15214:	jmp    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   15219:	nop    DWORD PTR [rax+0x0]
   15220:	cmp    eax,0x6364980f
   15225:	je     15295 <decrypt.7607de0dc2205b73@@Base+0xb75>
   15227:	cmp    eax,0x6e756324
   1522c:	jne    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   15232:	mov    rdi,r12
   15235:	mov    rsi,rbx
   15238:	mov    edx,r14d
   1523b:	call   15c00 <decrypt.7607de0dc2205b73@@Base+0x14e0>
   15240:	mov    eax,0x85389869
   15245:	jmp    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   1524a:	mov    rdi,rbx
   1524d:	mov    esi,r13d
   15250:	call   1c540 <creat64@plt>
   15255:	mov    ebp,eax
   15257:	mov    edi,0x5
   1525c:	lea    rsi,[rip+0xad4d]        # 1ffb0 <dlopen@plt+0x39a0>
   15263:	lea    rdx,[rip+0xaa09]        # 1fc73 <dlopen@plt+0x3663>
   1526a:	mov    rcx,r12
   1526d:	xor    eax,eax
   1526f:	call   1c180 <__android_log_print@plt>
   15274:	mov    eax,0x6364980f
   15279:	jmp    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   1527e:	cmp    BYTE PTR [rsp+0xb],0x0
   15283:	mov    eax,0xea273a1c
   15288:	mov    ecx,0x4d9bf042
   1528d:	cmovne eax,ecx
   15290:	jmp    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   15295:	cmp    DWORD PTR [rip+0xb938],0x0        # 20bd4 <dlopen@plt+0x45c4>
   1529c:	mov    eax,0x923d3024
   152a1:	cmove  eax,r15d
   152a5:	jmp    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   152aa:	cmp    eax,0x85389869
   152af:	jne    15170 <decrypt.7607de0dc2205b73@@Base+0xa50>
   152b5:	mov    eax,ebp
   152b7:	add    rsp,0x18
   152bb:	pop    rbx
   152bc:	pop    r12
   152be:	pop    r13
   152c0:	pop    r14
   152c2:	pop    r15
   152c4:	pop    rbp
   152c5:	ret
   152c6:	int3
   152c7:	int3
   152c8:	int3
   152c9:	int3
   152ca:	int3
   152cb:	int3
   152cc:	int3
   152cd:	int3
   152ce:	int3
   152cf:	int3
   152d0:	push   rbp
   152d1:	push   r15
   152d3:	push   r14
   152d5:	push   r13
   152d7:	push   r12
   152d9:	push   rbx
   152da:	sub    rsp,0x18
   152de:	mov    rax,QWORD PTR [rip+0xb92b]        # 20c10 <dlopen@plt+0x4600>
   152e5:	mov    QWORD PTR [rsp+0x10],rax
   152ea:	cmp    QWORD PTR [rsp+0x10],0x0
   152f0:	mov    r13d,esi
   152f3:	mov    rbx,rdi
   152f6:	setne  BYTE PTR [rsp+0xb]
   152fb:	mov    eax,0xd0ce2088
   15300:	lea    r14,[rip+0xab08]        # 1fe0f <dlopen@plt+0x37ff>
   15307:	lea    r12,[rip+0xa965]        # 1fc73 <dlopen@plt+0x3663>
   1530e:	jmp    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   15310:	call   1c350 <__errno@plt>
   15315:	cmp    DWORD PTR [rax],0x11
   15318:	mov    eax,0x6affee44
   1531d:	mov    ecx,0xe3a62eb
   15322:	cmove  eax,ecx
   15325:	mov    r15d,DWORD PTR [rsp+0xc]
   1532a:	nop    WORD PTR [rax+rax*1+0x0]
   15330:	cmp    eax,0x5d515f2f
   15335:	jg     15370 <decrypt.7607de0dc2205b73@@Base+0xc50>
   15337:	cmp    eax,0x2d85e908
   1533c:	jg     153a0 <decrypt.7607de0dc2205b73@@Base+0xc80>
   1533e:	cmp    eax,0xd0ce2088
   15343:	je     15426 <decrypt.7607de0dc2205b73@@Base+0xd06>
   15349:	cmp    eax,0xe3a62eb
   1534e:	jne    1546f <decrypt.7607de0dc2205b73@@Base+0xd4f>
   15354:	mov    r15d,DWORD PTR [rsp+0xc]
   15359:	or     r15d,0x20
   1535d:	mov    eax,0x6affee44
   15362:	jmp    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   15364:	cs nop WORD PTR [rax+rax*1+0x0]
   1536e:	xchg   ax,ax
   15370:	cmp    eax,0x73f68782
   15375:	jg     153e0 <decrypt.7607de0dc2205b73@@Base+0xcc0>
   15377:	cmp    eax,0x5d515f30
   1537c:	je     1543d <decrypt.7607de0dc2205b73@@Base+0xd1d>
   15382:	cmp    eax,0x6affee44
   15387:	jne    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   15389:	mov    rdi,r14
   1538c:	mov    rsi,rbx
   1538f:	mov    edx,r15d
   15392:	call   15c00 <decrypt.7607de0dc2205b73@@Base+0x14e0>
   15397:	mov    eax,0xec809031
   1539c:	jmp    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   1539e:	xchg   ax,ax
   153a0:	cmp    eax,0x2d85e909
   153a5:	je     15456 <decrypt.7607de0dc2205b73@@Base+0xd36>
   153ab:	cmp    eax,0x496f4ec3
   153b0:	jne    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   153b6:	xor    ecx,ecx
   153b8:	cmp    ebp,0xffffffff
   153bb:	mov    eax,0x6affee44
   153c0:	mov    edx,0x73f68783
   153c5:	cmove  eax,edx
   153c8:	sete   cl
   153cb:	add    ecx,0x1
   153ce:	mov    DWORD PTR [rsp+0xc],ecx
   153d2:	mov    r15d,DWORD PTR [rsp+0xc]
   153d7:	jmp    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   153dc:	nop    DWORD PTR [rax+0x0]
   153e0:	cmp    eax,0x73f68783
   153e5:	je     15310 <decrypt.7607de0dc2205b73@@Base+0xbf0>
   153eb:	cmp    eax,0x7ef964c3
   153f0:	jne    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   153f6:	mov    rdi,rbx
   153f9:	mov    esi,r13d
   153fc:	call   1c500 <mkdir@plt>
   15401:	mov    ebp,eax
   15403:	mov    edi,0x5
   15408:	lea    rsi,[rip+0xaba1]        # 1ffb0 <dlopen@plt+0x39a0>
   1540f:	mov    rdx,r12
   15412:	mov    rcx,r14
   15415:	xor    eax,eax
   15417:	call   1c180 <__android_log_print@plt>
   1541c:	mov    eax,0x5d515f30
   15421:	jmp    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   15426:	cmp    BYTE PTR [rsp+0xb],0x0
   1542b:	mov    eax,0x7ef964c3
   15430:	mov    ecx,0x2d85e909
   15435:	cmovne eax,ecx
   15438:	jmp    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   1543d:	cmp    DWORD PTR [rip+0xb790],0x0        # 20bd4 <dlopen@plt+0x45c4>
   15444:	mov    eax,0x496f4ec3
   15449:	mov    ecx,0xec809031
   1544e:	cmove  eax,ecx
   15451:	jmp    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   15456:	mov    rax,QWORD PTR [rsp+0x10]
   1545b:	mov    rdi,rbx
   1545e:	mov    esi,r13d
   15461:	call   rax
   15463:	mov    ebp,eax
   15465:	mov    eax,0x5d515f30
   1546a:	jmp    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   1546f:	cmp    eax,0xec809031
   15474:	jne    15330 <decrypt.7607de0dc2205b73@@Base+0xc10>
   1547a:	mov    eax,ebp
   1547c:	add    rsp,0x18
   15480:	pop    rbx
   15481:	pop    r12
   15483:	pop    r13
   15485:	pop    r14
   15487:	pop    r15
   15489:	pop    rbp
   1548a:	ret
   1548b:	int3
   1548c:	int3
   1548d:	int3
   1548e:	int3
   1548f:	int3
   15490:	push   rbp
   15491:	push   r15
   15493:	push   r14
   15495:	push   r13
   15497:	push   r12
   15499:	push   rbx
   1549a:	sub    rsp,0x18
   1549e:	mov    rax,QWORD PTR [rip+0xb773]        # 20c18 <dlopen@plt+0x4608>
   154a5:	mov    QWORD PTR [rsp+0x10],rax
   154aa:	cmp    QWORD PTR [rsp+0x10],0x0
   154b0:	mov    r14d,edx
   154b3:	mov    rbx,rsi
   154b6:	mov    ebp,edi
   154b8:	setne  BYTE PTR [rsp+0xb]
   154bd:	mov    eax,0xfb23e0f9
   154c2:	lea    r13,[rip+0xa918]        # 1fde1 <dlopen@plt+0x37d1>
   154c9:	jmp    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   154cb:	mov    rdi,r13
   154ce:	mov    rsi,rbx
   154d1:	mov    edx,r12d
   154d4:	call   15c00 <decrypt.7607de0dc2205b73@@Base+0x14e0>
   154d9:	mov    eax,0xee70c0e4
   154de:	xchg   ax,ax
   154e0:	cmp    eax,0xc815105
   154e5:	jg     15520 <decrypt.7607de0dc2205b73@@Base+0xe00>
   154e7:	cmp    eax,0xee70c0e3
   154ec:	jle    15550 <decrypt.7607de0dc2205b73@@Base+0xe30>
   154ee:	cmp    eax,0xf28073d0
   154f3:	je     155c5 <decrypt.7607de0dc2205b73@@Base+0xea5>
   154f9:	cmp    eax,0xfb23e0f9
   154fe:	jne    15627 <decrypt.7607de0dc2205b73@@Base+0xf07>
   15504:	cmp    BYTE PTR [rsp+0xb],0x0
   15509:	mov    eax,0xe1ea42dd
   1550e:	mov    ecx,0xf28073d0
   15513:	cmovne eax,ecx
   15516:	jmp    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   15518:	nop    DWORD PTR [rax+rax*1+0x0]
   15520:	cmp    eax,0x3eefdd62
   15525:	jg     155a0 <decrypt.7607de0dc2205b73@@Base+0xe80>
   15527:	cmp    eax,0xc815106
   1552c:	je     154cb <decrypt.7607de0dc2205b73@@Base+0xdab>
   1552e:	cmp    eax,0x3a79bce1
   15533:	jne    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   15535:	cmp    DWORD PTR [rip+0xb698],0x0        # 20bd4 <dlopen@plt+0x45c4>
   1553c:	mov    eax,0x3eefdd63
   15541:	mov    ecx,0xee70c0e4
   15546:	cmove  eax,ecx
   15549:	jmp    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   1554b:	nop    DWORD PTR [rax+rax*1+0x0]
   15550:	cmp    eax,0xa5c853ac
   15555:	je     155e1 <decrypt.7607de0dc2205b73@@Base+0xec1>
   1555b:	cmp    eax,0xe1ea42dd
   15560:	jne    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   15566:	mov    edi,ebp
   15568:	mov    rsi,rbx
   1556b:	mov    edx,r14d
   1556e:	call   1c550 <mkdirat@plt>
   15573:	mov    r15d,eax
   15576:	mov    edi,0x5
   1557b:	lea    rsi,[rip+0xaa2e]        # 1ffb0 <dlopen@plt+0x39a0>
   15582:	lea    rdx,[rip+0xa6ea]        # 1fc73 <dlopen@plt+0x3663>
   15589:	mov    rcx,r13
   1558c:	xor    eax,eax
   1558e:	call   1c180 <__android_log_print@plt>
   15593:	mov    eax,0x3a79bce1
   15598:	jmp    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   1559d:	nop    DWORD PTR [rax]
   155a0:	cmp    eax,0x3eefdd63
   155a5:	je     15600 <decrypt.7607de0dc2205b73@@Base+0xee0>
   155a7:	cmp    eax,0x7bbfeb05
   155ac:	jne    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   155b2:	mov    r12d,DWORD PTR [rsp+0xc]
   155b7:	or     r12d,0x20
   155bb:	mov    eax,0xc815106
   155c0:	jmp    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   155c5:	mov    rax,QWORD PTR [rsp+0x10]
   155ca:	mov    edi,ebp
   155cc:	mov    rsi,rbx
   155cf:	mov    edx,r14d
   155d2:	call   rax
   155d4:	mov    r15d,eax
   155d7:	mov    eax,0x3a79bce1
   155dc:	jmp    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   155e1:	call   1c350 <__errno@plt>
   155e6:	cmp    DWORD PTR [rax],0x11
   155e9:	mov    eax,0xc815106
   155ee:	mov    ecx,0x7bbfeb05
   155f3:	cmove  eax,ecx
   155f6:	mov    r12d,DWORD PTR [rsp+0xc]
   155fb:	jmp    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   15600:	xor    ecx,ecx
   15602:	cmp    r15d,0xffffffff
   15606:	mov    eax,0xc815106
   1560b:	mov    edx,0xa5c853ac
   15610:	cmove  eax,edx
   15613:	sete   cl
   15616:	add    ecx,0x1
   15619:	mov    DWORD PTR [rsp+0xc],ecx
   1561d:	mov    r12d,DWORD PTR [rsp+0xc]
   15622:	jmp    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   15627:	cmp    eax,0xee70c0e4
   1562c:	jne    154e0 <decrypt.7607de0dc2205b73@@Base+0xdc0>
   15632:	mov    eax,r15d
   15635:	add    rsp,0x18
   15639:	pop    rbx
   1563a:	pop    r12
   1563c:	pop    r13
   1563e:	pop    r14
   15640:	pop    r15
   15642:	pop    rbp
   15643:	ret
   15644:	int3
   15645:	int3
   15646:	int3
   15647:	int3
   15648:	int3
   15649:	int3
   1564a:	int3
   1564b:	int3
   1564c:	int3
   1564d:	int3
   1564e:	int3
   1564f:	int3
   15650:	push   rbp
   15651:	push   r15
   15653:	push   r14
   15655:	push   r13
   15657:	push   r12
   15659:	push   rbx
   1565a:	sub    rsp,0x18
   1565e:	mov    rbx,rsi
   15661:	mov    r14,rdi
   15664:	mov    rax,QWORD PTR [rip+0xb5b5]        # 20c20 <dlopen@plt+0x4610>
   1566b:	mov    QWORD PTR [rsp+0x10],rax
   15670:	cmp    QWORD PTR [rsp+0x10],0x0
   15676:	setne  BYTE PTR [rsp+0x7]
   1567b:	mov    eax,0xe04cf9e5
   15680:	lea    r13,[rip+0xa729]        # 1fdb0 <dlopen@plt+0x37a0>
   15687:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   15689:	cmp    DWORD PTR [rip+0xb544],0x0        # 20bd4 <dlopen@plt+0x45c4>
   15690:	mov    eax,0xcd733ca7
   15695:	mov    ecx,0x70e81b44
   1569a:	cmove  eax,ecx
   1569d:	nop    DWORD PTR [rax]
   156a0:	cmp    eax,0xfd4f4c1d
   156a5:	jg     15700 <decrypt.7607de0dc2205b73@@Base+0xfe0>
   156a7:	cmp    eax,0xcd733ca6
   156ac:	jle    15750 <decrypt.7607de0dc2205b73@@Base+0x1030>
   156b2:	cmp    eax,0xe04cf9e4
   156b7:	jle    157de <decrypt.7607de0dc2205b73@@Base+0x10be>
   156bd:	cmp    eax,0xe04cf9e5
   156c2:	je     15809 <decrypt.7607de0dc2205b73@@Base+0x10e9>
   156c8:	cmp    eax,0xf5e058b7
   156cd:	jne    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   156cf:	mov    rdi,r14
   156d2:	mov    rsi,rbx
   156d5:	call   1c560 <rename@plt>
   156da:	mov    ebp,eax
   156dc:	mov    edi,0x5
   156e1:	lea    rsi,[rip+0xa8c8]        # 1ffb0 <dlopen@plt+0x39a0>
   156e8:	lea    rdx,[rip+0xa584]        # 1fc73 <dlopen@plt+0x3663>
   156ef:	mov    rcx,r13
   156f2:	xor    eax,eax
   156f4:	call   1c180 <__android_log_print@plt>
   156f9:	mov    eax,0x94aeff94
   156fe:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   15700:	cmp    eax,0x6758e15d
   15705:	jg     157b0 <decrypt.7607de0dc2205b73@@Base+0x1090>
   1570b:	cmp    eax,0xfd4f4c1e
   15710:	je     15820 <decrypt.7607de0dc2205b73@@Base+0x1100>
   15716:	cmp    eax,0x13bb8da
   1571b:	je     15689 <decrypt.7607de0dc2205b73@@Base+0xf69>
   15721:	cmp    eax,0x149e8892
   15726:	jne    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   1572c:	mov    rax,QWORD PTR [rsp+0x10]
   15731:	mov    rdi,r14
   15734:	mov    rsi,rbx
   15737:	call   rax
   15739:	mov    ebp,eax
   1573b:	mov    eax,0x94aeff94
   15740:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   15745:	cs nop WORD PTR [rax+rax*1+0x0]
   1574f:	nop
   15750:	cmp    eax,0x828285c0
   15755:	je     15844 <decrypt.7607de0dc2205b73@@Base+0x1124>
   1575b:	cmp    eax,0x94aeff94
   15760:	je     15867 <decrypt.7607de0dc2205b73@@Base+0x1147>
   15766:	cmp    eax,0xc1e31637
   1576b:	jne    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   15771:	mov    esi,0x13
   15776:	lea    r12,[rip+0xa4e3]        # 1fc60 <dlopen@plt+0x3650>
   1577d:	mov    rdi,r12
   15780:	call   1c570 <__strlen_chk@plt>
   15785:	mov    rdi,r12
   15788:	mov    rsi,rbx
   1578b:	mov    rdx,rax
   1578e:	call   1c580 <strncmp@plt>
   15793:	test   eax,eax
   15795:	mov    eax,0x13bb8da
   1579a:	mov    ecx,0x828285c0
   1579f:	cmove  eax,ecx
   157a2:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   157a7:	nop    WORD PTR [rax+rax*1+0x0]
   157b0:	cmp    eax,0x6758e15e
   157b5:	je     1588b <decrypt.7607de0dc2205b73@@Base+0x116b>
   157bb:	cmp    eax,0x6b509b46
   157c0:	je     158a0 <decrypt.7607de0dc2205b73@@Base+0x1180>
   157c6:	cmp    eax,0x70e81b44
   157cb:	jne    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   157d1:	mov    eax,0xd57741ad
   157d6:	mov    r15d,ebp
   157d9:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   157de:	cmp    eax,0xcd733ca7
   157e3:	jne    158e0 <decrypt.7607de0dc2205b73@@Base+0x11c0>
   157e9:	xor    edx,edx
   157eb:	cmp    ebp,0xffffffff
   157ee:	sete   dl
   157f1:	add    edx,0x1
   157f4:	mov    rdi,r13
   157f7:	mov    rsi,rbx
   157fa:	call   15c00 <decrypt.7607de0dc2205b73@@Base+0x14e0>
   157ff:	mov    eax,0x70e81b44
   15804:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   15809:	cmp    BYTE PTR [rsp+0x7],0x0
   1580e:	mov    eax,0xf5e058b7
   15813:	mov    ecx,0x149e8892
   15818:	cmovne eax,ecx
   1581b:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   15820:	call   1c350 <__errno@plt>
   15825:	mov    QWORD PTR [rsp+0x8],rax
   1582a:	mov    rax,QWORD PTR [rsp+0x8]
   1582f:	cmp    DWORD PTR [rax],0x12
   15832:	mov    eax,0x13bb8da
   15837:	mov    ecx,0xc1e31637
   1583c:	cmove  eax,ecx
   1583f:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   15844:	xor    edi,edi
   15846:	mov    rsi,r14
   15849:	xor    edx,edx
   1584b:	mov    rcx,rbx
   1584e:	call   fda0 <decrypt.9964d1f98681760d@@Base+0x30>
   15853:	test   eax,eax
   15855:	mov    eax,0x6758e15e
   1585a:	mov    ecx,0x6b509b46
   1585f:	cmove  eax,ecx
   15862:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   15867:	cmp    DWORD PTR [rip+0xb36a],0x0        # 20bd8 <dlopen@plt+0x45c8>
   1586e:	mov    eax,0x13bb8da
   15873:	mov    ecx,0xfd4f4c1e
   15878:	cmovne eax,ecx
   1587b:	cmp    ebp,0xffffffff
   1587e:	mov    ecx,0x13bb8da
   15883:	cmovne eax,ecx
   15886:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   1588b:	mov    rax,QWORD PTR [rsp+0x8]
   15890:	mov    DWORD PTR [rax],0x12
   15896:	mov    eax,0x13bb8da
   1589b:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   158a0:	mov    rdi,r14
   158a3:	call   1c480 <unlink@plt>
   158a8:	xor    r15d,r15d
   158ab:	mov    edi,0x4
   158b0:	lea    rsi,[rip+0xa6f9]        # 1ffb0 <dlopen@plt+0x39a0>
   158b7:	lea    rdx,[rip+0xa382]        # 1fc40 <dlopen@plt+0x3630>
   158be:	mov    rcx,r14
   158c1:	mov    r8,rbx
   158c4:	xor    eax,eax
   158c6:	call   1c180 <__android_log_print@plt>
   158cb:	mov    rax,QWORD PTR [rsp+0x8]
   158d0:	mov    DWORD PTR [rax],0x0
   158d6:	mov    eax,0xd57741ad
   158db:	jmp    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   158e0:	cmp    eax,0xd57741ad
   158e5:	jne    156a0 <decrypt.7607de0dc2205b73@@Base+0xf80>
   158eb:	mov    eax,r15d
   158ee:	add    rsp,0x18
   158f2:	pop    rbx
   158f3:	pop    r12
   158f5:	pop    r13
   158f7:	pop    r14
   158f9:	pop    r15
   158fb:	pop    rbp
   158fc:	ret
   158fd:	int3
   158fe:	int3
   158ff:	int3
   15900:	push   rbp
   15901:	push   r15
   15903:	push   r14
   15905:	push   r13
   15907:	push   r12
   15909:	push   rbx
   1590a:	sub    rsp,0x28
   1590e:	mov    r15,rcx
   15911:	mov    ebp,edx
   15913:	mov    rbx,rsi
   15916:	mov    r14d,edi
   15919:	mov    rax,QWORD PTR [rip+0xb308]        # 20c28 <dlopen@plt+0x4618>
   15920:	mov    QWORD PTR [rsp+0x18],rax
   15925:	cmp    QWORD PTR [rsp+0x18],0x0
   1592b:	setne  BYTE PTR [rsp+0xf]
   15930:	mov    eax,0xd9ccc303
   15935:	mov    QWORD PTR [rsp+0x20],rcx
   1593a:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   1593c:	mov    eax,0x107f50ee
   15941:	mov    r12d,r13d
   15944:	cs nop WORD PTR [rax+rax*1+0x0]
   1594e:	xchg   ax,ax
   15950:	cmp    eax,0xc2957561
   15955:	jle    159b0 <decrypt.7607de0dc2205b73@@Base+0x1290>
   15957:	cmp    eax,0xf85ab394
   1595c:	jle    15a10 <decrypt.7607de0dc2205b73@@Base+0x12f0>
   15962:	cmp    eax,0x21e6f87a
   15967:	jle    15ab6 <decrypt.7607de0dc2205b73@@Base+0x1396>
   1596d:	cmp    eax,0x21e6f87b
   15972:	je     15ae5 <decrypt.7607de0dc2205b73@@Base+0x13c5>
   15978:	cmp    eax,0x27521640
   1597d:	jne    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   1597f:	xor    edx,edx
   15981:	cmp    r13d,0xffffffff
   15985:	sete   dl
   15988:	add    edx,0x1
   1598b:	lea    rdi,[rip+0xa3f0]        # 1fd82 <dlopen@plt+0x3772>
   15992:	mov    rsi,r15
   15995:	call   15c00 <decrypt.7607de0dc2205b73@@Base+0x14e0>
   1599a:	mov    eax,0xa2959ee9
   1599f:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   159a1:	cs nop WORD PTR [rax+rax*1+0x0]
   159ab:	nop    DWORD PTR [rax+rax*1+0x0]
   159b0:	cmp    eax,0xa2959ee8
   159b5:	jg     15a80 <decrypt.7607de0dc2205b73@@Base+0x1360>
   159bb:	cmp    eax,0x80de61b1
   159c0:	je     15b09 <decrypt.7607de0dc2205b73@@Base+0x13e9>
   159c6:	cmp    eax,0x84b6691c
   159cb:	je     15b28 <decrypt.7607de0dc2205b73@@Base+0x1408>
   159d1:	cmp    eax,0x8509b345
   159d6:	jne    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   159dc:	cmp    DWORD PTR [rip+0xb1f5],0x0        # 20bd8 <dlopen@plt+0x45c8>
   159e3:	mov    eax,0xb01f351a
   159e8:	mov    ecx,0xf85ab395
   159ed:	cmovne eax,ecx
   159f0:	cmp    r13d,0xffffffff
   159f4:	mov    ecx,0xb01f351a
   159f9:	cmovne eax,ecx
   159fc:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15a01:	cs nop WORD PTR [rax+rax*1+0x0]
   15a0b:	nop    DWORD PTR [rax+rax*1+0x0]
   15a10:	cmp    eax,0xc2957562
   15a15:	je     15b74 <decrypt.7607de0dc2205b73@@Base+0x1454>
   15a1b:	cmp    eax,0xd9ccc303
   15a20:	je     15bb2 <decrypt.7607de0dc2205b73@@Base+0x1492>
   15a26:	cmp    eax,0xf487ba5b
   15a2b:	jne    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15a31:	mov    esi,0x13
   15a36:	mov    r15d,r13d
   15a39:	mov    r13d,r14d
   15a3c:	mov    r14d,r12d
   15a3f:	lea    r12,[rip+0xa21a]        # 1fc60 <dlopen@plt+0x3650>
   15a46:	mov    rdi,r12
   15a49:	call   1c570 <__strlen_chk@plt>
   15a4e:	mov    rdi,r12
   15a51:	mov    r12d,r14d
   15a54:	mov    r14d,r13d
   15a57:	mov    r13d,r15d
   15a5a:	mov    r15,QWORD PTR [rsp+0x20]
   15a5f:	mov    rsi,r15
   15a62:	mov    rdx,rax
   15a65:	call   1c580 <strncmp@plt>
   15a6a:	test   eax,eax
   15a6c:	mov    eax,0xb01f351a
   15a71:	mov    ecx,0x21e6f87b
   15a76:	cmove  eax,ecx
   15a79:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15a7e:	xchg   ax,ax
   15a80:	cmp    eax,0xa2959ee9
   15a85:	je     1593c <decrypt.7607de0dc2205b73@@Base+0x121c>
   15a8b:	cmp    eax,0xb01f351a
   15a90:	je     15bc9 <decrypt.7607de0dc2205b73@@Base+0x14a9>
   15a96:	cmp    eax,0xb1d27ae7
   15a9b:	jne    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15aa1:	mov    rax,QWORD PTR [rsp+0x10]
   15aa6:	mov    DWORD PTR [rax],0x12
   15aac:	mov    eax,0xb01f351a
   15ab1:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15ab6:	cmp    eax,0xf85ab395
   15abb:	jne    15be2 <decrypt.7607de0dc2205b73@@Base+0x14c2>
   15ac1:	call   1c350 <__errno@plt>
   15ac6:	mov    QWORD PTR [rsp+0x10],rax
   15acb:	mov    rax,QWORD PTR [rsp+0x10]
   15ad0:	cmp    DWORD PTR [rax],0x12
   15ad3:	mov    eax,0xb01f351a
   15ad8:	mov    ecx,0xf487ba5b
   15add:	cmove  eax,ecx
   15ae0:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15ae5:	mov    edi,r14d
   15ae8:	mov    rsi,rbx
   15aeb:	mov    edx,ebp
   15aed:	mov    rcx,r15
   15af0:	call   fda0 <decrypt.9964d1f98681760d@@Base+0x30>
   15af5:	test   eax,eax
   15af7:	mov    eax,0xb1d27ae7
   15afc:	mov    ecx,0x84b6691c
   15b01:	cmove  eax,ecx
   15b04:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15b09:	mov    rax,QWORD PTR [rsp+0x18]
   15b0e:	mov    edi,r14d
   15b11:	mov    rsi,rbx
   15b14:	mov    edx,ebp
   15b16:	mov    rcx,r15
   15b19:	call   rax
   15b1b:	mov    r13d,eax
   15b1e:	mov    eax,0x8509b345
   15b23:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15b28:	xor    r12d,r12d
   15b2b:	mov    edi,r14d
   15b2e:	mov    rsi,rbx
   15b31:	xor    edx,edx
   15b33:	call   1c590 <unlinkat@plt>
   15b38:	mov    QWORD PTR [rsp],r15
   15b3c:	mov    edi,0x4
   15b41:	lea    rsi,[rip+0xa468]        # 1ffb0 <dlopen@plt+0x39a0>
   15b48:	lea    rdx,[rip+0xa0d1]        # 1fc20 <dlopen@plt+0x3610>
   15b4f:	mov    ecx,r14d
   15b52:	mov    r8,rbx
   15b55:	mov    r9d,ebp
   15b58:	xor    eax,eax
   15b5a:	call   1c180 <__android_log_print@plt>
   15b5f:	mov    rax,QWORD PTR [rsp+0x10]
   15b64:	mov    DWORD PTR [rax],0x0
   15b6a:	mov    eax,0x107f50ee
   15b6f:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15b74:	mov    edi,r14d
   15b77:	mov    rsi,rbx
   15b7a:	mov    edx,ebp
   15b7c:	mov    rcx,r15
   15b7f:	call   1c5a0 <renameat@plt>
   15b84:	mov    r13d,eax
   15b87:	mov    edi,0x5
   15b8c:	lea    rsi,[rip+0xa41d]        # 1ffb0 <dlopen@plt+0x39a0>
   15b93:	lea    rdx,[rip+0xa0d9]        # 1fc73 <dlopen@plt+0x3663>
   15b9a:	lea    rcx,[rip+0xa1e1]        # 1fd82 <dlopen@plt+0x3772>
   15ba1:	xor    eax,eax
   15ba3:	call   1c180 <__android_log_print@plt>
   15ba8:	mov    eax,0x8509b345
   15bad:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15bb2:	cmp    BYTE PTR [rsp+0xf],0x0
   15bb7:	mov    eax,0xc2957562
   15bbc:	mov    ecx,0x80de61b1
   15bc1:	cmovne eax,ecx
   15bc4:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15bc9:	cmp    DWORD PTR [rip+0xb004],0x0        # 20bd4 <dlopen@plt+0x45c4>
   15bd0:	mov    eax,0x27521640
   15bd5:	mov    ecx,0xa2959ee9
   15bda:	cmove  eax,ecx
   15bdd:	jmp    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15be2:	cmp    eax,0x107f50ee
   15be7:	jne    15950 <decrypt.7607de0dc2205b73@@Base+0x1230>
   15bed:	mov    eax,r12d
   15bf0:	add    rsp,0x28
   15bf4:	pop    rbx
   15bf5:	pop    r12
   15bf7:	pop    r13
   15bf9:	pop    r14
   15bfb:	pop    r15
   15bfd:	pop    rbp
   15bfe:	ret
   15bff:	int3
   15c00:	push   rbp
   15c01:	push   r15
   15c03:	push   r14
   15c05:	push   r13
   15c07:	push   r12
   15c09:	push   rbx
   15c0a:	sub    rsp,0x18
   15c0e:	mov    r15d,edx
   15c11:	mov    r12,rsi
   15c14:	mov    r14,rdi
   15c17:	lea    rbx,[rip+0xa060]        # 1fc7e <dlopen@plt+0x366e>
   15c1e:	mov    esi,0x9
   15c23:	mov    rdi,rbx
   15c26:	call   1c570 <__strlen_chk@plt>
   15c2b:	mov    rdi,rbx
   15c2e:	mov    rsi,r12
   15c31:	mov    rdx,rax
   15c34:	call   1c580 <strncmp@plt>
   15c39:	test   eax,eax
   15c3b:	setne  BYTE PTR [rsp+0x3]
   15c40:	mov    r13d,r15d
   15c43:	or     r13d,0x10
   15c47:	mov    ecx,0xb3af91af
   15c4c:	lea    rbp,[rsp+0x8]
   15c51:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15c53:	mov    ecx,0xb9fa048e
   15c58:	mov    ebx,r13d
   15c5b:	nop    DWORD PTR [rax+rax*1+0x0]
   15c60:	cmp    ecx,0xdfe5f31f
   15c66:	jle    15ca0 <decrypt.7607de0dc2205b73@@Base+0x1580>
   15c68:	cmp    ecx,0x1fd29372
   15c6e:	jg     15ce0 <decrypt.7607de0dc2205b73@@Base+0x15c0>
   15c70:	cmp    ecx,0x1049e7a3
   15c76:	jle    15d6c <decrypt.7607de0dc2205b73@@Base+0x164c>
   15c7c:	cmp    ecx,0x1049e7a4
   15c82:	je     15d87 <decrypt.7607de0dc2205b73@@Base+0x1667>
   15c88:	cmp    ecx,0x16229624
   15c8e:	jne    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15c90:	mov    ecx,0xdfe5f320
   15c95:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15c97:	nop    WORD PTR [rax+rax*1+0x0]
   15ca0:	cmp    ecx,0xb5560e79
   15ca6:	jg     15d30 <decrypt.7607de0dc2205b73@@Base+0x1610>
   15cac:	cmp    ecx,0x8211314b
   15cb2:	je     15c53 <decrypt.7607de0dc2205b73@@Base+0x1533>
   15cb4:	cmp    ecx,0x9333b51f
   15cba:	je     15da2 <decrypt.7607de0dc2205b73@@Base+0x1682>
   15cc0:	cmp    ecx,0xb3af91af
   15cc6:	jne    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15cc8:	cmp    BYTE PTR [rsp+0x3],0x0
   15ccd:	mov    ecx,0xeb386d7
   15cd2:	jne    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15cd4:	mov    ecx,0xb5560e7a
   15cd9:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15cdb:	nop    DWORD PTR [rax+rax*1+0x0]
   15ce0:	cmp    ecx,0x1fd29373
   15ce6:	je     15dc2 <decrypt.7607de0dc2205b73@@Base+0x16a2>
   15cec:	cmp    ecx,0x22ab2868
   15cf2:	je     15dcc <decrypt.7607de0dc2205b73@@Base+0x16ac>
   15cf8:	cmp    ecx,0x6f797e0f
   15cfe:	jne    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15d04:	mov    rdi,QWORD PTR [rip+0xaeb5]        # 20bc0 <dlopen@plt+0x45b0>
   15d0b:	mov    rax,QWORD PTR [rdi]
   15d0e:	mov    rsi,rbp
   15d11:	xor    edx,edx
   15d13:	call   QWORD PTR [rax+0x20]
   15d16:	mov    ecx,0x1049e7a4
   15d1b:	test   eax,eax
   15d1d:	je     15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15d23:	mov    ecx,0x1fd29373
   15d28:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15d2d:	nop    DWORD PTR [rax]
   15d30:	cmp    ecx,0xb5560e7a
   15d36:	je     15dd6 <decrypt.7607de0dc2205b73@@Base+0x16b6>
   15d3c:	cmp    ecx,0xb9fa048e
   15d42:	je     15e15 <decrypt.7607de0dc2205b73@@Base+0x16f5>
   15d48:	cmp    ecx,0xc0b229fc
   15d4e:	jne    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15d54:	mov    rdi,QWORD PTR [rsp+0x8]
   15d59:	mov    rax,QWORD PTR [rdi]
   15d5c:	call   QWORD PTR [rax+0x80]
   15d62:	mov    ecx,0x16229624
   15d67:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15d6c:	cmp    ecx,0xdfe5f320
   15d72:	jne    15e54 <decrypt.7607de0dc2205b73@@Base+0x1734>
   15d78:	mov    rax,QWORD PTR [rsp+0x10]
   15d7d:	mov    ecx,0xeb386d7
   15d82:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15d87:	cmp    DWORD PTR [rip+0xae42],0x0        # 20bd0 <dlopen@plt+0x45c0>
   15d8e:	mov    ecx,0xb9fa048e
   15d93:	je     15d9a <decrypt.7607de0dc2205b73@@Base+0x167a>
   15d95:	mov    ecx,0x8211314b
   15d9a:	mov    ebx,r15d
   15d9d:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15da2:	mov    eax,DWORD PTR [rsp+0x4]
   15da6:	mov    eax,DWORD PTR [rsp+0x4]
   15daa:	mov    ecx,0x22ab2868
   15daf:	cmp    eax,0xfffffffd
   15db2:	je     15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15db8:	mov    ecx,0x1049e7a4
   15dbd:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15dc2:	mov    ecx,0xdfe5f320
   15dc7:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15dcc:	mov    ecx,0xdfe5f320
   15dd1:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15dd6:	mov    QWORD PTR [rsp+0x10],rbp
   15ddb:	mov    rax,QWORD PTR [rsp+0x10]
   15de0:	mov    rdi,QWORD PTR [rip+0xadd9]        # 20bc0 <dlopen@plt+0x45b0>
   15de7:	mov    rax,QWORD PTR [rdi]
   15dea:	mov    rsi,rbp
   15ded:	mov    edx,0x10006
   15df2:	call   QWORD PTR [rax+0x30]
   15df5:	mov    DWORD PTR [rsp+0x4],eax
   15df9:	mov    eax,DWORD PTR [rsp+0x4]
   15dfd:	mov    ecx,0x6f797e0f
   15e02:	cmp    eax,0xfffffffe
   15e05:	je     15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15e0b:	mov    ecx,0x9333b51f
   15e10:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15e15:	mov    rdi,QWORD PTR [rsp+0x8]
   15e1a:	mov    rsi,QWORD PTR [rip+0xada7]        # 20bc8 <dlopen@plt+0x45b8>
   15e21:	mov    rdx,r14
   15e24:	mov    rcx,r12
   15e27:	mov    r8d,ebx
   15e2a:	call   128a0 <decrypt.b4aadfab661ad7df@@Base+0x430>
   15e2f:	mov    rdi,QWORD PTR [rsp+0x8]
   15e34:	mov    rax,QWORD PTR [rdi]
   15e37:	call   QWORD PTR [rax+0x720]
   15e3d:	mov    ecx,0x16229624
   15e42:	test   al,al
   15e44:	je     15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15e4a:	mov    ecx,0xc0b229fc
   15e4f:	jmp    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15e54:	cmp    ecx,0xeb386d7
   15e5a:	jne    15c60 <decrypt.7607de0dc2205b73@@Base+0x1540>
   15e60:	add    rsp,0x18
   15e64:	pop    rbx
   15e65:	pop    r12
   15e67:	pop    r13
   15e69:	pop    r14
   15e6b:	pop    r15
   15e6d:	pop    rbp
   15e6e:	ret
   15e6f:	int3
   15e70:	push   rbp
   15e71:	push   r15
   15e73:	push   r14
   15e75:	push   r13
   15e77:	push   r12
   15e79:	push   rbx
   15e7a:	sub    rsp,0x48
   15e7e:	mov    ebx,ecx
   15e80:	mov    rbp,rdx
   15e83:	mov    QWORD PTR [rsp+0x40],rdi
   15e88:	mov    edi,esi
   15e8a:	mov    rsi,rdx
   15e8d:	mov    edx,ecx
   15e8f:	mov    DWORD PTR [rsp+0x2c],r8d
   15e94:	mov    ecx,r8d
   15e97:	call   13cf0 <decrypt.b4aadfab661ad7df@@Base+0x1880>
   15e9c:	mov    DWORD PTR [rsp+0x10],eax
   15ea0:	mov    eax,DWORD PTR [rsp+0x10]
   15ea4:	cmp    eax,0xffffffff
   15ea7:	sete   BYTE PTR [rsp+0xf]
   15eac:	mov    eax,ebx
   15eae:	and    eax,0xffffff7f
   15eb3:	mov    DWORD PTR [rsp+0x28],eax
   15eb7:	test   bl,bl
   15eb9:	mov    ecx,0x7317a259
   15ebe:	mov    eax,0x75805a74
   15ec3:	cmovns ecx,eax
   15ec6:	mov    QWORD PTR [rsp+0x18],rbp
   15ecb:	test   rbp,rbp
   15ece:	cmove  ecx,eax
   15ed1:	mov    DWORD PTR [rsp+0x24],ecx
   15ed5:	mov    ecx,0x9b78dacd
   15eda:	jmp    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   15edc:	mov    r15d,DWORD PTR [rsp+0x14]
   15ee1:	or     r15d,0x4
   15ee5:	mov    ecx,0x3da2db34
   15eea:	nop    WORD PTR [rax+rax*1+0x0]
   15ef0:	cmp    ecx,0x408f38ef
   15ef6:	jle    15f50 <decrypt.7607de0dc2205b73@@Base+0x1830>
   15ef8:	cmp    ecx,0x498d3dd5
   15efe:	jle    15f90 <decrypt.7607de0dc2205b73@@Base+0x1870>
   15f04:	cmp    ecx,0x498d3dd6
   15f0a:	je     15edc <decrypt.7607de0dc2205b73@@Base+0x17bc>
   15f0c:	cmp    ecx,0x7317a259
   15f12:	je     1602e <decrypt.7607de0dc2205b73@@Base+0x190e>
   15f18:	cmp    ecx,0x75805a74
   15f1e:	jne    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   15f20:	xor    eax,eax
   15f22:	cmp    r14d,0xffffffff
   15f26:	sete   al
   15f29:	add    eax,0x1
   15f2c:	mov    DWORD PTR [rsp+0x14],eax
   15f30:	test   bpl,0x40
   15f34:	mov    ecx,0x498d3dd6
   15f39:	mov    eax,0x3da2db34
   15f3e:	cmove  ecx,eax
   15f41:	mov    r15d,DWORD PTR [rsp+0x14]
   15f46:	jmp    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   15f48:	nop    DWORD PTR [rax+rax*1+0x0]
   15f50:	cmp    ecx,0xa99e8a9
   15f56:	jle    15ff0 <decrypt.7607de0dc2205b73@@Base+0x18d0>
   15f5c:	cmp    ecx,0xa99e8aa
   15f62:	je     16079 <decrypt.7607de0dc2205b73@@Base+0x1959>
   15f68:	cmp    ecx,0xf090e67
   15f6e:	jne    160b6 <decrypt.7607de0dc2205b73@@Base+0x1996>
   15f74:	call   1c350 <__errno@plt>
   15f79:	cmp    DWORD PTR [rax],0x11
   15f7c:	mov    ecx,0xa99e8aa
   15f81:	jne    160a5 <decrypt.7607de0dc2205b73@@Base+0x1985>
   15f87:	jmp    160aa <decrypt.7607de0dc2205b73@@Base+0x198a>
   15f8c:	nop    DWORD PTR [rax+0x0]
   15f90:	cmp    ecx,0x408f38f0
   15f96:	je     16089 <decrypt.7607de0dc2205b73@@Base+0x1969>
   15f9c:	cmp    ecx,0x461f674a
   15fa2:	jne    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   15fa8:	mov    edi,0x5
   15fad:	lea    rsi,[rip+0x9ffc]        # 1ffb0 <dlopen@plt+0x39a0>
   15fb4:	lea    rdx,[rip+0x9cd5]        # 1fc90 <dlopen@plt+0x3680>
   15fbb:	xor    eax,eax
   15fbd:	call   1c180 <__android_log_print@plt>
   15fc2:	mov    edi,0xffffff9c
   15fc7:	mov    rsi,QWORD PTR [rsp+0x18]
   15fcc:	mov    r12d,DWORD PTR [rsp+0x28]
   15fd1:	mov    edx,r12d
   15fd4:	mov    ecx,DWORD PTR [rsp+0x2c]
   15fd8:	call   13cf0 <decrypt.b4aadfab661ad7df@@Base+0x1880>
   15fdd:	mov    r13d,eax
   15fe0:	mov    ecx,0x408f38f0
   15fe5:	jmp    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   15fea:	nop    WORD PTR [rax+rax*1+0x0]
   15ff0:	cmp    ecx,0x9b78dacd
   15ff6:	je     16099 <decrypt.7607de0dc2205b73@@Base+0x1979>
   15ffc:	cmp    ecx,0xe929dbb8
   16002:	jne    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   16008:	mov    rsi,QWORD PTR [rsp+0x38]
   1600d:	add    rsi,QWORD PTR [rsp+0x18]
   16012:	sub    rsi,QWORD PTR [rsp+0x30]
   16017:	lea    rdi,[rip+0x9ca8]        # 1fcc6 <dlopen@plt+0x36b6>
   1601e:	call   1c300 <strcmp@plt>
   16023:	mov    ecx,0x461f674a
   16028:	test   eax,eax
   1602a:	jne    16067 <decrypt.7607de0dc2205b73@@Base+0x1947>
   1602c:	jmp    1606c <decrypt.7607de0dc2205b73@@Base+0x194c>
   1602e:	mov    esi,0xf
   16033:	lea    rdi,[rip+0x9c8c]        # 1fcc6 <dlopen@plt+0x36b6>
   1603a:	call   1c570 <__strlen_chk@plt>
   1603f:	mov    QWORD PTR [rsp+0x30],rax
   16044:	mov    rdi,QWORD PTR [rsp+0x18]
   16049:	call   1c2e0 <strlen@plt>
   1604e:	mov    QWORD PTR [rsp+0x38],rax
   16053:	mov    rax,QWORD PTR [rsp+0x30]
   16058:	mov    rdx,QWORD PTR [rsp+0x38]
   1605d:	mov    ecx,0xe929dbb8
   16062:	cmp    rdx,rax
   16065:	ja     1606c <decrypt.7607de0dc2205b73@@Base+0x194c>
   16067:	mov    ecx,0x408f38f0
   1606c:	mov    r13d,DWORD PTR [rsp+0x10]
   16071:	mov    r12d,ebx
   16074:	jmp    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   16079:	mov    r14d,DWORD PTR [rsp+0x10]
   1607e:	mov    ebp,ebx
   16080:	mov    ecx,DWORD PTR [rsp+0x24]
   16084:	jmp    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   16089:	mov    ecx,0x75805a74
   1608e:	mov    ebp,r12d
   16091:	mov    r14d,r13d
   16094:	jmp    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   16099:	cmp    BYTE PTR [rsp+0xf],0x0
   1609e:	mov    ecx,0xf090e67
   160a3:	jne    160aa <decrypt.7607de0dc2205b73@@Base+0x198a>
   160a5:	mov    ecx,0x75805a74
   160aa:	mov    r14d,DWORD PTR [rsp+0x10]
   160af:	mov    ebp,ebx
   160b1:	jmp    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   160b6:	cmp    ecx,0x3da2db34
   160bc:	jne    15ef0 <decrypt.7607de0dc2205b73@@Base+0x17d0>
   160c2:	mov    rdi,QWORD PTR [rsp+0x40]
   160c7:	mov    rsi,QWORD PTR [rsp+0x18]
   160cc:	mov    edx,r15d
   160cf:	call   15c00 <decrypt.7607de0dc2205b73@@Base+0x14e0>
   160d4:	mov    eax,r14d
   160d7:	add    rsp,0x48
   160db:	pop    rbx
   160dc:	pop    r12
   160de:	pop    r13
   160e0:	pop    r14
   160e2:	pop    r15
   160e4:	pop    rbp
   160e5:	ret
   160e6:	int3
   160e7:	int3
   160e8:	int3
   160e9:	int3
   160ea:	int3
   160eb:	int3
   160ec:	int3
   160ed:	int3
   160ee:	int3
   160ef:	int3

00000000000160f0 <decrypt.b6265c700ffa0394@@Base>:
   160f0:	movaps xmm0,XMMWORD PTR [rip+0x9f19]        # 20010 <dlopen@plt+0x3a00>
   160f7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0e12]        # 6f10 <decrypt.cb877afcdd0c01fb@@Base-0x39c0>
   160fe:	movaps XMMWORD PTR [rip+0x9f0b],xmm0        # 20010 <dlopen@plt+0x3a00>
   16105:	xor    BYTE PTR [rip+0x9f14],0x20        # 20020 <dlopen@plt+0x3a10>
   1610c:	xor    BYTE PTR [rip+0x9f0e],0x20        # 20021 <dlopen@plt+0x3a11>
   16113:	xor    BYTE PTR [rip+0x9f08],0x20        # 20022 <dlopen@plt+0x3a12>
   1611a:	xor    BYTE PTR [rip+0x9f02],0x20        # 20023 <dlopen@plt+0x3a13>
   16121:	xor    BYTE PTR [rip+0x9efc],0x20        # 20024 <dlopen@plt+0x3a14>
   16128:	xor    BYTE PTR [rip+0x9ef6],0x20        # 20025 <dlopen@plt+0x3a15>
   1612f:	ret

0000000000016130 <decrypt.1c7f31cc1b312086@@Base>:
   16130:	movaps xmm0,XMMWORD PTR [rip+0x9eb9]        # 1fff0 <dlopen@plt+0x39e0>
   16137:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0d42]        # 6e80 <decrypt.cb877afcdd0c01fb@@Base-0x3a50>
   1613e:	movaps XMMWORD PTR [rip+0x9eab],xmm0        # 1fff0 <dlopen@plt+0x39e0>
   16145:	xor    BYTE PTR [rip+0x9eb4],0xc        # 20000 <dlopen@plt+0x39f0>
   1614c:	xor    BYTE PTR [rip+0x9eae],0xc        # 20001 <dlopen@plt+0x39f1>
   16153:	xor    BYTE PTR [rip+0x9ea8],0xc        # 20002 <dlopen@plt+0x39f2>
   1615a:	xor    BYTE PTR [rip+0x9ea2],0xc        # 20003 <dlopen@plt+0x39f3>
   16161:	xor    BYTE PTR [rip+0x9e9c],0xc        # 20004 <dlopen@plt+0x39f4>
   16168:	xor    BYTE PTR [rip+0x9e96],0xc        # 20005 <dlopen@plt+0x39f5>
   1616f:	xor    BYTE PTR [rip+0x9e90],0xc        # 20006 <dlopen@plt+0x39f6>
   16176:	xor    BYTE PTR [rip+0x9e8a],0xc        # 20007 <dlopen@plt+0x39f7>
   1617d:	xor    BYTE PTR [rip+0x9e84],0xc        # 20008 <dlopen@plt+0x39f8>
   16184:	xor    BYTE PTR [rip+0x9e7e],0xc        # 20009 <dlopen@plt+0x39f9>
   1618b:	xor    BYTE PTR [rip+0x9e78],0xc        # 2000a <dlopen@plt+0x39fa>
   16192:	ret
   16193:	int3
   16194:	int3
   16195:	int3
   16196:	int3
   16197:	int3
   16198:	int3
   16199:	int3
   1619a:	int3
   1619b:	int3
   1619c:	int3
   1619d:	int3
   1619e:	int3
   1619f:	int3

00000000000161a0 <decrypt.2a206a6f55fa2af6@@Base>:
   161a0:	movaps xmm0,XMMWORD PTR [rip+0x9e29]        # 1ffd0 <dlopen@plt+0x39c0>
   161a7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0ac2]        # 6c70 <decrypt.cb877afcdd0c01fb@@Base-0x3c60>
   161ae:	movaps XMMWORD PTR [rip+0x9e1b],xmm0        # 1ffd0 <dlopen@plt+0x39c0>
   161b5:	xor    BYTE PTR [rip+0x9e24],0x5        # 1ffe0 <dlopen@plt+0x39d0>
   161bc:	xor    BYTE PTR [rip+0x9e1e],0x5        # 1ffe1 <dlopen@plt+0x39d1>
   161c3:	xor    BYTE PTR [rip+0x9e18],0x5        # 1ffe2 <dlopen@plt+0x39d2>
   161ca:	xor    BYTE PTR [rip+0x9e12],0x5        # 1ffe3 <dlopen@plt+0x39d3>
   161d1:	xor    BYTE PTR [rip+0x9e0c],0x5        # 1ffe4 <dlopen@plt+0x39d4>
   161d8:	xor    BYTE PTR [rip+0x9e06],0x5        # 1ffe5 <dlopen@plt+0x39d5>
   161df:	xor    BYTE PTR [rip+0x9e00],0x5        # 1ffe6 <dlopen@plt+0x39d6>
   161e6:	xor    BYTE PTR [rip+0x9dfa],0x5        # 1ffe7 <dlopen@plt+0x39d7>
   161ed:	xor    BYTE PTR [rip+0x9df4],0x5        # 1ffe8 <dlopen@plt+0x39d8>
   161f4:	xor    BYTE PTR [rip+0x9dee],0x5        # 1ffe9 <dlopen@plt+0x39d9>
   161fb:	xor    BYTE PTR [rip+0x9de8],0x5        # 1ffea <dlopen@plt+0x39da>
   16202:	ret
   16203:	int3
   16204:	int3
   16205:	int3
   16206:	int3
   16207:	int3
   16208:	int3
   16209:	int3
   1620a:	int3
   1620b:	int3
   1620c:	int3
   1620d:	int3
   1620e:	int3
   1620f:	int3
   16210:	push   rbp
   16211:	push   r15
   16213:	push   r14
   16215:	push   r13
   16217:	push   r12
   16219:	push   rbx
   1621a:	sub    rsp,0x88
   16221:	mov    DWORD PTR [rsp+0x1c],r8d
   16226:	lea    rax,[rsp+0x40]
   1622b:	mov    QWORD PTR [rsp+0x20],rax
   16230:	mov    rbp,QWORD PTR [rsp+0x20]
   16235:	lea    rbp,[rsp+0x1c]
   1623a:	mov    QWORD PTR [rsp+0x40],rbp
   1623f:	mov    QWORD PTR [rsp+0x48],0x4
   16248:	lea    rbp,[rsp+0x50]
   1624d:	mov    QWORD PTR [rsp+0x28],rbp
   16252:	mov    rbp,QWORD PTR [rsp+0x28]
   16257:	mov    QWORD PTR [rsp+0x50],0x0
   16260:	mov    DWORD PTR [rsp+0x58],0x0
   16268:	mov    QWORD PTR [rsp+0x60],rax
   1626d:	mov    QWORD PTR [rsp+0x68],0x1
   16276:	lea    rax,[rsp+0x70]
   1627b:	mov    QWORD PTR [rsp+0x10],rax
   16280:	mov    rax,QWORD PTR [rsp+0x10]
   16285:	mov    QWORD PTR [rax],0x0
   1628c:	lea    rax,[rsp+0x78]
   16291:	mov    QWORD PTR [rsp+0x30],rax
   16296:	mov    rax,QWORD PTR [rsp+0x30]
   1629b:	mov    QWORD PTR [rax],0x0
   162a2:	test   r8d,r8d
   162a5:	setne  BYTE PTR [rsp+0xa]
   162aa:	mov    r15,rcx
   162ad:	mov    DWORD PTR [rsp+0x80],0x0
   162b8:	movsxd r13,r8d
   162bb:	lea    rbx,[r13*4+0x10]
   162c3:	shl    r13,0x2
   162c7:	mov    eax,0x7ec19f04
   162cc:	movabs r14,0x100000001
   162d6:	mov    ebp,0xb909b0dc
   162db:	nop    DWORD PTR [rax+rax*1+0x0]
   162e0:	cmp    eax,0x84d5682f
   162e5:	je     1636d <decrypt.2a206a6f55fa2af6@@Base+0x1cd>
   162eb:	cmp    eax,0xb909b0dc
   162f0:	je     16310 <decrypt.2a206a6f55fa2af6@@Base+0x170>
   162f2:	cmp    eax,0x7ec19f04
   162f7:	jne    162e0 <decrypt.2a206a6f55fa2af6@@Base+0x140>
   162f9:	cmp    BYTE PTR [rsp+0xa],0x0
   162fe:	mov    eax,0x84d5682f
   16303:	cmovne eax,ebp
   16306:	jmp    162e0 <decrypt.2a206a6f55fa2af6@@Base+0x140>
   16308:	nop    DWORD PTR [rax+rax*1+0x0]
   16310:	mov    rax,QWORD PTR [rsp+0x10]
   16315:	mov    QWORD PTR [rax],rsi
   16318:	mov    rax,QWORD PTR [rsp+0x30]
   1631d:	mov    QWORD PTR [rax],rdx
   16320:	mov    rax,QWORD PTR [rsp+0x10]
   16325:	cmp    rdx,0xf
   16329:	mov    QWORD PTR [rsp+0x38],rdx
   1632e:	mov    rbp,rsi
   16331:	mov    r12d,edi
   16334:	jbe    16340 <decrypt.2a206a6f55fa2af6@@Base+0x1a0>
   16336:	mov    rdi,QWORD PTR [rax]
   16339:	jmp    16342 <decrypt.2a206a6f55fa2af6@@Base+0x1a2>
   1633b:	nop    DWORD PTR [rax+rax*1+0x0]
   16340:	xor    edi,edi
   16342:	mov    QWORD PTR [rdi],rbx
   16345:	mov    QWORD PTR [rdi+0x8],r14
   16349:	add    rdi,0x10
   1634d:	mov    rsi,r15
   16350:	mov    rdx,r13
   16353:	call   1c400 <memcpy@plt>
   16358:	mov    eax,0x84d5682f
   1635d:	mov    edi,r12d
   16360:	mov    rsi,rbp
   16363:	mov    rdx,QWORD PTR [rsp+0x38]
   16368:	jmp    162d6 <decrypt.2a206a6f55fa2af6@@Base+0x136>
   1636d:	lea    rsi,[rsp+0x50]
   16372:	xor    edx,edx
   16374:	call   1c5b0 <sendmsg@plt>
   16379:	mov    DWORD PTR [rsp+0xc],eax
   1637d:	cmp    DWORD PTR [rsp+0xc],0x0
   16382:	sets   BYTE PTR [rsp+0xb]
   16387:	mov    eax,0x354b4383
   1638c:	lea    r14,[rip+0x9c7d]        # 20010 <dlopen@plt+0x3a00>
   16393:	lea    r15,[rip+0x9c56]        # 1fff0 <dlopen@plt+0x39e0>
   1639a:	mov    ebp,0xd99abc82
   1639f:	nop
   163a0:	cmp    eax,0xd99abc82
   163a5:	je     163c4 <decrypt.2a206a6f55fa2af6@@Base+0x224>
   163a7:	cmp    eax,0x64e40727
   163ac:	je     163f0 <decrypt.2a206a6f55fa2af6@@Base+0x250>
   163ae:	cmp    eax,0x354b4383
   163b3:	jne    163a0 <decrypt.2a206a6f55fa2af6@@Base+0x200>
   163b5:	cmp    BYTE PTR [rsp+0xb],0x0
   163ba:	mov    eax,0x64e40727
   163bf:	cmovne eax,ebp
   163c2:	jmp    163a0 <decrypt.2a206a6f55fa2af6@@Base+0x200>
   163c4:	call   1c350 <__errno@plt>
   163c9:	mov    ebx,DWORD PTR [rax]
   163cb:	mov    edi,ebx
   163cd:	call   1c390 <strerror@plt>
   163d2:	mov    edi,0x6
   163d7:	mov    rsi,r14
   163da:	mov    rdx,r15
   163dd:	mov    ecx,ebx
   163df:	mov    r8,rax
   163e2:	xor    eax,eax
   163e4:	call   1c180 <__android_log_print@plt>
   163e9:	mov    eax,0x64e40727
   163ee:	jmp    163a0 <decrypt.2a206a6f55fa2af6@@Base+0x200>
   163f0:	mov    eax,DWORD PTR [rsp+0xc]
   163f4:	mov    rcx,QWORD PTR [rsp+0x28]
   163f9:	mov    rcx,QWORD PTR [rsp+0x20]
   163fe:	add    rsp,0x88
   16405:	pop    rbx
   16406:	pop    r12
   16408:	pop    r13
   1640a:	pop    r14
   1640c:	pop    r15
   1640e:	pop    rbp
   1640f:	ret

0000000000016410 <decrypt.47b202e371257f75@@Base>:
   16410:	movaps xmm0,XMMWORD PTR [rip+0x9e69]        # 20280 <dlopen@plt+0x3c70>
   16417:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0d02]        # 7120 <decrypt.cb877afcdd0c01fb@@Base-0x37b0>
   1641e:	movaps XMMWORD PTR [rip+0x9e5b],xmm0        # 20280 <dlopen@plt+0x3c70>
   16425:	xor    BYTE PTR [rip+0x9e64],0x70        # 20290 <dlopen@plt+0x3c80>
   1642c:	xor    BYTE PTR [rip+0x9e5e],0x70        # 20291 <dlopen@plt+0x3c81>
   16433:	xor    BYTE PTR [rip+0x9e58],0x70        # 20292 <dlopen@plt+0x3c82>
   1643a:	xor    BYTE PTR [rip+0x9e52],0x70        # 20293 <dlopen@plt+0x3c83>
   16441:	xor    BYTE PTR [rip+0x9e4c],0x70        # 20294 <dlopen@plt+0x3c84>
   16448:	xor    BYTE PTR [rip+0x9e46],0x70        # 20295 <dlopen@plt+0x3c85>
   1644f:	ret

0000000000016450 <decrypt.2d35fa803895c821@@Base>:
   16450:	xor    BYTE PTR [rip+0x9e1d],0xf3        # 20274 <dlopen@plt+0x3c64>
   16457:	xor    BYTE PTR [rip+0x9e17],0xf3        # 20275 <dlopen@plt+0x3c65>
   1645e:	xor    BYTE PTR [rip+0x9e11],0xf3        # 20276 <dlopen@plt+0x3c66>
   16465:	xor    BYTE PTR [rip+0x9e0b],0xf3        # 20277 <dlopen@plt+0x3c67>
   1646c:	xor    BYTE PTR [rip+0x9e05],0xf3        # 20278 <dlopen@plt+0x3c68>
   16473:	xor    BYTE PTR [rip+0x9dff],0xf3        # 20279 <dlopen@plt+0x3c69>
   1647a:	xor    BYTE PTR [rip+0x9df9],0xf3        # 2027a <dlopen@plt+0x3c6a>
   16481:	ret
   16482:	int3
   16483:	int3
   16484:	int3
   16485:	int3
   16486:	int3
   16487:	int3
   16488:	int3
   16489:	int3
   1648a:	int3
   1648b:	int3
   1648c:	int3
   1648d:	int3
   1648e:	int3
   1648f:	int3

0000000000016490 <decrypt.50868d7113ec86f2@@Base>:
   16490:	movaps xmm0,XMMWORD PTR [rip+0x9dc9]        # 20260 <dlopen@plt+0x3c50>
   16497:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0762]        # 6c00 <decrypt.cb877afcdd0c01fb@@Base-0x3cd0>
   1649e:	movaps XMMWORD PTR [rip+0x9dbb],xmm0        # 20260 <dlopen@plt+0x3c50>
   164a5:	xor    BYTE PTR [rip+0x9dc4],0xf6        # 20270 <dlopen@plt+0x3c60>
   164ac:	xor    BYTE PTR [rip+0x9dbe],0xf6        # 20271 <dlopen@plt+0x3c61>
   164b3:	xor    BYTE PTR [rip+0x9db8],0xf6        # 20272 <dlopen@plt+0x3c62>
   164ba:	xor    BYTE PTR [rip+0x9db2],0xf6        # 20273 <dlopen@plt+0x3c63>
   164c1:	ret
   164c2:	int3
   164c3:	int3
   164c4:	int3
   164c5:	int3
   164c6:	int3
   164c7:	int3
   164c8:	int3
   164c9:	int3
   164ca:	int3
   164cb:	int3
   164cc:	int3
   164cd:	int3
   164ce:	int3
   164cf:	int3

00000000000164d0 <decrypt.eecd22bbdf2a5b5e@@Base>:
   164d0:	xor    BYTE PTR [rip+0x9d7b],0xb9        # 20252 <dlopen@plt+0x3c42>
   164d7:	xor    BYTE PTR [rip+0x9d75],0xb9        # 20253 <dlopen@plt+0x3c43>
   164de:	xor    BYTE PTR [rip+0x9d6f],0xb9        # 20254 <dlopen@plt+0x3c44>
   164e5:	xor    BYTE PTR [rip+0x9d69],0xb9        # 20255 <dlopen@plt+0x3c45>
   164ec:	xor    BYTE PTR [rip+0x9d63],0xb9        # 20256 <dlopen@plt+0x3c46>
   164f3:	xor    BYTE PTR [rip+0x9d5d],0xb9        # 20257 <dlopen@plt+0x3c47>
   164fa:	xor    BYTE PTR [rip+0x9d57],0xb9        # 20258 <dlopen@plt+0x3c48>
   16501:	xor    BYTE PTR [rip+0x9d51],0xb9        # 20259 <dlopen@plt+0x3c49>
   16508:	xor    BYTE PTR [rip+0x9d4b],0xb9        # 2025a <dlopen@plt+0x3c4a>
   1650f:	xor    BYTE PTR [rip+0x9d45],0xb9        # 2025b <dlopen@plt+0x3c4b>
   16516:	xor    BYTE PTR [rip+0x9d3f],0xb9        # 2025c <dlopen@plt+0x3c4c>
   1651d:	xor    BYTE PTR [rip+0x9d39],0xb9        # 2025d <dlopen@plt+0x3c4d>
   16524:	ret
   16525:	int3
   16526:	int3
   16527:	int3
   16528:	int3
   16529:	int3
   1652a:	int3
   1652b:	int3
   1652c:	int3
   1652d:	int3
   1652e:	int3
   1652f:	int3

0000000000016530 <decrypt.98edb1ac81d2036@@Base>:
   16530:	movaps xmm0,XMMWORD PTR [rip+0x9d09]        # 20240 <dlopen@plt+0x3c30>
   16537:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0a82]        # 6fc0 <decrypt.cb877afcdd0c01fb@@Base-0x3910>
   1653e:	movaps XMMWORD PTR [rip+0x9cfb],xmm0        # 20240 <dlopen@plt+0x3c30>
   16545:	xor    BYTE PTR [rip+0x9d04],0x80        # 20250 <dlopen@plt+0x3c40>
   1654c:	xor    BYTE PTR [rip+0x9cfe],0x80        # 20251 <dlopen@plt+0x3c41>
   16553:	ret
   16554:	int3
   16555:	int3
   16556:	int3
   16557:	int3
   16558:	int3
   16559:	int3
   1655a:	int3
   1655b:	int3
   1655c:	int3
   1655d:	int3
   1655e:	int3
   1655f:	int3

0000000000016560 <decrypt.cf2d28cd7c5b68be@@Base>:
   16560:	movaps xmm0,XMMWORD PTR [rip+0x9cb9]        # 20220 <dlopen@plt+0x3c10>
   16567:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff06e2]        # 6c50 <decrypt.cb877afcdd0c01fb@@Base-0x3c80>
   1656e:	movaps XMMWORD PTR [rip+0x9cab],xmm0        # 20220 <dlopen@plt+0x3c10>
   16575:	xor    BYTE PTR [rip+0x9cb4],0x65        # 20230 <dlopen@plt+0x3c20>
   1657c:	xor    BYTE PTR [rip+0x9cae],0x65        # 20231 <dlopen@plt+0x3c21>
   16583:	xor    BYTE PTR [rip+0x9ca8],0x65        # 20232 <dlopen@plt+0x3c22>
   1658a:	xor    BYTE PTR [rip+0x9ca2],0x65        # 20233 <dlopen@plt+0x3c23>
   16591:	xor    BYTE PTR [rip+0x9c9c],0x65        # 20234 <dlopen@plt+0x3c24>
   16598:	ret
   16599:	int3
   1659a:	int3
   1659b:	int3
   1659c:	int3
   1659d:	int3
   1659e:	int3
   1659f:	int3

00000000000165a0 <decrypt.17e68ceac6b3308@@Base>:
   165a0:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff0d19]        # 72c0 <decrypt.cb877afcdd0c01fb@@Base-0x3610>
   165a7:	movaps xmm1,XMMWORD PTR [rip+0x9c42]        # 201f0 <dlopen@plt+0x3be0>
   165ae:	xorps  xmm1,xmm0
   165b1:	movaps XMMWORD PTR [rip+0x9c38],xmm1        # 201f0 <dlopen@plt+0x3be0>
   165b8:	xorps  xmm0,XMMWORD PTR [rip+0x9c41]        # 20200 <dlopen@plt+0x3bf0>
   165bf:	movaps XMMWORD PTR [rip+0x9c3a],xmm0        # 20200 <dlopen@plt+0x3bf0>
   165c6:	movsd  xmm0,QWORD PTR [rip+0x9c42]        # 20210 <dlopen@plt+0x3c00>
   165ce:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff080b]        # 6de0 <decrypt.cb877afcdd0c01fb@@Base-0x3af0>
   165d5:	movlps QWORD PTR [rip+0x9c34],xmm0        # 20210 <dlopen@plt+0x3c00>
   165dc:	ret
   165dd:	int3
   165de:	int3
   165df:	int3

00000000000165e0 <decrypt.8424d1a1265fd51d@@Base>:
   165e0:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff0609]        # 6bf0 <decrypt.cb877afcdd0c01fb@@Base-0x3ce0>
   165e7:	movaps xmm1,XMMWORD PTR [rip+0x9bd2]        # 201c0 <dlopen@plt+0x3bb0>
   165ee:	xorps  xmm1,xmm0
   165f1:	movaps XMMWORD PTR [rip+0x9bc8],xmm1        # 201c0 <dlopen@plt+0x3bb0>
   165f8:	xorps  xmm0,XMMWORD PTR [rip+0x9bd1]        # 201d0 <dlopen@plt+0x3bc0>
   165ff:	movaps XMMWORD PTR [rip+0x9bca],xmm0        # 201d0 <dlopen@plt+0x3bc0>
   16606:	xor    BYTE PTR [rip+0x9bd3],0x47        # 201e0 <dlopen@plt+0x3bd0>
   1660d:	xor    BYTE PTR [rip+0x9bcd],0x47        # 201e1 <dlopen@plt+0x3bd1>
   16614:	xor    BYTE PTR [rip+0x9bc7],0x47        # 201e2 <dlopen@plt+0x3bd2>
   1661b:	ret
   1661c:	int3
   1661d:	int3
   1661e:	int3
   1661f:	int3

0000000000016620 <decrypt.633d5d2aead1f268@@Base>:
   16620:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff06f9]        # 6d20 <decrypt.cb877afcdd0c01fb@@Base-0x3bb0>
   16627:	movaps xmm1,XMMWORD PTR [rip+0x9b62]        # 20190 <dlopen@plt+0x3b80>
   1662e:	xorps  xmm1,xmm0
   16631:	movaps XMMWORD PTR [rip+0x9b58],xmm1        # 20190 <dlopen@plt+0x3b80>
   16638:	xorps  xmm0,XMMWORD PTR [rip+0x9b61]        # 201a0 <dlopen@plt+0x3b90>
   1663f:	movaps XMMWORD PTR [rip+0x9b5a],xmm0        # 201a0 <dlopen@plt+0x3b90>
   16646:	xor    BYTE PTR [rip+0x9b63],0xba        # 201b0 <dlopen@plt+0x3ba0>
   1664d:	xor    BYTE PTR [rip+0x9b5d],0xba        # 201b1 <dlopen@plt+0x3ba1>
   16654:	xor    BYTE PTR [rip+0x9b57],0xba        # 201b2 <dlopen@plt+0x3ba2>
   1665b:	xor    BYTE PTR [rip+0x9b51],0xba        # 201b3 <dlopen@plt+0x3ba3>
   16662:	xor    BYTE PTR [rip+0x9b4b],0xba        # 201b4 <dlopen@plt+0x3ba4>
   16669:	ret
   1666a:	int3
   1666b:	int3
   1666c:	int3
   1666d:	int3
   1666e:	int3
   1666f:	int3

0000000000016670 <decrypt.70a19dde5afa7b21@@Base>:
   16670:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff06f9]        # 6d70 <decrypt.cb877afcdd0c01fb@@Base-0x3b60>
   16677:	movaps xmm1,XMMWORD PTR [rip+0x9ad2]        # 20150 <dlopen@plt+0x3b40>
   1667e:	xorps  xmm1,xmm0
   16681:	movaps XMMWORD PTR [rip+0x9ac8],xmm1        # 20150 <dlopen@plt+0x3b40>
   16688:	movaps xmm1,XMMWORD PTR [rip+0x9ad1]        # 20160 <dlopen@plt+0x3b50>
   1668f:	xorps  xmm1,xmm0
   16692:	movaps XMMWORD PTR [rip+0x9ac7],xmm1        # 20160 <dlopen@plt+0x3b50>
   16699:	xorps  xmm0,XMMWORD PTR [rip+0x9ad0]        # 20170 <dlopen@plt+0x3b60>
   166a0:	movaps XMMWORD PTR [rip+0x9ac9],xmm0        # 20170 <dlopen@plt+0x3b60>
   166a7:	xor    BYTE PTR [rip+0x9ad2],0x7f        # 20180 <dlopen@plt+0x3b70>
   166ae:	xor    BYTE PTR [rip+0x9acc],0x7f        # 20181 <dlopen@plt+0x3b71>
   166b5:	xor    BYTE PTR [rip+0x9ac6],0x7f        # 20182 <dlopen@plt+0x3b72>
   166bc:	xor    BYTE PTR [rip+0x9ac0],0x7f        # 20183 <dlopen@plt+0x3b73>
   166c3:	ret
   166c4:	int3
   166c5:	int3
   166c6:	int3
   166c7:	int3
   166c8:	int3
   166c9:	int3
   166ca:	int3
   166cb:	int3
   166cc:	int3
   166cd:	int3
   166ce:	int3
   166cf:	int3

00000000000166d0 <decrypt.f9fdf05fb54f0515@@Base>:
   166d0:	xor    BYTE PTR [rip+0x9a70],0x26        # 20147 <dlopen@plt+0x3b37>
   166d7:	xor    BYTE PTR [rip+0x9a6a],0x26        # 20148 <dlopen@plt+0x3b38>
   166de:	xor    BYTE PTR [rip+0x9a64],0x26        # 20149 <dlopen@plt+0x3b39>
   166e5:	xor    BYTE PTR [rip+0x9a5e],0x26        # 2014a <dlopen@plt+0x3b3a>
   166ec:	xor    BYTE PTR [rip+0x9a58],0x26        # 2014b <dlopen@plt+0x3b3b>
   166f3:	ret
   166f4:	int3
   166f5:	int3
   166f6:	int3
   166f7:	int3
   166f8:	int3
   166f9:	int3
   166fa:	int3
   166fb:	int3
   166fc:	int3
   166fd:	int3
   166fe:	int3
   166ff:	int3

0000000000016700 <decrypt.52ba0e4a386ce0aa@@Base>:
   16700:	movaps xmm0,XMMWORD PTR [rip+0x9a29]        # 20130 <dlopen@plt+0x3b20>
   16707:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff07b2]        # 6ec0 <decrypt.cb877afcdd0c01fb@@Base-0x3a10>
   1670e:	movaps XMMWORD PTR [rip+0x9a1b],xmm0        # 20130 <dlopen@plt+0x3b20>
   16715:	xor    BYTE PTR [rip+0x9a24],0xc6        # 20140 <dlopen@plt+0x3b30>
   1671c:	xor    BYTE PTR [rip+0x9a1e],0xc6        # 20141 <dlopen@plt+0x3b31>
   16723:	xor    BYTE PTR [rip+0x9a18],0xc6        # 20142 <dlopen@plt+0x3b32>
   1672a:	xor    BYTE PTR [rip+0x9a12],0xc6        # 20143 <dlopen@plt+0x3b33>
   16731:	xor    BYTE PTR [rip+0x9a0c],0xc6        # 20144 <dlopen@plt+0x3b34>
   16738:	xor    BYTE PTR [rip+0x9a06],0xc6        # 20145 <dlopen@plt+0x3b35>
   1673f:	xor    BYTE PTR [rip+0x9a00],0xc6        # 20146 <dlopen@plt+0x3b36>
   16746:	ret
   16747:	int3
   16748:	int3
   16749:	int3
   1674a:	int3
   1674b:	int3
   1674c:	int3
   1674d:	int3
   1674e:	int3
   1674f:	int3

0000000000016750 <decrypt.4fdd84fdb82aab31@@Base>:
   16750:	movaps xmm0,XMMWORD PTR [rip+0x99b9]        # 20110 <dlopen@plt+0x3b00>
   16757:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0882]        # 6fe0 <decrypt.cb877afcdd0c01fb@@Base-0x38f0>
   1675e:	movaps XMMWORD PTR [rip+0x99ab],xmm0        # 20110 <dlopen@plt+0x3b00>
   16765:	xor    BYTE PTR [rip+0x99b4],0x28        # 20120 <dlopen@plt+0x3b10>
   1676c:	xor    BYTE PTR [rip+0x99ae],0x28        # 20121 <dlopen@plt+0x3b11>
   16773:	xor    BYTE PTR [rip+0x99a8],0x28        # 20122 <dlopen@plt+0x3b12>
   1677a:	xor    BYTE PTR [rip+0x99a2],0x28        # 20123 <dlopen@plt+0x3b13>
   16781:	xor    BYTE PTR [rip+0x999c],0x28        # 20124 <dlopen@plt+0x3b14>
   16788:	xor    BYTE PTR [rip+0x9996],0x28        # 20125 <dlopen@plt+0x3b15>
   1678f:	xor    BYTE PTR [rip+0x9990],0x28        # 20126 <dlopen@plt+0x3b16>
   16796:	xor    BYTE PTR [rip+0x998a],0x28        # 20127 <dlopen@plt+0x3b17>
   1679d:	xor    BYTE PTR [rip+0x9984],0x28        # 20128 <dlopen@plt+0x3b18>
   167a4:	xor    BYTE PTR [rip+0x997e],0x28        # 20129 <dlopen@plt+0x3b19>
   167ab:	xor    BYTE PTR [rip+0x9978],0x28        # 2012a <dlopen@plt+0x3b1a>
   167b2:	ret
   167b3:	int3
   167b4:	int3
   167b5:	int3
   167b6:	int3
   167b7:	int3
   167b8:	int3
   167b9:	int3
   167ba:	int3
   167bb:	int3
   167bc:	int3
   167bd:	int3
   167be:	int3
   167bf:	int3

00000000000167c0 <decrypt.8b9a7a7b4b087e06@@Base>:
   167c0:	xor    BYTE PTR [rip+0x992d],0xec        # 200f4 <dlopen@plt+0x3ae4>
   167c7:	xor    BYTE PTR [rip+0x9927],0xec        # 200f5 <dlopen@plt+0x3ae5>
   167ce:	xor    BYTE PTR [rip+0x9921],0xec        # 200f6 <dlopen@plt+0x3ae6>
   167d5:	xor    BYTE PTR [rip+0x991b],0xec        # 200f7 <dlopen@plt+0x3ae7>
   167dc:	xor    BYTE PTR [rip+0x9915],0xec        # 200f8 <dlopen@plt+0x3ae8>
   167e3:	xor    BYTE PTR [rip+0x990f],0xec        # 200f9 <dlopen@plt+0x3ae9>
   167ea:	xor    BYTE PTR [rip+0x9909],0xec        # 200fa <dlopen@plt+0x3aea>
   167f1:	xor    BYTE PTR [rip+0x9903],0xec        # 200fb <dlopen@plt+0x3aeb>
   167f8:	xor    BYTE PTR [rip+0x98fd],0xec        # 200fc <dlopen@plt+0x3aec>
   167ff:	xor    BYTE PTR [rip+0x98f7],0xec        # 200fd <dlopen@plt+0x3aed>
   16806:	xor    BYTE PTR [rip+0x98f1],0xec        # 200fe <dlopen@plt+0x3aee>
   1680d:	xor    BYTE PTR [rip+0x98eb],0xec        # 200ff <dlopen@plt+0x3aef>
   16814:	xor    BYTE PTR [rip+0x98e5],0xec        # 20100 <dlopen@plt+0x3af0>
   1681b:	ret
   1681c:	int3
   1681d:	int3
   1681e:	int3
   1681f:	int3

0000000000016820 <decrypt.1fad820123cfe541@@Base>:
   16820:	xor    BYTE PTR [rip+0x98c5],0xb2        # 200ec <dlopen@plt+0x3adc>
   16827:	xor    BYTE PTR [rip+0x98bf],0xb2        # 200ed <dlopen@plt+0x3add>
   1682e:	xor    BYTE PTR [rip+0x98b9],0xb2        # 200ee <dlopen@plt+0x3ade>
   16835:	xor    BYTE PTR [rip+0x98b3],0xb2        # 200ef <dlopen@plt+0x3adf>
   1683c:	xor    BYTE PTR [rip+0x98ad],0xb2        # 200f0 <dlopen@plt+0x3ae0>
   16843:	xor    BYTE PTR [rip+0x98a7],0xb2        # 200f1 <dlopen@plt+0x3ae1>
   1684a:	xor    BYTE PTR [rip+0x98a1],0xb2        # 200f2 <dlopen@plt+0x3ae2>
   16851:	xor    BYTE PTR [rip+0x989b],0xb2        # 200f3 <dlopen@plt+0x3ae3>
   16858:	ret
   16859:	int3
   1685a:	int3
   1685b:	int3
   1685c:	int3
   1685d:	int3
   1685e:	int3
   1685f:	int3

0000000000016860 <decrypt.5f26c9c2fffbcbe7@@Base>:
   16860:	movaps xmm0,XMMWORD PTR [rip+0x9869]        # 200d0 <dlopen@plt+0x3ac0>
   16867:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0602]        # 6e70 <decrypt.cb877afcdd0c01fb@@Base-0x3a60>
   1686e:	movaps XMMWORD PTR [rip+0x985b],xmm0        # 200d0 <dlopen@plt+0x3ac0>
   16875:	xor    BYTE PTR [rip+0x9864],0x11        # 200e0 <dlopen@plt+0x3ad0>
   1687c:	xor    BYTE PTR [rip+0x985e],0x11        # 200e1 <dlopen@plt+0x3ad1>
   16883:	xor    BYTE PTR [rip+0x9858],0x11        # 200e2 <dlopen@plt+0x3ad2>
   1688a:	xor    BYTE PTR [rip+0x9852],0x11        # 200e3 <dlopen@plt+0x3ad3>
   16891:	xor    BYTE PTR [rip+0x984c],0x11        # 200e4 <dlopen@plt+0x3ad4>
   16898:	xor    BYTE PTR [rip+0x9846],0x11        # 200e5 <dlopen@plt+0x3ad5>
   1689f:	xor    BYTE PTR [rip+0x9840],0x11        # 200e6 <dlopen@plt+0x3ad6>
   168a6:	xor    BYTE PTR [rip+0x983a],0x11        # 200e7 <dlopen@plt+0x3ad7>
   168ad:	xor    BYTE PTR [rip+0x9834],0x11        # 200e8 <dlopen@plt+0x3ad8>
   168b4:	xor    BYTE PTR [rip+0x982e],0x11        # 200e9 <dlopen@plt+0x3ad9>
   168bb:	xor    BYTE PTR [rip+0x9828],0x11        # 200ea <dlopen@plt+0x3ada>
   168c2:	xor    BYTE PTR [rip+0x9822],0x11        # 200eb <dlopen@plt+0x3adb>
   168c9:	ret
   168ca:	int3
   168cb:	int3
   168cc:	int3
   168cd:	int3
   168ce:	int3
   168cf:	int3

00000000000168d0 <decrypt.e0bbde1b4b499ecb@@Base>:
   168d0:	movaps xmm0,XMMWORD PTR [rip+0x97d9]        # 200b0 <dlopen@plt+0x3aa0>
   168d7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0432]        # 6d10 <decrypt.cb877afcdd0c01fb@@Base-0x3bc0>
   168de:	movaps XMMWORD PTR [rip+0x97cb],xmm0        # 200b0 <dlopen@plt+0x3aa0>
   168e5:	xor    BYTE PTR [rip+0x97d4],0x1d        # 200c0 <dlopen@plt+0x3ab0>
   168ec:	ret
   168ed:	int3
   168ee:	int3
   168ef:	int3

00000000000168f0 <decrypt.ed017de3029946f@@Base>:
   168f0:	movaps xmm0,XMMWORD PTR [rip+0x9799]        # 20090 <dlopen@plt+0x3a80>
   168f7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff04a2]        # 6da0 <decrypt.cb877afcdd0c01fb@@Base-0x3b30>
   168fe:	movaps XMMWORD PTR [rip+0x978b],xmm0        # 20090 <dlopen@plt+0x3a80>
   16905:	xor    BYTE PTR [rip+0x9794],0x73        # 200a0 <dlopen@plt+0x3a90>
   1690c:	xor    BYTE PTR [rip+0x978e],0x73        # 200a1 <dlopen@plt+0x3a91>
   16913:	ret
   16914:	int3
   16915:	int3
   16916:	int3
   16917:	int3
   16918:	int3
   16919:	int3
   1691a:	int3
   1691b:	int3
   1691c:	int3
   1691d:	int3
   1691e:	int3
   1691f:	int3

0000000000016920 <decrypt.7e62507eb0be1334@@Base>:
   16920:	movaps xmm0,XMMWORD PTR [rip+0x9749]        # 20070 <dlopen@plt+0x3a60>
   16927:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0a12]        # 7340 <decrypt.cb877afcdd0c01fb@@Base-0x3590>
   1692e:	movaps XMMWORD PTR [rip+0x973b],xmm0        # 20070 <dlopen@plt+0x3a60>
   16935:	xor    BYTE PTR [rip+0x9744],0x89        # 20080 <dlopen@plt+0x3a70>
   1693c:	xor    BYTE PTR [rip+0x973e],0x89        # 20081 <dlopen@plt+0x3a71>
   16943:	xor    BYTE PTR [rip+0x9738],0x89        # 20082 <dlopen@plt+0x3a72>
   1694a:	xor    BYTE PTR [rip+0x9732],0x89        # 20083 <dlopen@plt+0x3a73>
   16951:	xor    BYTE PTR [rip+0x972c],0x89        # 20084 <dlopen@plt+0x3a74>
   16958:	xor    BYTE PTR [rip+0x9726],0x89        # 20085 <dlopen@plt+0x3a75>
   1695f:	xor    BYTE PTR [rip+0x9720],0x89        # 20086 <dlopen@plt+0x3a76>
   16966:	ret
   16967:	int3
   16968:	int3
   16969:	int3
   1696a:	int3
   1696b:	int3
   1696c:	int3
   1696d:	int3
   1696e:	int3
   1696f:	int3

0000000000016970 <decrypt.b7babac5371eac8b@@Base>:
   16970:	movaps xmm0,XMMWORD PTR [rip+0x96d9]        # 20050 <dlopen@plt+0x3a40>
   16977:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0612]        # 6f90 <decrypt.cb877afcdd0c01fb@@Base-0x3940>
   1697e:	movaps XMMWORD PTR [rip+0x96cb],xmm0        # 20050 <dlopen@plt+0x3a40>
   16985:	xor    BYTE PTR [rip+0x96d4],0x9d        # 20060 <dlopen@plt+0x3a50>
   1698c:	ret
   1698d:	int3
   1698e:	int3
   1698f:	int3

0000000000016990 <decrypt.58082a5bae3a2584@@Base>:
   16990:	movaps xmm0,XMMWORD PTR [rip+0x9699]        # 20030 <dlopen@plt+0x3a20>
   16997:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff04b2]        # 6e50 <decrypt.cb877afcdd0c01fb@@Base-0x3a80>
   1699e:	movaps XMMWORD PTR [rip+0x968b],xmm0        # 20030 <dlopen@plt+0x3a20>
   169a5:	xor    BYTE PTR [rip+0x9694],0xf3        # 20040 <dlopen@plt+0x3a30>
   169ac:	xor    BYTE PTR [rip+0x968e],0xf3        # 20041 <dlopen@plt+0x3a31>
   169b3:	xor    BYTE PTR [rip+0x9688],0xf3        # 20042 <dlopen@plt+0x3a32>
   169ba:	xor    BYTE PTR [rip+0x9682],0xf3        # 20043 <dlopen@plt+0x3a33>
   169c1:	xor    BYTE PTR [rip+0x967c],0xf3        # 20044 <dlopen@plt+0x3a34>
   169c8:	xor    BYTE PTR [rip+0x9676],0xf3        # 20045 <dlopen@plt+0x3a35>
   169cf:	xor    BYTE PTR [rip+0x9670],0xf3        # 20046 <dlopen@plt+0x3a36>
   169d6:	xor    BYTE PTR [rip+0x966a],0xf3        # 20047 <dlopen@plt+0x3a37>
   169dd:	xor    BYTE PTR [rip+0x9664],0xf3        # 20048 <dlopen@plt+0x3a38>
   169e4:	xor    BYTE PTR [rip+0x965e],0xf3        # 20049 <dlopen@plt+0x3a39>
   169eb:	xor    BYTE PTR [rip+0x9658],0xf3        # 2004a <dlopen@plt+0x3a3a>
   169f2:	ret
   169f3:	int3
   169f4:	int3
   169f5:	int3
   169f6:	int3
   169f7:	int3
   169f8:	int3
   169f9:	int3
   169fa:	int3
   169fb:	int3
   169fc:	int3
   169fd:	int3
   169fe:	int3
   169ff:	int3
   16a00:	sub    rsp,0xd8
   16a07:	test   al,al
   16a09:	je     16a42 <decrypt.58082a5bae3a2584@@Base+0xb2>
   16a0b:	movaps XMMWORD PTR [rsp+0x50],xmm0
   16a10:	movaps XMMWORD PTR [rsp+0x60],xmm1
   16a15:	movaps XMMWORD PTR [rsp+0x70],xmm2
   16a1a:	movaps XMMWORD PTR [rsp+0x80],xmm3
   16a22:	movaps XMMWORD PTR [rsp+0x90],xmm4
   16a2a:	movaps XMMWORD PTR [rsp+0xa0],xmm5
   16a32:	movaps XMMWORD PTR [rsp+0xb0],xmm6
   16a3a:	movaps XMMWORD PTR [rsp+0xc0],xmm7
   16a42:	mov    QWORD PTR [rsp+0x38],rcx
   16a47:	mov    QWORD PTR [rsp+0x40],r8
   16a4c:	mov    QWORD PTR [rsp+0x48],r9
   16a51:	lea    rax,[rsp+0x20]
   16a56:	mov    QWORD PTR [rsp+0x10],rax
   16a5b:	lea    rax,[rsp+0xe0]
   16a63:	mov    QWORD PTR [rsp+0x8],rax
   16a68:	movabs rax,0x3000000018
   16a72:	mov    QWORD PTR [rsp],rax
   16a76:	lea    rcx,[rip+0x9613]        # 20090 <dlopen@plt+0x3a80>
   16a7d:	mov    r8,rsp
   16a80:	mov    edx,0x40
   16a85:	xor    esi,esi
   16a87:	call   1c360 <__vsprintf_chk@plt>
   16a8c:	add    rsp,0xd8
   16a93:	ret
   16a94:	int3
   16a95:	int3
   16a96:	int3
   16a97:	int3
   16a98:	int3
   16a99:	int3
   16a9a:	int3
   16a9b:	int3
   16a9c:	int3
   16a9d:	int3
   16a9e:	int3
   16a9f:	int3

0000000000016aa0 <decrypt.90815303cfd50bdf@@Base>:
   16aa0:	movaps xmm0,XMMWORD PTR [rip+0x98a9]        # 20350 <dlopen@plt+0x3d40>
   16aa7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0582]        # 7030 <decrypt.cb877afcdd0c01fb@@Base-0x38a0>
   16aae:	movaps XMMWORD PTR [rip+0x989b],xmm0        # 20350 <dlopen@plt+0x3d40>
   16ab5:	xor    BYTE PTR [rip+0x98a4],0x76        # 20360 <dlopen@plt+0x3d50>
   16abc:	xor    BYTE PTR [rip+0x989e],0x76        # 20361 <dlopen@plt+0x3d51>
   16ac3:	ret
   16ac4:	int3
   16ac5:	int3
   16ac6:	int3
   16ac7:	int3
   16ac8:	int3
   16ac9:	int3
   16aca:	int3
   16acb:	int3
   16acc:	int3
   16acd:	int3
   16ace:	int3
   16acf:	int3

0000000000016ad0 <decrypt.8d54b34d63b68718@@Base>:
   16ad0:	xor    BYTE PTR [rip+0x9867],0xa5        # 2033e <dlopen@plt+0x3d2e>
   16ad7:	xor    BYTE PTR [rip+0x9861],0xa5        # 2033f <dlopen@plt+0x3d2f>
   16ade:	xor    BYTE PTR [rip+0x985b],0xa5        # 20340 <dlopen@plt+0x3d30>
   16ae5:	xor    BYTE PTR [rip+0x9855],0xa5        # 20341 <dlopen@plt+0x3d31>
   16aec:	xor    BYTE PTR [rip+0x984f],0xa5        # 20342 <dlopen@plt+0x3d32>
   16af3:	xor    BYTE PTR [rip+0x9849],0xa5        # 20343 <dlopen@plt+0x3d33>
   16afa:	xor    BYTE PTR [rip+0x9843],0xa5        # 20344 <dlopen@plt+0x3d34>
   16b01:	xor    BYTE PTR [rip+0x983d],0xa5        # 20345 <dlopen@plt+0x3d35>
   16b08:	xor    BYTE PTR [rip+0x9837],0xa5        # 20346 <dlopen@plt+0x3d36>
   16b0f:	xor    BYTE PTR [rip+0x9831],0xa5        # 20347 <dlopen@plt+0x3d37>
   16b16:	xor    BYTE PTR [rip+0x982b],0xa5        # 20348 <dlopen@plt+0x3d38>
   16b1d:	xor    BYTE PTR [rip+0x9825],0xa5        # 20349 <dlopen@plt+0x3d39>
   16b24:	xor    BYTE PTR [rip+0x981f],0xa5        # 2034a <dlopen@plt+0x3d3a>
   16b2b:	ret
   16b2c:	int3
   16b2d:	int3
   16b2e:	int3
   16b2f:	int3

0000000000016b30 <decrypt.5e6574ff1f16cb1@@Base>:
   16b30:	xor    BYTE PTR [rip+0x97ff],0x50        # 20336 <dlopen@plt+0x3d26>
   16b37:	xor    BYTE PTR [rip+0x97f9],0x50        # 20337 <dlopen@plt+0x3d27>
   16b3e:	xor    BYTE PTR [rip+0x97f3],0x50        # 20338 <dlopen@plt+0x3d28>
   16b45:	xor    BYTE PTR [rip+0x97ed],0x50        # 20339 <dlopen@plt+0x3d29>
   16b4c:	xor    BYTE PTR [rip+0x97e7],0x50        # 2033a <dlopen@plt+0x3d2a>
   16b53:	xor    BYTE PTR [rip+0x97e1],0x50        # 2033b <dlopen@plt+0x3d2b>
   16b5a:	xor    BYTE PTR [rip+0x97db],0x50        # 2033c <dlopen@plt+0x3d2c>
   16b61:	xor    BYTE PTR [rip+0x97d5],0x50        # 2033d <dlopen@plt+0x3d2d>
   16b68:	ret
   16b69:	int3
   16b6a:	int3
   16b6b:	int3
   16b6c:	int3
   16b6d:	int3
   16b6e:	int3
   16b6f:	int3

0000000000016b70 <decrypt.b74445626149f612@@Base>:
   16b70:	movaps xmm0,XMMWORD PTR [rip+0x97a9]        # 20320 <dlopen@plt+0x3d10>
   16b77:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0802]        # 7380 <decrypt.cb877afcdd0c01fb@@Base-0x3550>
   16b7e:	movaps XMMWORD PTR [rip+0x979b],xmm0        # 20320 <dlopen@plt+0x3d10>
   16b85:	xor    BYTE PTR [rip+0x97a4],0x2c        # 20330 <dlopen@plt+0x3d20>
   16b8c:	xor    BYTE PTR [rip+0x979e],0x2c        # 20331 <dlopen@plt+0x3d21>
   16b93:	xor    BYTE PTR [rip+0x9798],0x2c        # 20332 <dlopen@plt+0x3d22>
   16b9a:	xor    BYTE PTR [rip+0x9792],0x2c        # 20333 <dlopen@plt+0x3d23>
   16ba1:	xor    BYTE PTR [rip+0x978c],0x2c        # 20334 <dlopen@plt+0x3d24>
   16ba8:	xor    BYTE PTR [rip+0x9786],0x2c        # 20335 <dlopen@plt+0x3d25>
   16baf:	ret

0000000000016bb0 <decrypt.929675e6abe2dc90@@Base>:
   16bb0:	movaps xmm0,XMMWORD PTR [rip+0x9749]        # 20300 <dlopen@plt+0x3cf0>
   16bb7:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff0312]        # 6ed0 <decrypt.cb877afcdd0c01fb@@Base-0x3a00>
   16bbe:	movaps XMMWORD PTR [rip+0x973b],xmm0        # 20300 <dlopen@plt+0x3cf0>
   16bc5:	xor    BYTE PTR [rip+0x9744],0x6e        # 20310 <dlopen@plt+0x3d00>
   16bcc:	xor    BYTE PTR [rip+0x973e],0x6e        # 20311 <dlopen@plt+0x3d01>
   16bd3:	xor    BYTE PTR [rip+0x9738],0x6e        # 20312 <dlopen@plt+0x3d02>
   16bda:	xor    BYTE PTR [rip+0x9732],0x6e        # 20313 <dlopen@plt+0x3d03>
   16be1:	xor    BYTE PTR [rip+0x972c],0x6e        # 20314 <dlopen@plt+0x3d04>
   16be8:	xor    BYTE PTR [rip+0x9726],0x6e        # 20315 <dlopen@plt+0x3d05>
   16bef:	xor    BYTE PTR [rip+0x9720],0x6e        # 20316 <dlopen@plt+0x3d06>
   16bf6:	xor    BYTE PTR [rip+0x971a],0x6e        # 20317 <dlopen@plt+0x3d07>
   16bfd:	xor    BYTE PTR [rip+0x9714],0x6e        # 20318 <dlopen@plt+0x3d08>
   16c04:	ret
   16c05:	int3
   16c06:	int3
   16c07:	int3
   16c08:	int3
   16c09:	int3
   16c0a:	int3
   16c0b:	int3
   16c0c:	int3
   16c0d:	int3
   16c0e:	int3
   16c0f:	int3

0000000000016c10 <decrypt.50b8fcb9cb63cae3@@Base>:
   16c10:	movaps xmm0,XMMWORD PTR [rip+0x96c9]        # 202e0 <dlopen@plt+0x3cd0>
   16c17:	xorps  xmm0,XMMWORD PTR [rip+0xffffffffffff04f2]        # 7110 <decrypt.cb877afcdd0c01fb@@Base-0x37c0>
   16c1e:	movaps XMMWORD PTR [rip+0x96bb],xmm0        # 202e0 <dlopen@plt+0x3cd0>
   16c25:	xor    BYTE PTR [rip+0x96c4],0xfd        # 202f0 <dlopen@plt+0x3ce0>
   16c2c:	xor    BYTE PTR [rip+0x96be],0xfd        # 202f1 <dlopen@plt+0x3ce1>
   16c33:	xor    BYTE PTR [rip+0x96b8],0xfd        # 202f2 <dlopen@plt+0x3ce2>
   16c3a:	xor    BYTE PTR [rip+0x96b2],0xfd        # 202f3 <dlopen@plt+0x3ce3>
   16c41:	xor    BYTE PTR [rip+0x96ac],0xfd        # 202f4 <dlopen@plt+0x3ce4>
   16c48:	xor    BYTE PTR [rip+0x96a6],0xfd        # 202f5 <dlopen@plt+0x3ce5>
   16c4f:	xor    BYTE PTR [rip+0x96a0],0xfd        # 202f6 <dlopen@plt+0x3ce6>
   16c56:	xor    BYTE PTR [rip+0x969a],0xfd        # 202f7 <dlopen@plt+0x3ce7>
   16c5d:	xor    BYTE PTR [rip+0x9694],0xfd        # 202f8 <dlopen@plt+0x3ce8>
   16c64:	xor    BYTE PTR [rip+0x968e],0xfd        # 202f9 <dlopen@plt+0x3ce9>
   16c6b:	xor    BYTE PTR [rip+0x9688],0xfd        # 202fa <dlopen@plt+0x3cea>
   16c72:	xor    BYTE PTR [rip+0x9682],0xfd        # 202fb <dlopen@plt+0x3ceb>
   16c79:	xor    BYTE PTR [rip+0x967c],0xfd        # 202fc <dlopen@plt+0x3cec>
   16c80:	ret
   16c81:	int3
   16c82:	int3
   16c83:	int3
   16c84:	int3
   16c85:	int3
   16c86:	int3
   16c87:	int3
   16c88:	int3
   16c89:	int3
   16c8a:	int3
   16c8b:	int3
   16c8c:	int3
   16c8d:	int3
   16c8e:	int3
   16c8f:	int3

0000000000016c90 <decrypt.e9e6034e1c1a4091@@Base>:
   16c90:	movaps xmm0,XMMWORD PTR [rip+0xffffffffffff0529]        # 71c0 <decrypt.cb877afcdd0c01fb@@Base-0x3710>
   16c97:	movaps xmm1,XMMWORD PTR [rip+0x9602]        # 202a0 <dlopen@plt+0x3c90>
   16c9e:	xorps  xmm1,xmm0
   16ca1:	movaps XMMWORD PTR [rip+0x95f8],xmm1        # 202a0 <dlopen@plt+0x3c90>
   16ca8:	movaps xmm1,XMMWORD PTR [rip+0x9601]        # 202b0 <dlopen@plt+0x3ca0>
   16caf:	xorps  xmm1,xmm0
   16cb2:	movaps XMMWORD PTR [rip+0x95f7],xmm1        # 202b0 <dlopen@plt+0x3ca0>
   16cb9:	xorps  xmm0,XMMWORD PTR [rip+0x9600]        # 202c0 <dlopen@plt+0x3cb0>
   16cc0:	movaps XMMWORD PTR [rip+0x95f9],xmm0        # 202c0 <dlopen@plt+0x3cb0>
   16cc7:	movsd  xmm0,QWORD PTR [rip+0x9601]        # 202d0 <dlopen@plt+0x3cc0>
   16ccf:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeffaa]        # 6c80 <decrypt.cb877afcdd0c01fb@@Base-0x3c50>
   16cd6:	movlps QWORD PTR [rip+0x95f3],xmm0        # 202d0 <dlopen@plt+0x3cc0>
   16cdd:	xor    BYTE PTR [rip+0x95f4],0x3f        # 202d8 <dlopen@plt+0x3cc8>
   16ce4:	xor    BYTE PTR [rip+0x95ee],0x3f        # 202d9 <dlopen@plt+0x3cc9>
   16ceb:	xor    BYTE PTR [rip+0x95e8],0x3f        # 202da <dlopen@plt+0x3cca>
   16cf2:	ret
   16cf3:	int3
   16cf4:	int3
   16cf5:	int3
   16cf6:	int3
   16cf7:	int3
   16cf8:	int3
   16cf9:	int3
   16cfa:	int3
   16cfb:	int3
   16cfc:	int3
   16cfd:	int3
   16cfe:	int3
   16cff:	int3
   16d00:	push   rbp
   16d01:	push   r15
   16d03:	push   r14
   16d05:	push   r13
   16d07:	push   r12
   16d09:	push   rbx
   16d0a:	sub    rsp,0x48
   16d0e:	mov    r14,rdx
   16d11:	cmp    QWORD PTR [rip+0x9f28],rdx        # 20c40 <dlopen@plt+0x4630>
   16d18:	setne  BYTE PTR [rsp+0xa]
   16d1d:	mov    r13,rcx
   16d20:	mov    rbp,rsi
   16d23:	mov    r12,rdi
   16d26:	mov    eax,0xe81d4490
   16d2b:	nop    DWORD PTR [rax+rax*1+0x0]
   16d30:	cmp    eax,0xe81d448f
   16d35:	jle    16d60 <decrypt.e9e6034e1c1a4091@@Base+0xd0>
   16d37:	cmp    eax,0x2e3eb026
   16d3c:	jg     16ee0 <decrypt.e9e6034e1c1a4091@@Base+0x250>
   16d42:	cmp    eax,0xe81d4490
   16d47:	je     16f12 <decrypt.e9e6034e1c1a4091@@Base+0x282>
   16d4d:	cmp    eax,0x41d33fa
   16d52:	jne    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16d54:	mov    eax,0x8f70c1a0
   16d59:	mov    bl,BYTE PTR [rsp+0x8]
   16d5d:	jmp    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16d5f:	nop
   16d60:	cmp    eax,0x87cb4a1d
   16d65:	je     16f29 <decrypt.e9e6034e1c1a4091@@Base+0x299>
   16d6b:	cmp    eax,0x8f70c1a0
   16d70:	je     16f79 <decrypt.e9e6034e1c1a4091@@Base+0x2e9>
   16d76:	cmp    eax,0xc0b9b04c
   16d7b:	jne    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16d7d:	mov    BYTE PTR [rsp+0x9],bl
   16d81:	mov    rbx,rbp
   16d84:	lea    rcx,[rsp+0x30]
   16d89:	mov    QWORD PTR [rsp+0x18],rcx
   16d8e:	mov    rax,QWORD PTR [rsp+0x18]
   16d93:	mov    QWORD PTR [rsp+0x10],rcx
   16d98:	mov    rax,QWORD PTR [rsp+0x10]
   16d9d:	mov    QWORD PTR [rsp+0x20],rax
   16da2:	mov    rax,QWORD PTR [rsp+0x20]
   16da7:	mov    rcx,QWORD PTR [r13+0x10]
   16dab:	mov    QWORD PTR [rax+0x10],rcx
   16daf:	movups xmm0,XMMWORD PTR [r13+0x0]
   16db4:	movups XMMWORD PTR [rax],xmm0
   16db7:	mov    rax,QWORD PTR [rsp+0x10]
   16dbc:	mov    QWORD PTR [rsp+0x28],rax
   16dc1:	mov    rax,QWORD PTR [rsp+0x28]
   16dc6:	mov    eax,DWORD PTR [rax]
   16dc8:	mov    DWORD PTR [rsp+0xc],eax
   16dcc:	mov    eax,DWORD PTR [rsp+0xc]
   16dd0:	cmp    eax,0x29
   16dd3:	setb   BYTE PTR [rsp+0xb]
   16dd8:	mov    ecx,0xecac1031
   16ddd:	xor    r15d,r15d
   16de0:	cmp    ecx,0xecac1030
   16de6:	jle    16e10 <decrypt.e9e6034e1c1a4091@@Base+0x180>
   16de8:	cmp    ecx,0x2f0d30ac
   16dee:	jg     16e50 <decrypt.e9e6034e1c1a4091@@Base+0x1c0>
   16df0:	cmp    ecx,0xecac1031
   16df6:	je     16e7b <decrypt.e9e6034e1c1a4091@@Base+0x1eb>
   16dfc:	cmp    ecx,0xf1218b91
   16e02:	jne    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16e04:	mov    ecx,0xa08e32e5
   16e09:	xor    eax,eax
   16e0b:	jmp    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16e0d:	nop    DWORD PTR [rax]
   16e10:	cmp    ecx,0x84a2f6b2
   16e16:	je     16e92 <decrypt.e9e6034e1c1a4091@@Base+0x202>
   16e18:	cmp    ecx,0xa08e32e5
   16e1e:	je     16f3b <decrypt.e9e6034e1c1a4091@@Base+0x2ab>
   16e24:	cmp    ecx,0xe9f42b14
   16e2a:	jne    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16e2c:	mov    rcx,QWORD PTR [rsp+0x10]
   16e31:	movsxd rbp,DWORD PTR [rsp+0xc]
   16e36:	add    rbp,QWORD PTR [rcx+0x10]
   16e3a:	mov    ecx,DWORD PTR [rsp+0xc]
   16e3e:	add    ecx,0x8
   16e41:	mov    rdx,QWORD PTR [rsp+0x28]
   16e46:	mov    DWORD PTR [rdx],ecx
   16e48:	mov    ecx,0x2f0d30ad
   16e4d:	jmp    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16e4f:	nop
   16e50:	cmp    ecx,0x2f0d30ad
   16e56:	je     16ebf <decrypt.e9e6034e1c1a4091@@Base+0x22f>
   16e58:	cmp    ecx,0x3947a6e4
   16e5e:	jne    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16e60:	mov    rcx,QWORD PTR [rsp+0x10]
   16e65:	mov    rbp,QWORD PTR [rcx+0x8]
   16e69:	lea    rdx,[rbp+0x8]
   16e6d:	mov    QWORD PTR [rcx+0x8],rdx
   16e71:	mov    ecx,0x2f0d30ad
   16e76:	jmp    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16e7b:	cmp    BYTE PTR [rsp+0xb],0x0
   16e80:	mov    ecx,0x3947a6e4
   16e85:	mov    edx,0xe9f42b14
   16e8a:	cmovne ecx,edx
   16e8d:	jmp    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16e92:	mov    rsi,QWORD PTR [rip+0x9d97]        # 20c30 <dlopen@plt+0x4620>
   16e99:	mov    rdx,QWORD PTR [rip+0x9d98]        # 20c38 <dlopen@plt+0x4628>
   16ea0:	mov    rax,QWORD PTR [r12]
   16ea4:	mov    rdi,r12
   16ea7:	mov    rcx,r13
   16eaa:	call   QWORD PTR [rax+0x3b0]
   16eb0:	mov    r15d,eax
   16eb3:	mov    ecx,0xa08e32e5
   16eb8:	mov    al,0x1
   16eba:	jmp    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16ebf:	mov    rcx,QWORD PTR [rsp+0x20]
   16ec4:	cmp    DWORD PTR [rbp+0x0],0x5f5f5352
   16ecb:	mov    ecx,0xf1218b91
   16ed0:	mov    edx,0x84a2f6b2
   16ed5:	cmove  ecx,edx
   16ed8:	jmp    16de0 <decrypt.e9e6034e1c1a4091@@Base+0x150>
   16edd:	nop    DWORD PTR [rax]
   16ee0:	cmp    eax,0x2e3eb027
   16ee5:	je     16f5b <decrypt.e9e6034e1c1a4091@@Base+0x2cb>
   16ee7:	cmp    eax,0x3e57b4d7
   16eec:	jne    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16ef2:	mov    rdi,r12
   16ef5:	mov    rsi,rbp
   16ef8:	mov    rdx,r14
   16efb:	mov    rcx,r13
   16efe:	call   QWORD PTR [rip+0x9d4c]        # 20c50 <dlopen@plt+0x4640>
   16f04:	mov    BYTE PTR [rsp+0x8],al
   16f08:	mov    eax,0x41d33fa
   16f0d:	jmp    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16f12:	cmp    BYTE PTR [rsp+0xa],0x0
   16f17:	mov    eax,0xc0b9b04c
   16f1c:	mov    ecx,0x2e3eb027
   16f21:	cmovne eax,ecx
   16f24:	jmp    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16f29:	mov    eax,0x41d33fa
   16f2e:	mov    ecx,r15d
   16f31:	mov    BYTE PTR [rsp+0x8],r15b
   16f36:	jmp    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16f3b:	mov    rcx,QWORD PTR [rsp+0x18]
   16f40:	test   al,0x1
   16f42:	mov    eax,0x3e57b4d7
   16f47:	mov    ecx,0x87cb4a1d
   16f4c:	cmovne eax,ecx
   16f4f:	mov    rbp,rbx
   16f52:	mov    bl,BYTE PTR [rsp+0x9]
   16f56:	jmp    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16f5b:	mov    rdi,r12
   16f5e:	mov    rsi,rbp
   16f61:	mov    rdx,r14
   16f64:	mov    rcx,r13
   16f67:	call   QWORD PTR [rip+0x9ce3]        # 20c50 <dlopen@plt+0x4640>
   16f6d:	mov    ebx,eax
   16f6f:	mov    eax,0x8f70c1a0
   16f74:	jmp    16d30 <decrypt.e9e6034e1c1a4091@@Base+0xa0>
   16f79:	mov    eax,ebx
   16f7b:	add    rsp,0x48
   16f7f:	pop    rbx
   16f80:	pop    r12
   16f82:	pop    r13
   16f84:	pop    r14
   16f86:	pop    r15
   16f88:	pop    rbp
   16f89:	ret
   16f8a:	int3
   16f8b:	int3
   16f8c:	int3
   16f8d:	int3
   16f8e:	int3
   16f8f:	int3
   16f90:	push   rbx
   16f91:	sub    rsp,0x10
   16f95:	mov    rbx,rsi
   16f98:	call   QWORD PTR [rip+0x9cca]        # 20c68 <dlopen@plt+0x4658>
   16f9e:	mov    DWORD PTR [rsp+0x4],eax
   16fa2:	cmp    DWORD PTR [rsp+0x4],0x0
   16fa7:	sete   al
   16faa:	test   rbx,rbx
   16fad:	setne  cl
   16fb0:	and    cl,al
   16fb2:	mov    BYTE PTR [rsp+0x3],cl
   16fb6:	mov    edx,0xd8d2bfb
   16fbb:	mov    eax,0xd7833586
   16fc0:	mov    ecx,0x166306b2
   16fc5:	cs nop WORD PTR [rax+rax*1+0x0]
   16fcf:	nop
   16fd0:	cmp    edx,0xd8d2bfa
   16fd6:	jg     16ff0 <decrypt.e9e6034e1c1a4091@@Base+0x360>
   16fd8:	cmp    edx,0x9c05e930
   16fde:	je     1700f <decrypt.e9e6034e1c1a4091@@Base+0x37f>
   16fe0:	cmp    edx,0xd7833586
   16fe6:	jne    16fd0 <decrypt.e9e6034e1c1a4091@@Base+0x340>
   16fe8:	jmp    1703d <decrypt.e9e6034e1c1a4091@@Base+0x3ad>
   16fea:	nop    WORD PTR [rax+rax*1+0x0]
   16ff0:	cmp    edx,0x166306b2
   16ff6:	je     17025 <decrypt.e9e6034e1c1a4091@@Base+0x395>
   16ff8:	cmp    edx,0xd8d2bfb
   16ffe:	jne    16fd0 <decrypt.e9e6034e1c1a4091@@Base+0x340>
   17000:	cmp    BYTE PTR [rsp+0x3],0x0
   17005:	mov    edx,0xd7833586
   1700a:	cmovne edx,ecx
   1700d:	jmp    16fd0 <decrypt.e9e6034e1c1a4091@@Base+0x340>
   1700f:	mov    rdx,QWORD PTR [rip+0x9c42]        # 20c58 <dlopen@plt+0x4648>
   17016:	mov    rsi,QWORD PTR [rsp+0x8]
   1701b:	mov    QWORD PTR [rsi],rdx
   1701e:	mov    edx,0xd7833586
   17023:	jmp    16fd0 <decrypt.e9e6034e1c1a4091@@Base+0x340>
   17025:	mov    rdx,QWORD PTR [rbx]
   17028:	mov    QWORD PTR [rsp+0x8],rdx
   1702d:	cmp    QWORD PTR [rsp+0x8],0x0
   17033:	mov    edx,0x9c05e930
   17038:	cmove  edx,eax
   1703b:	jmp    16fd0 <decrypt.e9e6034e1c1a4091@@Base+0x340>
   1703d:	mov    eax,DWORD PTR [rsp+0x4]
   17041:	add    rsp,0x10
   17045:	pop    rbx
   17046:	ret
   17047:	int3
   17048:	int3
   17049:	int3
   1704a:	int3
   1704b:	int3
   1704c:	int3
   1704d:	int3
   1704e:	int3
   1704f:	int3
   17050:	push   rbp
   17051:	push   r15
   17053:	push   r14
   17055:	push   r13
   17057:	push   r12
   17059:	push   rbx
   1705a:	sub    rsp,0x1c8
   17061:	mov    QWORD PTR [rsp+0xb0],rdi
   17069:	lea    rax,[rdi+0x8]
   1706d:	mov    QWORD PTR [rsp+0x138],rax
   17075:	mov    rax,QWORD PTR [rsp+0x138]
   1707d:	mov    rbp,QWORD PTR [rax]
   17080:	test   rbp,rbp
   17083:	sete   BYTE PTR [rsp+0x38]
   17088:	mov    QWORD PTR [rsp+0x180],rdx
   17090:	mov    eax,0x994a3594
   17095:	mov    ebx,0xf491caab
   1709a:	mov    r15d,0xe30de909
   170a0:	mov    r12d,0x1c39a49e
   170a6:	mov    r13d,0xaafb0f7a
   170ac:	jmp    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   170ae:	mov    eax,DWORD PTR [rsp+0x18]
   170b2:	cmp    eax,0xa
   170b5:	sete   cl
   170b8:	mov    eax,0xf491caab
   170bd:	nop    DWORD PTR [rax]
   170c0:	cmp    eax,0x9914a94
   170c5:	jg     17100 <decrypt.e9e6034e1c1a4091@@Base+0x470>
   170c7:	cmp    eax,0xc3d49a77
   170cc:	jle    171a0 <decrypt.e9e6034e1c1a4091@@Base+0x510>
   170d2:	cmp    eax,0xc3d49a78
   170d7:	je     1720a <decrypt.e9e6034e1c1a4091@@Base+0x57a>
   170dd:	cmp    eax,0xe30de909
   170e2:	je     17217 <decrypt.e9e6034e1c1a4091@@Base+0x587>
   170e8:	cmp    eax,0xf491caab
   170ed:	jne    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   170ef:	mov    eax,0x311e13da
   170f4:	mov    r14d,ecx
   170f7:	jmp    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   170f9:	nop    DWORD PTR [rax+0x0]
   17100:	cmp    eax,0x1e19e6fe
   17105:	jle    171d0 <decrypt.e9e6034e1c1a4091@@Base+0x540>
   1710b:	cmp    eax,0x1e19e6ff
   17110:	je     17237 <decrypt.e9e6034e1c1a4091@@Base+0x5a7>
   17116:	cmp    eax,0x7e0893dc
   1711b:	jne    1728e <decrypt.e9e6034e1c1a4091@@Base+0x5fe>
   17121:	mov    BYTE PTR [rsp+0x40],0x0
   17126:	mov    ecx,0x89e58440
   1712b:	nop    DWORD PTR [rax+rax*1+0x0]
   17130:	cmp    ecx,0x9ecf806a
   17136:	jg     17160 <decrypt.e9e6034e1c1a4091@@Base+0x4d0>
   17138:	cmp    ecx,0x89e58440
   1713e:	je     1718f <decrypt.e9e6034e1c1a4091@@Base+0x4ff>
   17140:	cmp    ecx,0x99435a2a
   17146:	jne    17130 <decrypt.e9e6034e1c1a4091@@Base+0x4a0>
   17148:	mov    rdi,rbp
   1714b:	mov    esi,0x2e
   17150:	call   1c5c0 <strrchr@plt>
   17155:	mov    ecx,0x9ecf806b
   1715a:	jmp    17130 <decrypt.e9e6034e1c1a4091@@Base+0x4a0>
   1715c:	nop    DWORD PTR [rax+0x0]
   17160:	cmp    ecx,0x9ecf806b
   17166:	je     1725d <decrypt.e9e6034e1c1a4091@@Base+0x5cd>
   1716c:	cmp    ecx,0xaafb0f7a
   17172:	jne    17130 <decrypt.e9e6034e1c1a4091@@Base+0x4a0>
   17174:	mov    rdi,rbp
   17177:	mov    esi,0x2e
   1717c:	mov    rdx,0xffffffffffffffff
   17183:	call   1c5d0 <__strrchr_chk@plt>
   17188:	mov    ecx,0x9ecf806b
   1718d:	jmp    17130 <decrypt.e9e6034e1c1a4091@@Base+0x4a0>
   1718f:	cmp    BYTE PTR [rsp+0x40],0x0
   17194:	mov    ecx,0x99435a2a
   17199:	cmovne ecx,r13d
   1719d:	jmp    17130 <decrypt.e9e6034e1c1a4091@@Base+0x4a0>
   1719f:	nop
   171a0:	cmp    eax,0x994a3594
   171a5:	je     17277 <decrypt.e9e6034e1c1a4091@@Base+0x5e7>
   171ab:	cmp    eax,0xab5f2880
   171b0:	jne    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   171b6:	mov    eax,DWORD PTR [rsp+0x18]
   171ba:	cmp    eax,0xd
   171bd:	mov    eax,0x9914a95
   171c2:	jmp    1722d <decrypt.e9e6034e1c1a4091@@Base+0x59d>
   171c4:	cs nop WORD PTR [rax+rax*1+0x0]
   171ce:	xchg   ax,ax
   171d0:	cmp    eax,0x9914a95
   171d5:	je     170ae <decrypt.e9e6034e1c1a4091@@Base+0x41e>
   171db:	cmp    eax,0x1c39a49e
   171e0:	jne    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   171e6:	mov    rax,QWORD PTR [rsp+0x10]
   171eb:	add    rax,0x1
   171ef:	mov    QWORD PTR [rsp],rax
   171f3:	mov    rax,QWORD PTR [rsp]
   171f7:	cmp    BYTE PTR [rax],0x6f
   171fa:	mov    eax,0xf491caab
   171ff:	cmove  eax,r15d
   17203:	xor    ecx,ecx
   17205:	jmp    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   1720a:	mov    eax,0x311e13da
   1720f:	xor    r14d,r14d
   17212:	jmp    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   17217:	mov    rax,QWORD PTR [rsp]
   1721b:	movsx  eax,BYTE PTR [rax+0x1]
   1721f:	mov    DWORD PTR [rsp+0x18],eax
   17223:	cmp    DWORD PTR [rsp+0x18],0x0
   17228:	mov    eax,0xab5f2880
   1722d:	cmove  eax,ebx
   17230:	mov    cl,0x1
   17232:	jmp    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   17237:	mov    rax,QWORD PTR [rsp+0x20]
   1723c:	add    rax,0x1
   17240:	mov    QWORD PTR [rsp+0x10],rax
   17245:	mov    rax,QWORD PTR [rsp+0x10]
   1724a:	cmp    BYTE PTR [rax],0x73
   1724d:	mov    eax,0xf491caab
   17252:	cmove  eax,r12d
   17256:	xor    ecx,ecx
   17258:	jmp    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   1725d:	mov    QWORD PTR [rsp+0x20],rax
   17262:	cmp    QWORD PTR [rsp+0x20],0x0
   17268:	mov    eax,0x1e19e6ff
   1726d:	cmove  eax,ebx
   17270:	xor    ecx,ecx
   17272:	jmp    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   17277:	cmp    BYTE PTR [rsp+0x38],0x0
   1727c:	mov    eax,0x7e0893dc
   17281:	mov    edx,0xc3d49a78
   17286:	cmovne eax,edx
   17289:	jmp    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   1728e:	cmp    eax,0x311e13da
   17293:	jne    170c0 <decrypt.e9e6034e1c1a4091@@Base+0x430>
   17299:	and    r14b,0x1
   1729d:	mov    BYTE PTR [rsp+0x2e],r14b
   172a2:	mov    eax,0xcfcb94a5
   172a7:	mov    r12d,0x4bcdc3c2
   172ad:	mov    r14d,0xe9ae3761
   172b3:	mov    r15d,0xdd981d8c
   172b9:	mov    r13d,0x219220a7
   172bf:	mov    ebx,0xf3c8b85f
   172c4:	mov    ebp,0x9a4410e3
   172c9:	mov    r9d,0x8efcf980
   172cf:	mov    r10d,0x7c110c73
   172d5:	mov    r11d,0xdbcaa111
   172db:	mov    DWORD PTR [rsp+0x68],ecx
   172df:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   172e1:	mov    eax,0xfbde233d
   172e6:	mov    ecx,DWORD PTR [rsp+0xe8]
   172ed:	mov    DWORD PTR [rsp+0xcc],ecx
   172f4:	cs nop WORD PTR [rax+rax*1+0x0]
   172fe:	xchg   ax,ax
   17300:	cmp    eax,0xf8459096
   17305:	jg     17360 <decrypt.e9e6034e1c1a4091@@Base+0x6d0>
   17307:	cmp    eax,0xbf37c70c
   1730c:	jg     173d0 <decrypt.e9e6034e1c1a4091@@Base+0x740>
   17312:	cmp    eax,0xa2afc5c6
   17317:	jg     17477 <decrypt.e9e6034e1c1a4091@@Base+0x7e7>
   1731d:	cmp    eax,0x8fb2a896
   17322:	jle    175c1 <decrypt.e9e6034e1c1a4091@@Base+0x931>
   17328:	cmp    eax,0x8fb2a897
   1732d:	je     178a3 <decrypt.e9e6034e1c1a4091@@Base+0xc13>
   17333:	cmp    eax,0x98a249e2
   17338:	je     178bd <decrypt.e9e6034e1c1a4091@@Base+0xc2d>
   1733e:	cmp    eax,0xa0e09e64
   17343:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17345:	mov    eax,0xf8459097
   1734a:	mov    DWORD PTR [rsp+0x74],0x4
   17352:	mov    ecx,DWORD PTR [rsp+0x4c]
   17356:	mov    DWORD PTR [rsp+0x94],ecx
   1735d:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1735f:	nop
   17360:	cmp    eax,0x375cff3e
   17365:	jle    17420 <decrypt.e9e6034e1c1a4091@@Base+0x790>
   1736b:	cmp    eax,0x5703d75b
   17370:	jg     174c6 <decrypt.e9e6034e1c1a4091@@Base+0x836>
   17376:	cmp    eax,0x48cd5db4
   1737b:	jle    17624 <decrypt.e9e6034e1c1a4091@@Base+0x994>
   17381:	cmp    eax,0x48cd5db5
   17386:	je     178d2 <decrypt.e9e6034e1c1a4091@@Base+0xc42>
   1738c:	cmp    eax,0x4bcdc3c2
   17391:	je     17913 <decrypt.e9e6034e1c1a4091@@Base+0xc83>
   17397:	cmp    eax,0x55ad307e
   1739c:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   173a2:	mov    eax,0x6b878f6e
   173a7:	mov    DWORD PTR [rsp+0xdc],0x1
   173b2:	mov    DWORD PTR [rsp+0xd8],0x1
   173bd:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   173c2:	cs nop WORD PTR [rax+rax*1+0x0]
   173cc:	nop    DWORD PTR [rax+0x0]
   173d0:	cmp    eax,0xd6161e83
   173d5:	jg     17523 <decrypt.e9e6034e1c1a4091@@Base+0x893>
   173db:	cmp    eax,0xc904a354
   173e0:	jle    1764f <decrypt.e9e6034e1c1a4091@@Base+0x9bf>
   173e6:	cmp    eax,0xc904a355
   173eb:	je     1794b <decrypt.e9e6034e1c1a4091@@Base+0xcbb>
   173f1:	cmp    eax,0xcfcb94a5
   173f6:	je     17973 <decrypt.e9e6034e1c1a4091@@Base+0xce3>
   173fc:	cmp    eax,0xd0e598c6
   17401:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17407:	cmp    DWORD PTR [rsp+0x74],0x0
   1740c:	mov    eax,0x375cff3f
   17411:	mov    ecx,0xed1b2896
   17416:	cmove  eax,ecx
   17419:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1741e:	xchg   ax,ax
   17420:	cmp    eax,0x937b6bf
   17425:	jle    17573 <decrypt.e9e6034e1c1a4091@@Base+0x8e3>
   1742b:	cmp    eax,0xc842925
   17430:	jle    1769c <decrypt.e9e6034e1c1a4091@@Base+0xa0c>
   17436:	cmp    eax,0xc842926
   1743b:	je     1798a <decrypt.e9e6034e1c1a4091@@Base+0xcfa>
   17441:	cmp    eax,0x11771b48
   17446:	je     179a1 <decrypt.e9e6034e1c1a4091@@Base+0xd11>
   1744c:	cmp    eax,0x362ee619
   17451:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17457:	mov    eax,0xdad93553
   1745c:	mov    DWORD PTR [rsp+0xe4],0x2
   17467:	mov    ecx,DWORD PTR [rsp+0x4c]
   1746b:	mov    DWORD PTR [rsp+0xe0],ecx
   17472:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17477:	cmp    eax,0xaf3e9481
   1747c:	jle    176db <decrypt.e9e6034e1c1a4091@@Base+0xa4b>
   17482:	cmp    eax,0xaf3e9482
   17487:	je     179c1 <decrypt.e9e6034e1c1a4091@@Base+0xd31>
   1748d:	cmp    eax,0xb386a23f
   17492:	je     179e1 <decrypt.e9e6034e1c1a4091@@Base+0xd51>
   17498:	cmp    eax,0xbb428fed
   1749d:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   174a3:	cmp    QWORD PTR [rsp+0xb8],0x0
   174ac:	mov    eax,0xa40d3b30
   174b1:	mov    ecx,0xf9d2d706
   174b6:	cmove  eax,ecx
   174b9:	mov    ecx,DWORD PTR [rsp+0x4c]
   174bd:	mov    DWORD PTR [rsp+0x48],ecx
   174c1:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   174c6:	cmp    eax,0x60c46a44
   174cb:	jle    17737 <decrypt.e9e6034e1c1a4091@@Base+0xaa7>
   174d1:	cmp    eax,0x60c46a45
   174d6:	je     180ad <decrypt.e9e6034e1c1a4091@@Base+0x141d>
   174dc:	cmp    eax,0x63e50c5e
   174e1:	je     180d2 <decrypt.e9e6034e1c1a4091@@Base+0x1442>
   174e7:	cmp    eax,0x6b878f6e
   174ec:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   174f2:	mov    edx,DWORD PTR [rsp+0xd8]
   174f9:	test   edx,edx
   174fb:	mov    eax,0x937b6c0
   17500:	mov    ecx,0xbf37c70d
   17505:	cmove  eax,ecx
   17508:	mov    ecx,DWORD PTR [rsp+0xdc]
   1750f:	mov    DWORD PTR [rsp+0x6c],ecx
   17513:	mov    DWORD PTR [rsp+0x70],edx
   17517:	mov    DWORD PTR [rsp+0x90],ecx
   1751e:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17523:	cmp    eax,0xec0d4347
   17528:	jle    17792 <decrypt.e9e6034e1c1a4091@@Base+0xb02>
   1752e:	cmp    eax,0xec0d4348
   17533:	je     1810b <decrypt.e9e6034e1c1a4091@@Base+0x147b>
   17539:	cmp    eax,0xed1b2896
   1753e:	je     1812b <decrypt.e9e6034e1c1a4091@@Base+0x149b>
   17544:	cmp    eax,0xf0f0aefc
   17549:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1754f:	mov    rax,QWORD PTR [rsp+0x30]
   17554:	mov    rax,QWORD PTR [rax+0x18]
   17558:	mov    QWORD PTR [rsp+0x168],rax
   17560:	cmp    QWORD PTR [rsp+0x168],0x0
   17569:	mov    eax,0x60c46a45
   1756e:	jmp    17684 <decrypt.e9e6034e1c1a4091@@Base+0x9f4>
   17573:	cmp    eax,0xfbac300c
   17578:	jle    177d0 <decrypt.e9e6034e1c1a4091@@Base+0xb40>
   1757e:	cmp    eax,0xfbac300d
   17583:	je     172e1 <decrypt.e9e6034e1c1a4091@@Base+0x651>
   17589:	cmp    eax,0xfdff47a1
   1758e:	jne    19409 <decrypt.e9e6034e1c1a4091@@Base+0x2779>
   17594:	mov    edx,DWORD PTR [rsp+0xd0]
   1759b:	test   edx,edx
   1759d:	mov    eax,0x937b6c0
   175a2:	cmove  eax,r12d
   175a6:	mov    ecx,DWORD PTR [rsp+0xd4]
   175ad:	mov    DWORD PTR [rsp+0x6c],ecx
   175b1:	mov    DWORD PTR [rsp+0x70],edx
   175b5:	mov    DWORD PTR [rsp+0x8c],ecx
   175bc:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   175c1:	cmp    eax,0x834be68e
   175c6:	je     18145 <decrypt.e9e6034e1c1a4091@@Base+0x14b5>
   175cc:	cmp    eax,0x8678d48f
   175d1:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   175d7:	movzx  eax,WORD PTR [rsp+0x56]
   175dc:	add    eax,0x1
   175df:	mov    rcx,QWORD PTR [rsp+0x100]
   175e7:	mov    WORD PTR [rcx],ax
   175ea:	mov    rbp,QWORD PTR [rsp+0x30]
   175ef:	mov    rdi,QWORD PTR [rbp+0x28]
   175f3:	movzx  esi,ax
   175f6:	shl    rsi,0x3
   175fa:	call   1c5e0 <realloc@plt>
   175ff:	mov    r11d,0xdbcaa111
   17605:	mov    r10d,0x7c110c73
   1760b:	mov    r9d,0x8efcf980
   17611:	mov    QWORD PTR [rbp+0x28],rax
   17615:	mov    ebp,0x9a4410e3
   1761a:	mov    eax,0x57e18ea2
   1761f:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17624:	cmp    eax,0x375cff3f
   17629:	je     18203 <decrypt.e9e6034e1c1a4091@@Base+0x1573>
   1762f:	cmp    eax,0x469a4b70
   17634:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1763a:	mov    eax,0xfbac300d
   1763f:	mov    DWORD PTR [rsp+0xe8],0x0
   1764a:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1764f:	cmp    eax,0xbf37c70d
   17654:	je     18226 <decrypt.e9e6034e1c1a4091@@Base+0x1596>
   1765a:	cmp    eax,0xc44a1517
   1765f:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17665:	mov    rax,QWORD PTR [rsp+0x30]
   1766a:	mov    rax,QWORD PTR [rax+0x10]
   1766e:	mov    QWORD PTR [rsp+0x160],rax
   17676:	cmp    QWORD PTR [rsp+0x160],0x0
   1767f:	mov    eax,0xf0f0aefc
   17684:	mov    ecx,0xbf37c70d
   17689:	cmove  eax,ecx
   1768c:	mov    ecx,DWORD PTR [rsp+0x48]
   17690:	mov    DWORD PTR [rsp+0x90],ecx
   17697:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1769c:	cmp    eax,0x937b6c0
   176a1:	je     18243 <decrypt.e9e6034e1c1a4091@@Base+0x15b3>
   176a7:	cmp    eax,0x9d65b19
   176ac:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   176b2:	mov    rax,QWORD PTR [rsp+0x180]
   176ba:	mov    QWORD PTR [rsp+0x30],rax
   176bf:	mov    rax,QWORD PTR [rsp+0x30]
   176c4:	add    QWORD PTR [rax+0x8],0x1
   176c9:	mov    eax,0xa2afc5c7
   176ce:	mov    DWORD PTR [rsp+0x68],0x0
   176d6:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   176db:	cmp    eax,0xa2afc5c7
   176e0:	je     18260 <decrypt.e9e6034e1c1a4091@@Base+0x15d0>
   176e6:	cmp    eax,0xa40d3b30
   176eb:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   176f1:	mov    rax,QWORD PTR [rsp+0x30]
   176f6:	add    rax,0x10
   176fa:	mov    QWORD PTR [rsp+0x148],rax
   17702:	mov    rax,QWORD PTR [rsp+0x148]
   1770a:	mov    rax,QWORD PTR [rax]
   1770d:	mov    QWORD PTR [rsp+0x150],rax
   17715:	cmp    QWORD PTR [rsp+0x150],0x0
   1771e:	mov    eax,0xc904a355
   17723:	cmove  eax,r12d
   17727:	mov    ecx,DWORD PTR [rsp+0x4c]
   1772b:	mov    DWORD PTR [rsp+0x8c],ecx
   17732:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17737:	cmp    eax,0x5703d75c
   1773c:	je     18282 <decrypt.e9e6034e1c1a4091@@Base+0x15f2>
   17742:	cmp    eax,0x57e18ea2
   17747:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1774d:	mov    rax,QWORD PTR [rsp+0x138]
   17755:	mov    rdi,QWORD PTR [rax]
   17758:	call   1c1b0 <strdup@plt>
   1775d:	mov    r11d,0xdbcaa111
   17763:	mov    r10d,0x7c110c73
   17769:	mov    r9d,0x8efcf980
   1776f:	mov    rcx,QWORD PTR [rsp+0x30]
   17774:	mov    rcx,QWORD PTR [rcx+0x28]
   17778:	mov    rdx,QWORD PTR [rsp+0x100]
   17780:	movzx  edx,WORD PTR [rdx]
   17783:	mov    QWORD PTR [rcx+rdx*8-0x8],rax
   17788:	mov    eax,0xf9d2d706
   1778d:	jmp    1793b <decrypt.e9e6034e1c1a4091@@Base+0xcab>
   17792:	cmp    eax,0xd6161e84
   17797:	je     182ae <decrypt.e9e6034e1c1a4091@@Base+0x161e>
   1779d:	cmp    eax,0xdad93553
   177a2:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   177a8:	cmp    DWORD PTR [rsp+0xe4],0x2
   177b0:	mov    eax,0xfbac300d
   177b5:	mov    ecx,0x469a4b70
   177ba:	cmove  eax,ecx
   177bd:	mov    ecx,DWORD PTR [rsp+0xe0]
   177c4:	mov    DWORD PTR [rsp+0xe8],ecx
   177cb:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   177d0:	cmp    eax,0xf8459097
   177d5:	je     18348 <decrypt.e9e6034e1c1a4091@@Base+0x16b8>
   177db:	cmp    eax,0xf9d2d706
   177e0:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   177e6:	mov    rax,QWORD PTR [rsp+0x30]
   177eb:	mov    rax,QWORD PTR [rax+0x20]
   177ef:	mov    QWORD PTR [rsp+0x80],rax
   177f7:	mov    rax,QWORD PTR [rsp+0x140]
   177ff:	mov    edx,0xe143949
   17804:	mov    QWORD PTR [rsp+0x110],rax
   1780c:	nop    DWORD PTR [rax+0x0]
   17810:	cmp    edx,0x2b5ccae1
   17816:	jg     17850 <decrypt.e9e6034e1c1a4091@@Base+0xbc0>
   17818:	cmp    edx,0xc5af4d4c
   1781e:	je     18362 <decrypt.e9e6034e1c1a4091@@Base+0x16d2>
   17824:	cmp    edx,0xe8829946
   1782a:	je     17873 <decrypt.e9e6034e1c1a4091@@Base+0xbe3>
   1782c:	cmp    edx,0xe143949
   17832:	jne    17810 <decrypt.e9e6034e1c1a4091@@Base+0xb80>
   17834:	mov    rdx,QWORD PTR [rax]
   17837:	mov    QWORD PTR [rsp],rdx
   1783b:	cmp    QWORD PTR [rsp],0x0
   17840:	mov    edx,0x2b5ccae2
   17845:	mov    esi,0xe8829946
   1784a:	cmove  edx,esi
   1784d:	jmp    17810 <decrypt.e9e6034e1c1a4091@@Base+0xb80>
   1784f:	nop
   17850:	cmp    edx,0x2b5ccae2
   17856:	je     1787c <decrypt.e9e6034e1c1a4091@@Base+0xbec>
   17858:	cmp    edx,0x2ba4e3cc
   1785e:	je     17896 <decrypt.e9e6034e1c1a4091@@Base+0xc06>
   17860:	cmp    edx,0x3c25a876
   17866:	jne    17810 <decrypt.e9e6034e1c1a4091@@Base+0xb80>
   17868:	add    rax,0x10
   1786c:	mov    edx,0xe143949
   17871:	jmp    17810 <decrypt.e9e6034e1c1a4091@@Base+0xb80>
   17873:	mov    edx,0xc5af4d4c
   17878:	xor    ecx,ecx
   1787a:	jmp    17810 <decrypt.e9e6034e1c1a4091@@Base+0xb80>
   1787c:	mov    rdx,QWORD PTR [rsp]
   17880:	cmp    rdx,0x6
   17884:	mov    edx,0x3c25a876
   17889:	mov    esi,0x2ba4e3cc
   1788e:	cmove  edx,esi
   17891:	jmp    17810 <decrypt.e9e6034e1c1a4091@@Base+0xb80>
   17896:	mov    edx,0xc5af4d4c
   1789b:	mov    rcx,rax
   1789e:	jmp    17810 <decrypt.e9e6034e1c1a4091@@Base+0xb80>
   178a3:	mov    eax,0x937b6c0
   178a8:	mov    DWORD PTR [rsp+0x70],0x1
   178b0:	mov    DWORD PTR [rsp+0x6c],0x8
   178b8:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   178bd:	mov    eax,0xfbde233d
   178c2:	mov    DWORD PTR [rsp+0xcc],0x0
   178cd:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   178d2:	mov    rax,QWORD PTR [rsp+0x100]
   178da:	mov    WORD PTR [rax],0x1
   178df:	mov    edi,0x1
   178e4:	mov    esi,0x8
   178e9:	call   1c5f0 <calloc@plt>
   178ee:	mov    r11d,0xdbcaa111
   178f4:	mov    r10d,0x7c110c73
   178fa:	mov    r9d,0x8efcf980
   17900:	mov    rcx,QWORD PTR [rsp+0x30]
   17905:	mov    QWORD PTR [rcx+0x28],rax
   17909:	mov    eax,0x57e18ea2
   1790e:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17913:	mov    rax,QWORD PTR [rsp+0x148]
   1791b:	mov    rcx,QWORD PTR [rsp+0xb8]
   17923:	mov    QWORD PTR [rax],rcx
   17926:	mov    rax,QWORD PTR [rsp+0x30]
   1792b:	test   BYTE PTR [rax],0x4
   1792e:	mov    eax,0x63e50c5e
   17933:	mov    ecx,0xf9d2d706
   17938:	cmove  eax,ecx
   1793b:	mov    ecx,DWORD PTR [rsp+0x8c]
   17942:	mov    DWORD PTR [rsp+0x48],ecx
   17946:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1794b:	mov    rax,QWORD PTR [rsp+0xb8]
   17953:	mov    rax,QWORD PTR [rax]
   17956:	mov    rcx,QWORD PTR [rsp+0x150]
   1795e:	cmp    rax,QWORD PTR [rcx]
   17961:	mov    eax,0xaf3e9482
   17966:	mov    ecx,0x11771b48
   1796b:	cmove  eax,ecx
   1796e:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   17973:	cmp    BYTE PTR [rsp+0x2e],0x0
   17978:	mov    eax,0x98a249e2
   1797d:	mov    ecx,0x9d65b19
   17982:	cmovne eax,ecx
   17985:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1798a:	cmp    DWORD PTR [rsp+0x74],0x4
   1798f:	mov    eax,0xed1b2896
   17994:	mov    ecx,0xd0e598c6
   17999:	cmovl  eax,ecx
   1799c:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   179a1:	mov    eax,0xfdff47a1
   179a6:	mov    DWORD PTR [rsp+0xd0],0x0
   179b1:	mov    ecx,DWORD PTR [rsp+0x4c]
   179b5:	mov    DWORD PTR [rsp+0xd4],ecx
   179bc:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   179c1:	mov    eax,0xfdff47a1
   179c6:	mov    DWORD PTR [rsp+0xd4],0x1
   179d1:	mov    DWORD PTR [rsp+0xd0],0x1
   179dc:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   179e1:	mov    rcx,QWORD PTR [rsp+0xb0]
   179e9:	mov    rax,QWORD PTR [rcx]
   179ec:	add    rax,QWORD PTR [rsp+0x190]
   179f4:	mov    QWORD PTR [rsp+0x140],rax
   179fc:	mov    rax,QWORD PTR [rsp+0x30]
   17a01:	mov    rcx,QWORD PTR [rcx+0x8]
   17a05:	mov    QWORD PTR [rsp+0x78],rcx
   17a0a:	movzx  eax,WORD PTR [rax]
   17a0d:	mov    DWORD PTR [rsp+0x60],eax
   17a11:	mov    eax,DWORD PTR [rsp+0x60]
   17a15:	shr    al,1
   17a17:	and    al,0x1
   17a19:	mov    BYTE PTR [rsp+0x108],al
   17a20:	mov    ecx,0x4f6c4d0c
   17a25:	mov    eax,0x584936f8
   17a2a:	jmp    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   17a2c:	mov    ecx,0x818a2ec
   17a31:	xor    r8d,r8d
   17a34:	cs nop WORD PTR [rax+rax*1+0x0]
   17a3e:	xchg   ax,ax
   17a40:	cmp    ecx,0xf700aae0
   17a46:	jg     17a80 <decrypt.e9e6034e1c1a4091@@Base+0xdf0>
   17a48:	cmp    ecx,0xdc8af94b
   17a4e:	jg     17ac0 <decrypt.e9e6034e1c1a4091@@Base+0xe30>
   17a50:	cmp    ecx,0x89accd0f
   17a56:	je     18050 <decrypt.e9e6034e1c1a4091@@Base+0x13c0>
   17a5c:	cmp    ecx,0xbbd1255f
   17a62:	jne    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   17a64:	mov    rcx,QWORD PTR [rsp+0x78]
   17a69:	cmp    BYTE PTR [rcx],0x2f
   17a6c:	mov    ecx,0x89accd0f
   17a71:	cmove  ecx,r14d
   17a75:	mov    sil,0x1
   17a78:	jmp    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   17a7a:	nop    WORD PTR [rax+rax*1+0x0]
   17a80:	cmp    ecx,0x4f6c4d0b
   17a86:	jle    1803b <decrypt.e9e6034e1c1a4091@@Base+0x13ab>
   17a8c:	cmp    ecx,0x5c063c94
   17a92:	je     1805d <decrypt.e9e6034e1c1a4091@@Base+0x13cd>
   17a98:	cmp    ecx,0x4f6c4d0c
   17a9e:	jne    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   17aa0:	cmp    BYTE PTR [rsp+0x108],0x0
   17aa8:	mov    ecx,0x5c063c94
   17aad:	mov    edx,0xf700aae1
   17ab2:	cmovne ecx,edx
   17ab5:	jmp    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   17ab7:	nop    WORD PTR [rax+rax*1+0x0]
   17ac0:	cmp    ecx,0xdc8af94c
   17ac6:	je     17a2c <decrypt.e9e6034e1c1a4091@@Base+0xd9c>
   17acc:	cmp    ecx,0xe9ae3761
   17ad2:	jne    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   17ad8:	mov    rcx,QWORD PTR [rsp+0x78]
   17add:	test   rcx,rcx
   17ae0:	setne  BYTE PTR [rsp+0x58]
   17ae5:	lea    rdx,[rcx+0x1]
   17ae9:	mov    esi,0xba9cf63b
   17aee:	jmp    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17af0:	mov    QWORD PTR [rsp+0x38],rdx
   17af5:	mov    rsi,QWORD PTR [rsp+0x38]
   17afa:	cmp    BYTE PTR [rsi],0x73
   17afd:	mov    esi,0xafe27475
   17b02:	mov    edi,0x93ce0b8f
   17b07:	cmove  esi,edi
   17b0a:	xor    edi,edi
   17b0c:	cmp    esi,0xdd981d8b
   17b12:	jle    17b60 <decrypt.e9e6034e1c1a4091@@Base+0xed0>
   17b14:	cmp    esi,0x219220a6
   17b1a:	jle    17ba0 <decrypt.e9e6034e1c1a4091@@Base+0xf10>
   17b20:	cmp    esi,0x219220a7
   17b26:	je     17af0 <decrypt.e9e6034e1c1a4091@@Base+0xe60>
   17b28:	cmp    esi,0x6820b84d
   17b2e:	je     17c07 <decrypt.e9e6034e1c1a4091@@Base+0xf77>
   17b34:	cmp    esi,0x75a79d4a
   17b3a:	jne    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17b3c:	mov    rsi,QWORD PTR [rsp+0x18]
   17b41:	add    rsi,0x1
   17b45:	mov    QWORD PTR [rsp+0x20],rsi
   17b4a:	mov    rsi,QWORD PTR [rsp+0x20]
   17b4f:	cmp    BYTE PTR [rsi],0x74
   17b52:	mov    esi,0xafe27475
   17b57:	mov    edi,0xa5327801
   17b5c:	jmp    17b07 <decrypt.e9e6034e1c1a4091@@Base+0xe77>
   17b5e:	xchg   ax,ax
   17b60:	cmp    esi,0xa5327800
   17b66:	jle    17be0 <decrypt.e9e6034e1c1a4091@@Base+0xf50>
   17b68:	cmp    esi,0xa5327801
   17b6e:	je     17c1d <decrypt.e9e6034e1c1a4091@@Base+0xf8d>
   17b74:	cmp    esi,0xba9cf63b
   17b7a:	jne    17c8d <decrypt.e9e6034e1c1a4091@@Base+0xffd>
   17b80:	cmp    BYTE PTR [rsp+0x58],0x0
   17b85:	mov    esi,0xafe27475
   17b8a:	cmovne esi,ebp
   17b8d:	xor    edi,edi
   17b8f:	jmp    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17b94:	cs nop WORD PTR [rax+rax*1+0x0]
   17b9e:	xchg   ax,ax
   17ba0:	cmp    esi,0xdd981d8c
   17ba6:	je     17c42 <decrypt.e9e6034e1c1a4091@@Base+0xfb2>
   17bac:	cmp    esi,0xf3c8b85f
   17bb2:	jne    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17bb8:	mov    rsi,QWORD PTR [rsp+0x10]
   17bbd:	add    rsi,0x1
   17bc1:	mov    QWORD PTR [rsp],rsi
   17bc5:	mov    rsi,QWORD PTR [rsp]
   17bc9:	cmp    BYTE PTR [rsi],0x6d
   17bcc:	mov    esi,0xafe27475
   17bd1:	mov    edi,0x6820b84d
   17bd6:	jmp    17b07 <decrypt.e9e6034e1c1a4091@@Base+0xe77>
   17bdb:	nop    DWORD PTR [rax+rax*1+0x0]
   17be0:	cmp    esi,0x93ce0b8f
   17be6:	je     17c67 <decrypt.e9e6034e1c1a4091@@Base+0xfd7>
   17be8:	cmp    esi,0x9a4410e3
   17bee:	jne    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17bf4:	cmp    BYTE PTR [rcx],0x2f
   17bf7:	mov    esi,0xafe27475
   17bfc:	cmove  esi,r13d
   17c00:	xor    edi,edi
   17c02:	jmp    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17c07:	mov    rsi,QWORD PTR [rsp]
   17c0b:	cmp    BYTE PTR [rsi+0x1],0x2f
   17c0f:	sete   dil
   17c13:	mov    esi,0xafe27475
   17c18:	jmp    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17c1d:	mov    rsi,QWORD PTR [rsp+0x20]
   17c22:	add    rsi,0x1
   17c26:	mov    QWORD PTR [rsp+0x10],rsi
   17c2b:	mov    rsi,QWORD PTR [rsp+0x10]
   17c30:	cmp    BYTE PTR [rsi],0x65
   17c33:	mov    esi,0xafe27475
   17c38:	cmove  esi,ebx
   17c3b:	xor    edi,edi
   17c3d:	jmp    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17c42:	mov    rsi,QWORD PTR [rsp+0x40]
   17c47:	add    rsi,0x1
   17c4b:	mov    QWORD PTR [rsp+0x18],rsi
   17c50:	mov    rsi,QWORD PTR [rsp+0x18]
   17c55:	cmp    BYTE PTR [rsi],0x73
   17c58:	mov    esi,0xafe27475
   17c5d:	mov    edi,0x75a79d4a
   17c62:	jmp    17b07 <decrypt.e9e6034e1c1a4091@@Base+0xe77>
   17c67:	mov    rsi,QWORD PTR [rsp+0x38]
   17c6c:	add    rsi,0x1
   17c70:	mov    QWORD PTR [rsp+0x40],rsi
   17c75:	mov    rsi,QWORD PTR [rsp+0x40]
   17c7a:	cmp    BYTE PTR [rsi],0x79
   17c7d:	mov    esi,0xafe27475
   17c82:	cmove  esi,r15d
   17c86:	xor    edi,edi
   17c88:	jmp    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17c8d:	cmp    esi,0xafe27475
   17c93:	jne    17b0c <decrypt.e9e6034e1c1a4091@@Base+0xe7c>
   17c99:	and    dil,0x1
   17c9d:	mov    BYTE PTR [rsp+0xa8],dil
   17ca5:	mov    edi,0xf6504f2
   17caa:	nop    WORD PTR [rax+rax*1+0x0]
   17cb0:	cmp    edi,0x2c0cd81a
   17cb6:	jg     17eb0 <decrypt.e9e6034e1c1a4091@@Base+0x1220>
   17cbc:	cmp    edi,0xc1cab3ec
   17cc2:	je     17edf <decrypt.e9e6034e1c1a4091@@Base+0x124f>
   17cc8:	cmp    edi,0xf6504f2
   17cce:	je     17eec <decrypt.e9e6034e1c1a4091@@Base+0x125c>
   17cd4:	cmp    edi,0x1463428b
   17cda:	jne    17cb0 <decrypt.e9e6034e1c1a4091@@Base+0x1020>
   17cdc:	test   rcx,rcx
   17cdf:	setne  BYTE PTR [rsp+0x58]
   17ce4:	mov    edi,0xd2e34f42
   17ce9:	jmp    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17ceb:	mov    rdi,QWORD PTR [rsp+0x40]
   17cf0:	add    rdi,0x1
   17cf4:	mov    QWORD PTR [rsp+0x18],rdi
   17cf9:	mov    rdi,QWORD PTR [rsp+0x18]
   17cfe:	cmp    BYTE PTR [rdi],0x6e
   17d01:	mov    edi,0xb5a49e89
   17d06:	mov    ebp,0xd1e3aa58
   17d0b:	cmove  edi,ebp
   17d0e:	xor    ebp,ebp
   17d10:	cmp    edi,0xd2e34f41
   17d16:	jle    17d70 <decrypt.e9e6034e1c1a4091@@Base+0x10e0>
   17d18:	cmp    edi,0x915f333
   17d1e:	jle    17db0 <decrypt.e9e6034e1c1a4091@@Base+0x1120>
   17d24:	cmp    edi,0x915f334
   17d2a:	je     17ceb <decrypt.e9e6034e1c1a4091@@Base+0x105b>
   17d2c:	cmp    edi,0x584936f8
   17d32:	je     17e1e <decrypt.e9e6034e1c1a4091@@Base+0x118e>
   17d38:	cmp    edi,0x7c110c73
   17d3e:	jne    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17d40:	mov    rdi,QWORD PTR [rsp+0x20]
   17d45:	add    rdi,0x1
   17d49:	mov    QWORD PTR [rsp+0x10],rdi
   17d4e:	mov    rdi,QWORD PTR [rsp+0x10]
   17d53:	cmp    BYTE PTR [rdi],0x6f
   17d56:	mov    edi,0xb5a49e89
   17d5b:	mov    ebp,0xbe4b71eb
   17d60:	jmp    17d0b <decrypt.e9e6034e1c1a4091@@Base+0x107b>
   17d62:	cs nop WORD PTR [rax+rax*1+0x0]
   17d6c:	nop    DWORD PTR [rax+0x0]
   17d70:	cmp    edi,0xbe4b71ea
   17d76:	jg     17de0 <decrypt.e9e6034e1c1a4091@@Base+0x1150>
   17d78:	cmp    edi,0x8efcf980
   17d7e:	je     17e43 <decrypt.e9e6034e1c1a4091@@Base+0x11b3>
   17d84:	cmp    edi,0xbb36f261
   17d8a:	jne    17e92 <decrypt.e9e6034e1c1a4091@@Base+0x1202>
   17d90:	mov    QWORD PTR [rsp+0x38],rdx
   17d95:	mov    rdi,QWORD PTR [rsp+0x38]
   17d9a:	cmp    BYTE PTR [rdi],0x76
   17d9d:	mov    edi,0xb5a49e89
   17da2:	cmove  edi,eax
   17da5:	xor    ebp,ebp
   17da7:	jmp    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17dac:	nop    DWORD PTR [rax+0x0]
   17db0:	cmp    edi,0xd2e34f42
   17db6:	je     17e59 <decrypt.e9e6034e1c1a4091@@Base+0x11c9>
   17dbc:	cmp    edi,0xdbcaa111
   17dc2:	jne    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17dc8:	cmp    BYTE PTR [rcx],0x2f
   17dcb:	mov    edi,0xb5a49e89
   17dd0:	mov    ebp,0xbb36f261
   17dd5:	jmp    17d0b <decrypt.e9e6034e1c1a4091@@Base+0x107b>
   17dda:	nop    WORD PTR [rax+rax*1+0x0]
   17de0:	cmp    edi,0xbe4b71eb
   17de6:	je     17e6e <decrypt.e9e6034e1c1a4091@@Base+0x11de>
   17dec:	cmp    edi,0xd1e3aa58
   17df2:	jne    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17df8:	mov    rdi,QWORD PTR [rsp+0x18]
   17dfd:	add    rdi,0x1
   17e01:	mov    QWORD PTR [rsp+0x20],rdi
   17e06:	mov    rdi,QWORD PTR [rsp+0x20]
   17e0b:	cmp    BYTE PTR [rdi],0x64
   17e0e:	mov    edi,0xb5a49e89
   17e13:	cmove  edi,r10d
   17e17:	xor    ebp,ebp
   17e19:	jmp    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17e1e:	mov    rdi,QWORD PTR [rsp+0x38]
   17e23:	add    rdi,0x1
   17e27:	mov    QWORD PTR [rsp+0x40],rdi
   17e2c:	mov    rdi,QWORD PTR [rsp+0x40]
   17e31:	cmp    BYTE PTR [rdi],0x65
   17e34:	mov    edi,0xb5a49e89
   17e39:	mov    ebp,0x915f334
   17e3e:	jmp    17d0b <decrypt.e9e6034e1c1a4091@@Base+0x107b>
   17e43:	mov    rdi,QWORD PTR [rsp]
   17e47:	cmp    BYTE PTR [rdi+0x1],0x2f
   17e4b:	sete   bpl
   17e4f:	mov    edi,0xb5a49e89
   17e54:	jmp    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17e59:	cmp    BYTE PTR [rsp+0x58],0x0
   17e5e:	mov    edi,0xb5a49e89
   17e63:	cmovne edi,r11d
   17e67:	xor    ebp,ebp
   17e69:	jmp    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17e6e:	mov    rdi,QWORD PTR [rsp+0x10]
   17e73:	add    rdi,0x1
   17e77:	mov    QWORD PTR [rsp],rdi
   17e7b:	mov    rdi,QWORD PTR [rsp]
   17e7f:	cmp    BYTE PTR [rdi],0x72
   17e82:	mov    edi,0xb5a49e89
   17e87:	cmove  edi,r9d
   17e8b:	xor    ebp,ebp
   17e8d:	jmp    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17e92:	cmp    edi,0xb5a49e89
   17e98:	jne    17d10 <decrypt.e9e6034e1c1a4091@@Base+0x1080>
   17e9e:	test   bpl,0x1
   17ea2:	mov    edi,0x7f876f5d
   17ea7:	jmp    18029 <decrypt.e9e6034e1c1a4091@@Base+0x1399>
   17eac:	nop    DWORD PTR [rax+0x0]
   17eb0:	cmp    edi,0x2c0cd81b
   17eb6:	je     18077 <decrypt.e9e6034e1c1a4091@@Base+0x13e7>
   17ebc:	cmp    edi,0x5ee03def
   17ec2:	je     17f0b <decrypt.e9e6034e1c1a4091@@Base+0x127b>
   17ec4:	cmp    edi,0x7f876f5d
   17eca:	jne    17cb0 <decrypt.e9e6034e1c1a4091@@Base+0x1020>
   17ed0:	test   rcx,rcx
   17ed3:	setne  BYTE PTR [rsp+0x18]
   17ed8:	mov    edi,0xd28c090e
   17edd:	jmp    17f40 <decrypt.e9e6034e1c1a4091@@Base+0x12b0>
   17edf:	mov    edi,0x2c0cd81b
   17ee4:	mov    sil,0x1
   17ee7:	jmp    17cb0 <decrypt.e9e6034e1c1a4091@@Base+0x1020>
   17eec:	cmp    BYTE PTR [rsp+0xa8],0x0
   17ef4:	mov    edi,0x1463428b
   17ef9:	mov    eax,0x5ee03def
   17efe:	cmovne edi,eax
   17f01:	mov    eax,0x584936f8
   17f06:	jmp    17cb0 <decrypt.e9e6034e1c1a4091@@Base+0x1020>
   17f0b:	mov    edi,0x2c0cd81b
   17f10:	xor    esi,esi
   17f12:	jmp    17cb0 <decrypt.e9e6034e1c1a4091@@Base+0x1020>
   17f17:	mov    rdi,QWORD PTR [rsp+0x10]
   17f1c:	add    rdi,0x1
   17f20:	mov    QWORD PTR [rsp],rdi
   17f24:	mov    rdi,QWORD PTR [rsp]
   17f28:	cmp    BYTE PTR [rdi],0x6d
   17f2b:	mov    edi,0x7de0032a
   17f30:	mov    ebp,0x2fd8e650
   17f35:	cmove  edi,ebp
   17f38:	xor    ebp,ebp
   17f3a:	nop    WORD PTR [rax+rax*1+0x0]
   17f40:	cmp    edi,0x19a21598
   17f46:	jle    17f70 <decrypt.e9e6034e1c1a4091@@Base+0x12e0>
   17f48:	cmp    edi,0x3816eccc
   17f4e:	jle    17fa0 <decrypt.e9e6034e1c1a4091@@Base+0x1310>
   17f50:	cmp    edi,0x3816eccd
   17f56:	je     17fc6 <decrypt.e9e6034e1c1a4091@@Base+0x1336>
   17f58:	cmp    edi,0x7de0032a
   17f5e:	jne    17f40 <decrypt.e9e6034e1c1a4091@@Base+0x12b0>
   17f60:	jmp    18020 <decrypt.e9e6034e1c1a4091@@Base+0x1390>
   17f65:	cs nop WORD PTR [rax+rax*1+0x0]
   17f6f:	nop
   17f70:	cmp    edi,0xd28c090e
   17f76:	je     17fe2 <decrypt.e9e6034e1c1a4091@@Base+0x1352>
   17f78:	cmp    edi,0xeac39f0c
   17f7e:	je     17f17 <decrypt.e9e6034e1c1a4091@@Base+0x1287>
   17f80:	cmp    edi,0xfc65e94e
   17f86:	jne    17f40 <decrypt.e9e6034e1c1a4091@@Base+0x12b0>
   17f88:	cmp    BYTE PTR [rcx],0x2f
   17f8b:	mov    edi,0x7de0032a
   17f90:	mov    ebp,0x3816eccd
   17f95:	jmp    17f35 <decrypt.e9e6034e1c1a4091@@Base+0x12a5>
   17f97:	nop    WORD PTR [rax+rax*1+0x0]
   17fa0:	cmp    edi,0x19a21599
   17fa6:	je     17ffb <decrypt.e9e6034e1c1a4091@@Base+0x136b>
   17fa8:	cmp    edi,0x2fd8e650
   17fae:	jne    17f40 <decrypt.e9e6034e1c1a4091@@Base+0x12b0>
   17fb0:	mov    rdi,QWORD PTR [rsp]
   17fb4:	cmp    BYTE PTR [rdi+0x1],0x2f
   17fb8:	sete   bpl
   17fbc:	mov    edi,0x7de0032a
   17fc1:	jmp    17f40 <decrypt.e9e6034e1c1a4091@@Base+0x12b0>
   17fc6:	mov    QWORD PTR [rsp+0x20],rdx
   17fcb:	mov    rdi,QWORD PTR [rsp+0x20]
   17fd0:	cmp    BYTE PTR [rdi],0x6f
   17fd3:	mov    edi,0x7de0032a
   17fd8:	mov    ebp,0x19a21599
   17fdd:	jmp    17f35 <decrypt.e9e6034e1c1a4091@@Base+0x12a5>
   17fe2:	cmp    BYTE PTR [rsp+0x18],0x0
   17fe7:	mov    edi,0x7de0032a
   17fec:	mov    ebp,0xfc65e94e
   17ff1:	cmovne edi,ebp
   17ff4:	xor    ebp,ebp
   17ff6:	jmp    17f40 <decrypt.e9e6034e1c1a4091@@Base+0x12b0>
   17ffb:	mov    rdi,QWORD PTR [rsp+0x20]
   18000:	add    rdi,0x1
   18004:	mov    QWORD PTR [rsp+0x10],rdi
   18009:	mov    rdi,QWORD PTR [rsp+0x10]
   1800e:	cmp    BYTE PTR [rdi],0x65
   18011:	mov    edi,0x7de0032a
   18016:	mov    ebp,0xeac39f0c
   1801b:	jmp    17f35 <decrypt.e9e6034e1c1a4091@@Base+0x12a5>
   18020:	test   bpl,0x1
   18024:	mov    edi,0xc1cab3ec
   18029:	mov    ebp,0x5ee03def
   1802e:	cmovne edi,ebp
   18031:	mov    ebp,0x9a4410e3
   18036:	jmp    17cb0 <decrypt.e9e6034e1c1a4091@@Base+0x1020>
   1803b:	cmp    ecx,0xf700aae1
   18041:	jne    18081 <decrypt.e9e6034e1c1a4091@@Base+0x13f1>
   18043:	mov    ecx,0x818a2ec
   18048:	mov    r8b,0x1
   1804b:	jmp    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   18050:	mov    ecx,0x818a2ec
   18055:	mov    r8d,esi
   18058:	jmp    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   1805d:	test   DWORD PTR [rsp+0x60],0x1
   18065:	mov    ecx,0xbbd1255f
   1806a:	mov    edx,0xdc8af94c
   1806f:	cmove  ecx,edx
   18072:	jmp    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   18077:	mov    ecx,0x89accd0f
   1807c:	jmp    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   18081:	cmp    ecx,0x818a2ec
   18087:	jne    17a40 <decrypt.e9e6034e1c1a4091@@Base+0xdb0>
   1808d:	test   r8b,0x1
   18091:	mov    eax,0xbb428fed
   18096:	mov    ecx,0x834be68e
   1809b:	cmovne eax,ecx
   1809e:	xor    ecx,ecx
   180a0:	mov    QWORD PTR [rsp+0xb8],rcx
   180a8:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   180ad:	mov    rax,QWORD PTR [rsp+0x160]
   180b5:	mov    rcx,QWORD PTR [rsp+0x168]
   180bd:	cmp    rcx,QWORD PTR [rax]
   180c0:	mov    eax,0x55ad307e
   180c5:	mov    ecx,0xec0d4348
   180ca:	cmove  eax,ecx
   180cd:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   180d2:	mov    rax,QWORD PTR [rsp+0x30]
   180d7:	add    rax,0x2
   180db:	mov    QWORD PTR [rsp+0x100],rax
   180e3:	mov    rax,QWORD PTR [rsp+0x100]
   180eb:	movzx  eax,WORD PTR [rax]
   180ee:	mov    WORD PTR [rsp+0x56],ax
   180f3:	cmp    WORD PTR [rsp+0x56],0x0
   180f9:	mov    eax,0x8678d48f
   180fe:	mov    ecx,0x48cd5db5
   18103:	cmove  eax,ecx
   18106:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1810b:	mov    eax,0x6b878f6e
   18110:	mov    DWORD PTR [rsp+0xd8],0x0
   1811b:	mov    ecx,DWORD PTR [rsp+0x48]
   1811f:	mov    DWORD PTR [rsp+0xdc],ecx
   18126:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   1812b:	add    DWORD PTR [rsp+0x68],0x1
   18130:	mov    eax,0xa2afc5c7
   18135:	mov    ecx,DWORD PTR [rsp+0x94]
   1813c:	mov    DWORD PTR [rsp+0x4c],ecx
   18140:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   18145:	mov    rax,QWORD PTR [rsp+0x30]
   1814a:	mov    rax,QWORD PTR [rax+0x20]
   1814e:	mov    QWORD PTR [rsp+0xf8],rax
   18156:	mov    r12,QWORD PTR [rsp+0x140]
   1815e:	mov    edx,0xe143949
   18163:	mov    rax,r12
   18166:	cs nop WORD PTR [rax+rax*1+0x0]
   18170:	cmp    edx,0x2b5ccae1
   18176:	jg     181b0 <decrypt.e9e6034e1c1a4091@@Base+0x1520>
   18178:	cmp    edx,0xc5af4d4c
   1817e:	je     18433 <decrypt.e9e6034e1c1a4091@@Base+0x17a3>
   18184:	cmp    edx,0xe8829946
   1818a:	je     181d3 <decrypt.e9e6034e1c1a4091@@Base+0x1543>
   1818c:	cmp    edx,0xe143949
   18192:	jne    18170 <decrypt.e9e6034e1c1a4091@@Base+0x14e0>
   18194:	mov    rdx,QWORD PTR [rax]
   18197:	mov    QWORD PTR [rsp],rdx
   1819b:	cmp    QWORD PTR [rsp],0x0
   181a0:	mov    edx,0x2b5ccae2
   181a5:	mov    esi,0xe8829946
   181aa:	cmove  edx,esi
   181ad:	jmp    18170 <decrypt.e9e6034e1c1a4091@@Base+0x14e0>
   181af:	nop
   181b0:	cmp    edx,0x2b5ccae2
   181b6:	je     181dc <decrypt.e9e6034e1c1a4091@@Base+0x154c>
   181b8:	cmp    edx,0x2ba4e3cc
   181be:	je     181f6 <decrypt.e9e6034e1c1a4091@@Base+0x1566>
   181c0:	cmp    edx,0x3c25a876
   181c6:	jne    18170 <decrypt.e9e6034e1c1a4091@@Base+0x14e0>
   181c8:	add    rax,0x10
   181cc:	mov    edx,0xe143949
   181d1:	jmp    18170 <decrypt.e9e6034e1c1a4091@@Base+0x14e0>
   181d3:	mov    edx,0xc5af4d4c
   181d8:	xor    ecx,ecx
   181da:	jmp    18170 <decrypt.e9e6034e1c1a4091@@Base+0x14e0>
   181dc:	mov    rdx,QWORD PTR [rsp]
   181e0:	cmp    rdx,0x17
   181e4:	mov    edx,0x3c25a876
   181e9:	mov    esi,0x2ba4e3cc
   181ee:	cmove  edx,esi
   181f1:	jmp    18170 <decrypt.e9e6034e1c1a4091@@Base+0x14e0>
   181f6:	mov    edx,0xc5af4d4c
   181fb:	mov    rcx,rax
   181fe:	jmp    18170 <decrypt.e9e6034e1c1a4091@@Base+0x14e0>
   18203:	mov    eax,0xdad93553
   18208:	mov    ecx,DWORD PTR [rsp+0x94]
   1820f:	mov    DWORD PTR [rsp+0xe0],ecx
   18216:	mov    ecx,DWORD PTR [rsp+0x74]
   1821a:	mov    DWORD PTR [rsp+0xe4],ecx
   18221:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   18226:	mov    eax,0x937b6c0
   1822b:	mov    DWORD PTR [rsp+0x70],0x0
   18233:	mov    ecx,DWORD PTR [rsp+0x90]
   1823a:	mov    DWORD PTR [rsp+0x6c],ecx
   1823e:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   18243:	mov    eax,0xf8459097
   18248:	mov    ecx,DWORD PTR [rsp+0x6c]
   1824c:	mov    DWORD PTR [rsp+0x94],ecx
   18253:	mov    ecx,DWORD PTR [rsp+0x70]
   18257:	mov    DWORD PTR [rsp+0x74],ecx
   1825b:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   18260:	mov    rax,QWORD PTR [rsp+0xb0]
   18268:	mov    ecx,DWORD PTR [rsp+0x68]
   1826c:	cmp    cx,WORD PTR [rax+0x18]
   18270:	mov    eax,0x362ee619
   18275:	mov    ecx,0xd6161e84
   1827a:	cmovb  eax,ecx
   1827d:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   18282:	mov    rax,QWORD PTR [rsp+0x30]
   18287:	mov    rcx,QWORD PTR [rsp+0x158]
   1828f:	mov    QWORD PTR [rax+0x18],rcx
   18293:	mov    rax,QWORD PTR [rsp+0x30]
   18298:	cmp    WORD PTR [rax],0x8
   1829c:	mov    eax,0xc44a1517
   182a1:	mov    ecx,0x8fb2a897
   182a6:	cmove  eax,ecx
   182a9:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   182ae:	lea    rax,[rsp+0x19c]
   182b6:	mov    QWORD PTR [rsp+0x118],rax
   182be:	mov    rax,QWORD PTR [rsp+0x118]
   182c6:	lea    rax,[rsp+0x1a8]
   182ce:	mov    QWORD PTR [rsp+0x120],rax
   182d6:	mov    rax,QWORD PTR [rsp+0x120]
   182de:	mov    rax,QWORD PTR [rsp+0xb0]
   182e6:	mov    rax,QWORD PTR [rax+0x10]
   182ea:	movzx  ecx,WORD PTR [rsp+0x68]
   182ef:	imul   rcx,rcx,0x38
   182f3:	mov    edx,DWORD PTR [rax+rcx*1]
   182f6:	mov    rsi,QWORD PTR [rsp+0x118]
   182fe:	mov    edi,DWORD PTR [rax+rcx*1+0xc]
   18302:	mov    DWORD PTR [rsi+0x8],edi
   18305:	mov    rdi,QWORD PTR [rax+rcx*1+0x4]
   1830a:	mov    QWORD PTR [rsi],rdi
   1830d:	mov    rsi,QWORD PTR [rax+rcx*1+0x10]
   18312:	mov    QWORD PTR [rsp+0x190],rsi
   1831a:	mov    rsi,QWORD PTR [rsp+0x120]
   18322:	movups xmm0,XMMWORD PTR [rax+rcx*1+0x18]
   18327:	movups xmm1,XMMWORD PTR [rax+rcx*1+0x28]
   1832c:	movups XMMWORD PTR [rsi+0x10],xmm1
   18330:	movups XMMWORD PTR [rsi],xmm0
   18333:	cmp    edx,0x2
   18336:	mov    eax,0xa0e09e64
   1833b:	mov    ecx,0xb386a23f
   18340:	cmove  eax,ecx
   18343:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   18348:	mov    rax,QWORD PTR [rsp+0x118]
   18350:	mov    rax,QWORD PTR [rsp+0x120]
   18358:	mov    eax,0xc842926
   1835d:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   18362:	mov    rax,QWORD PTR [rsp+0xb0]
   1836a:	mov    QWORD PTR [rsp+0xa0],rax
   18372:	mov    rax,QWORD PTR [rsp+0xa0]
   1837a:	mov    rcx,QWORD PTR [rcx+0x8]
   1837e:	add    rcx,QWORD PTR [rax]
   18381:	mov    QWORD PTR [rsp+0x170],rcx
   18389:	mov    edx,0xe143949
   1838e:	mov    rax,QWORD PTR [rsp+0x110]
   18396:	cs nop WORD PTR [rax+rax*1+0x0]
   183a0:	cmp    edx,0x2b5ccae1
   183a6:	jg     183e0 <decrypt.e9e6034e1c1a4091@@Base+0x1750>
   183a8:	cmp    edx,0xc5af4d4c
   183ae:	je     18997 <decrypt.e9e6034e1c1a4091@@Base+0x1d07>
   183b4:	cmp    edx,0xe8829946
   183ba:	je     18403 <decrypt.e9e6034e1c1a4091@@Base+0x1773>
   183bc:	cmp    edx,0xe143949
   183c2:	jne    183a0 <decrypt.e9e6034e1c1a4091@@Base+0x1710>
   183c4:	mov    rdx,QWORD PTR [rax]
   183c7:	mov    QWORD PTR [rsp],rdx
   183cb:	cmp    QWORD PTR [rsp],0x0
   183d0:	mov    edx,0x2b5ccae2
   183d5:	mov    esi,0xe8829946
   183da:	cmove  edx,esi
   183dd:	jmp    183a0 <decrypt.e9e6034e1c1a4091@@Base+0x1710>
   183df:	nop
   183e0:	cmp    edx,0x2b5ccae2
   183e6:	je     1840c <decrypt.e9e6034e1c1a4091@@Base+0x177c>
   183e8:	cmp    edx,0x2ba4e3cc
   183ee:	je     18426 <decrypt.e9e6034e1c1a4091@@Base+0x1796>
   183f0:	cmp    edx,0x3c25a876
   183f6:	jne    183a0 <decrypt.e9e6034e1c1a4091@@Base+0x1710>
   183f8:	add    rax,0x10
   183fc:	mov    edx,0xe143949
   18401:	jmp    183a0 <decrypt.e9e6034e1c1a4091@@Base+0x1710>
   18403:	mov    edx,0xc5af4d4c
   18408:	xor    ecx,ecx
   1840a:	jmp    183a0 <decrypt.e9e6034e1c1a4091@@Base+0x1710>
   1840c:	mov    rdx,QWORD PTR [rsp]
   18410:	cmp    rdx,0x5
   18414:	mov    edx,0x3c25a876
   18419:	mov    esi,0x2ba4e3cc
   1841e:	cmove  edx,esi
   18421:	jmp    183a0 <decrypt.e9e6034e1c1a4091@@Base+0x1710>
   18426:	mov    edx,0xc5af4d4c
   1842b:	mov    rcx,rax
   1842e:	jmp    183a0 <decrypt.e9e6034e1c1a4091@@Base+0x1710>
   18433:	mov    QWORD PTR [rsp+0x58],rcx
   18438:	cmp    QWORD PTR [rsp+0x58],0x0
   1843e:	sete   BYTE PTR [rsp+0xa8]
   18446:	mov    eax,0xdd902629
   1844b:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   1844d:	mov    eax,0x20837f3
   18452:	xor    ecx,ecx
   18454:	mov    QWORD PTR [rsp+0x80],rcx
   1845c:	nop    DWORD PTR [rax+0x0]
   18460:	cmp    eax,0x7615156
   18465:	jg     184b0 <decrypt.e9e6034e1c1a4091@@Base+0x1820>
   18467:	cmp    eax,0xf7e8679e
   1846c:	jg     185b0 <decrypt.e9e6034e1c1a4091@@Base+0x1920>
   18472:	cmp    eax,0xdf7a42ba
   18477:	jg     18613 <decrypt.e9e6034e1c1a4091@@Base+0x1983>
   1847d:	cmp    eax,0xc3f509b8
   18482:	je     18716 <decrypt.e9e6034e1c1a4091@@Base+0x1a86>
   18488:	cmp    eax,0xdd902629
   1848d:	jne    18960 <decrypt.e9e6034e1c1a4091@@Base+0x1cd0>
   18493:	cmp    BYTE PTR [rsp+0xa8],0x0
   1849b:	mov    eax,0x775d1ca
   184a0:	mov    ecx,0xec8160f8
   184a5:	cmovne eax,ecx
   184a8:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   184aa:	nop    WORD PTR [rax+rax*1+0x0]
   184b0:	cmp    eax,0x2ebe3656
   184b5:	jg     185e0 <decrypt.e9e6034e1c1a4091@@Base+0x1950>
   184bb:	cmp    eax,0xb26a436
   184c0:	jg     1863d <decrypt.e9e6034e1c1a4091@@Base+0x19ad>
   184c6:	cmp    eax,0x7615157
   184cb:	je     1872d <decrypt.e9e6034e1c1a4091@@Base+0x1a9d>
   184d1:	cmp    eax,0x775d1ca
   184d6:	jne    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   184d8:	mov    rax,QWORD PTR [rsp+0xb0]
   184e0:	mov    QWORD PTR [rsp+0x60],rax
   184e5:	mov    rax,QWORD PTR [rsp+0x60]
   184ea:	mov    rax,QWORD PTR [rax]
   184ed:	mov    rcx,QWORD PTR [rsp+0x58]
   184f2:	add    rax,QWORD PTR [rcx+0x8]
   184f6:	mov    QWORD PTR [rsp+0x78],rax
   184fb:	mov    edx,0xe143949
   18500:	mov    rax,r12
   18503:	cs nop WORD PTR [rax+rax*1+0x0]
   1850d:	nop    DWORD PTR [rax]
   18510:	cmp    edx,0x2b5ccae1
   18516:	jg     18550 <decrypt.e9e6034e1c1a4091@@Base+0x18c0>
   18518:	cmp    edx,0xc5af4d4c
   1851e:	je     1874d <decrypt.e9e6034e1c1a4091@@Base+0x1abd>
   18524:	cmp    edx,0xe8829946
   1852a:	je     18573 <decrypt.e9e6034e1c1a4091@@Base+0x18e3>
   1852c:	cmp    edx,0xe143949
   18532:	jne    18510 <decrypt.e9e6034e1c1a4091@@Base+0x1880>
   18534:	mov    rdx,QWORD PTR [rax]
   18537:	mov    QWORD PTR [rsp],rdx
   1853b:	cmp    QWORD PTR [rsp],0x0
   18540:	mov    edx,0x2b5ccae2
   18545:	mov    esi,0xe8829946
   1854a:	cmove  edx,esi
   1854d:	jmp    18510 <decrypt.e9e6034e1c1a4091@@Base+0x1880>
   1854f:	nop
   18550:	cmp    edx,0x2b5ccae2
   18556:	je     1857c <decrypt.e9e6034e1c1a4091@@Base+0x18ec>
   18558:	cmp    edx,0x2ba4e3cc
   1855e:	je     18596 <decrypt.e9e6034e1c1a4091@@Base+0x1906>
   18560:	cmp    edx,0x3c25a876
   18566:	jne    18510 <decrypt.e9e6034e1c1a4091@@Base+0x1880>
   18568:	add    rax,0x10
   1856c:	mov    edx,0xe143949
   18571:	jmp    18510 <decrypt.e9e6034e1c1a4091@@Base+0x1880>
   18573:	mov    edx,0xc5af4d4c
   18578:	xor    ecx,ecx
   1857a:	jmp    18510 <decrypt.e9e6034e1c1a4091@@Base+0x1880>
   1857c:	mov    rdx,QWORD PTR [rsp]
   18580:	cmp    rdx,0x6
   18584:	mov    edx,0x3c25a876
   18589:	mov    esi,0x2ba4e3cc
   1858e:	cmove  edx,esi
   18591:	jmp    18510 <decrypt.e9e6034e1c1a4091@@Base+0x1880>
   18596:	mov    edx,0xc5af4d4c
   1859b:	mov    rcx,rax
   1859e:	jmp    18510 <decrypt.e9e6034e1c1a4091@@Base+0x1880>
   185a3:	cs nop WORD PTR [rax+rax*1+0x0]
   185ad:	nop    DWORD PTR [rax]
   185b0:	cmp    eax,0xfce1b2c2
   185b5:	jg     186c1 <decrypt.e9e6034e1c1a4091@@Base+0x1a31>
   185bb:	cmp    eax,0xf7e8679f
   185c0:	je     18803 <decrypt.e9e6034e1c1a4091@@Base+0x1b73>
   185c6:	cmp    eax,0xfa0d0761
   185cb:	jne    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   185d1:	mov    eax,0x39e5586d
   185d6:	xor    ebx,ebx
   185d8:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   185dd:	nop    DWORD PTR [rax]
   185e0:	cmp    eax,0x4992b365
   185e5:	jg     186e9 <decrypt.e9e6034e1c1a4091@@Base+0x1a59>
   185eb:	cmp    eax,0x2ebe3657
   185f0:	je     18814 <decrypt.e9e6034e1c1a4091@@Base+0x1b84>
   185f6:	cmp    eax,0x39e5586d
   185fb:	jne    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   18601:	mov    eax,0xd4b159e7
   18606:	mov    QWORD PTR [rsp+0xb8],rbx
   1860e:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   18613:	cmp    eax,0xdf7a42bb
   18618:	je     1883d <decrypt.e9e6034e1c1a4091@@Base+0x1bad>
   1861e:	cmp    eax,0xec8160f8
   18623:	jne    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   18629:	mov    eax,0xd4b159e7
   1862e:	xor    ecx,ecx
   18630:	mov    QWORD PTR [rsp+0xb8],rcx
   18638:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   1863d:	cmp    eax,0xb26a437
   18642:	je     1884d <decrypt.e9e6034e1c1a4091@@Base+0x1bbd>
   18648:	cmp    eax,0x17e240a2
   1864d:	jne    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   18653:	lea    rax,[r15+r15*2]
   18657:	shl    rax,0x3
   1865b:	add    rax,QWORD PTR [rsp+0x78]
   18660:	mov    QWORD PTR [rsp+0x10],rax
   18665:	mov    rax,QWORD PTR [rsp+0x10]
   1866a:	mov    eax,DWORD PTR [rax+0xc]
   1866d:	mov    rcx,QWORD PTR [rsp+0x38]
   18672:	lea    rax,[rax+rax*2]
   18676:	mov    QWORD PTR [rsp+0xc0],rdi
   1867e:	mov    edi,DWORD PTR [rcx+rax*8]
   18681:	add    rdi,QWORD PTR [rsp+0x40]
   18686:	mov    rsi,QWORD PTR [rsp+0xf8]
   1868e:	call   1c300 <strcmp@plt>
   18693:	mov    rdi,QWORD PTR [rsp+0xc0]
   1869b:	mov    r11d,0xdbcaa111
   186a1:	mov    r10d,0x7c110c73
   186a7:	mov    r9d,0x8efcf980
   186ad:	test   eax,eax
   186af:	mov    eax,0xdf7a42bb
   186b4:	mov    ecx,0x7615157
   186b9:	cmove  eax,ecx
   186bc:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   186c1:	cmp    eax,0xfce1b2c3
   186c6:	je     1844d <decrypt.e9e6034e1c1a4091@@Base+0x17bd>
   186cc:	cmp    eax,0x20837f3
   186d1:	jne    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   186d7:	mov    eax,0x39e5586d
   186dc:	mov    rbx,QWORD PTR [rsp+0x80]
   186e4:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   186e9:	cmp    eax,0x4992b366
   186ee:	je     1886d <decrypt.e9e6034e1c1a4091@@Base+0x1bdd>
   186f4:	cmp    eax,0x6f16bc9f
   186f9:	jne    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   186ff:	cmp    r15,QWORD PTR [rsp+0x20]
   18704:	mov    eax,0xc3f509b8
   18709:	mov    ecx,0x17e240a2
   1870e:	cmovb  eax,ecx
   18711:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   18716:	mov    eax,0x4992b366
   1871b:	mov    ebp,0x2
   18720:	mov    QWORD PTR [rsp+0x98],r13
   18728:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   1872d:	mov    rax,QWORD PTR [rsp+0x60]
   18732:	mov    rdi,QWORD PTR [rax]
   18735:	mov    rax,QWORD PTR [rsp+0x10]
   1873a:	add    rdi,QWORD PTR [rax]
   1873d:	mov    eax,0xb26a437
   18742:	mov    r14d,0x1
   18748:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   1874d:	mov    rax,QWORD PTR [rsp+0x60]
   18752:	mov    rcx,QWORD PTR [rcx+0x8]
   18756:	add    rcx,QWORD PTR [rax]
   18759:	mov    QWORD PTR [rsp+0x38],rcx
   1875e:	mov    edx,0xe143949
   18763:	mov    rax,r12
   18766:	cs nop WORD PTR [rax+rax*1+0x0]
   18770:	cmp    edx,0x2b5ccae1
   18776:	jg     187b0 <decrypt.e9e6034e1c1a4091@@Base+0x1b20>
   18778:	cmp    edx,0xc5af4d4c
   1877e:	je     18892 <decrypt.e9e6034e1c1a4091@@Base+0x1c02>
   18784:	cmp    edx,0xe8829946
   1878a:	je     187d3 <decrypt.e9e6034e1c1a4091@@Base+0x1b43>
   1878c:	cmp    edx,0xe143949
   18792:	jne    18770 <decrypt.e9e6034e1c1a4091@@Base+0x1ae0>
   18794:	mov    rdx,QWORD PTR [rax]
   18797:	mov    QWORD PTR [rsp],rdx
   1879b:	cmp    QWORD PTR [rsp],0x0
   187a0:	mov    edx,0x2b5ccae2
   187a5:	mov    esi,0xe8829946
   187aa:	cmove  edx,esi
   187ad:	jmp    18770 <decrypt.e9e6034e1c1a4091@@Base+0x1ae0>
   187af:	nop
   187b0:	cmp    edx,0x2b5ccae2
   187b6:	je     187dc <decrypt.e9e6034e1c1a4091@@Base+0x1b4c>
   187b8:	cmp    edx,0x2ba4e3cc
   187be:	je     187f6 <decrypt.e9e6034e1c1a4091@@Base+0x1b66>
   187c0:	cmp    edx,0x3c25a876
   187c6:	jne    18770 <decrypt.e9e6034e1c1a4091@@Base+0x1ae0>
   187c8:	add    rax,0x10
   187cc:	mov    edx,0xe143949
   187d1:	jmp    18770 <decrypt.e9e6034e1c1a4091@@Base+0x1ae0>
   187d3:	mov    edx,0xc5af4d4c
   187d8:	xor    ecx,ecx
   187da:	jmp    18770 <decrypt.e9e6034e1c1a4091@@Base+0x1ae0>
   187dc:	mov    rdx,QWORD PTR [rsp]
   187e0:	cmp    rdx,0x5
   187e4:	mov    edx,0x3c25a876
   187e9:	mov    esi,0x2ba4e3cc
   187ee:	cmove  edx,esi
   187f1:	jmp    18770 <decrypt.e9e6034e1c1a4091@@Base+0x1ae0>
   187f6:	mov    edx,0xc5af4d4c
   187fb:	mov    rcx,rax
   187fe:	jmp    18770 <decrypt.e9e6034e1c1a4091@@Base+0x1ae0>
   18803:	add    r15,0x1
   18807:	mov    eax,0x6f16bc9f
   1880c:	mov    r13,rdi
   1880f:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   18814:	mov    rcx,QWORD PTR [rsp+0x18]
   18819:	movabs rax,0xaaaaaaaaaaaaaaab
   18823:	mul    QWORD PTR [rcx+0x8]
   18827:	shr    rdx,0x4
   1882b:	mov    QWORD PTR [rsp+0x20],rdx
   18830:	mov    eax,0x6f16bc9f
   18835:	xor    r15d,r15d
   18838:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   1883d:	mov    eax,0xb26a437
   18842:	xor    r14d,r14d
   18845:	mov    rdi,r13
   18848:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   1884d:	test   r14d,r14d
   18850:	mov    eax,0x4992b366
   18855:	mov    ecx,0xf7e8679f
   1885a:	cmove  eax,ecx
   1885d:	mov    QWORD PTR [rsp+0x98],rdi
   18865:	mov    ebp,r14d
   18868:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   1886d:	cmp    ebp,0x2
   18870:	mov    eax,0x20837f3
   18875:	mov    ecx,0xfce1b2c3
   1887a:	cmove  eax,ecx
   1887d:	mov    rcx,QWORD PTR [rsp+0x98]
   18885:	mov    QWORD PTR [rsp+0x80],rcx
   1888d:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   18892:	mov    rax,QWORD PTR [rsp+0x60]
   18897:	mov    rcx,QWORD PTR [rcx+0x8]
   1889b:	add    rcx,QWORD PTR [rax]
   1889e:	mov    QWORD PTR [rsp+0x40],rcx
   188a3:	mov    edx,0xe143949
   188a8:	mov    rax,r12
   188ab:	nop    DWORD PTR [rax+rax*1+0x0]
   188b0:	cmp    edx,0x2b5ccae1
   188b6:	jg     188f0 <decrypt.e9e6034e1c1a4091@@Base+0x1c60>
   188b8:	cmp    edx,0xc5af4d4c
   188be:	je     18943 <decrypt.e9e6034e1c1a4091@@Base+0x1cb3>
   188c4:	cmp    edx,0xe8829946
   188ca:	je     18913 <decrypt.e9e6034e1c1a4091@@Base+0x1c83>
   188cc:	cmp    edx,0xe143949
   188d2:	jne    188b0 <decrypt.e9e6034e1c1a4091@@Base+0x1c20>
   188d4:	mov    rdx,QWORD PTR [rax]
   188d7:	mov    QWORD PTR [rsp],rdx
   188db:	cmp    QWORD PTR [rsp],0x0
   188e0:	mov    edx,0x2b5ccae2
   188e5:	mov    esi,0xe8829946
   188ea:	cmove  edx,esi
   188ed:	jmp    188b0 <decrypt.e9e6034e1c1a4091@@Base+0x1c20>
   188ef:	nop
   188f0:	cmp    edx,0x2b5ccae2
   188f6:	je     1891c <decrypt.e9e6034e1c1a4091@@Base+0x1c8c>
   188f8:	cmp    edx,0x2ba4e3cc
   188fe:	je     18936 <decrypt.e9e6034e1c1a4091@@Base+0x1ca6>
   18900:	cmp    edx,0x3c25a876
   18906:	jne    188b0 <decrypt.e9e6034e1c1a4091@@Base+0x1c20>
   18908:	add    rax,0x10
   1890c:	mov    edx,0xe143949
   18911:	jmp    188b0 <decrypt.e9e6034e1c1a4091@@Base+0x1c20>
   18913:	mov    edx,0xc5af4d4c
   18918:	xor    ecx,ecx
   1891a:	jmp    188b0 <decrypt.e9e6034e1c1a4091@@Base+0x1c20>
   1891c:	mov    rdx,QWORD PTR [rsp]
   18920:	cmp    rdx,0x2
   18924:	mov    edx,0x3c25a876
   18929:	mov    esi,0x2ba4e3cc
   1892e:	cmove  edx,esi
   18931:	jmp    188b0 <decrypt.e9e6034e1c1a4091@@Base+0x1c20>
   18936:	mov    edx,0xc5af4d4c
   1893b:	mov    rcx,rax
   1893e:	jmp    188b0 <decrypt.e9e6034e1c1a4091@@Base+0x1c20>
   18943:	mov    QWORD PTR [rsp+0x18],rcx
   18948:	cmp    QWORD PTR [rsp+0x18],0x0
   1894e:	mov    eax,0x2ebe3657
   18953:	mov    ecx,0xfa0d0761
   18958:	cmove  eax,ecx
   1895b:	jmp    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   18960:	cmp    eax,0xd4b159e7
   18965:	jne    18460 <decrypt.e9e6034e1c1a4091@@Base+0x17d0>
   1896b:	mov    eax,0xbb428fed
   18970:	mov    r12d,0x4bcdc3c2
   18976:	mov    r14d,0xe9ae3761
   1897c:	mov    r15d,0xdd981d8c
   18982:	mov    r13d,0x219220a7
   18988:	mov    ebx,0xf3c8b85f
   1898d:	mov    ebp,0x9a4410e3
   18992:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   18997:	mov    rax,QWORD PTR [rsp+0xa0]
   1899f:	mov    rcx,QWORD PTR [rcx+0x8]
   189a3:	add    rcx,QWORD PTR [rax]
   189a6:	mov    QWORD PTR [rsp+0x178],rcx
   189ae:	mov    edx,0xe143949
   189b3:	mov    rax,QWORD PTR [rsp+0x110]
   189bb:	nop    DWORD PTR [rax+rax*1+0x0]
   189c0:	cmp    edx,0x2b5ccae1
   189c6:	jg     18a00 <decrypt.e9e6034e1c1a4091@@Base+0x1d70>
   189c8:	cmp    edx,0xc5af4d4c
   189ce:	je     18a56 <decrypt.e9e6034e1c1a4091@@Base+0x1dc6>
   189d4:	cmp    edx,0xe8829946
   189da:	je     18a23 <decrypt.e9e6034e1c1a4091@@Base+0x1d93>
   189dc:	cmp    edx,0xe143949
   189e2:	jne    189c0 <decrypt.e9e6034e1c1a4091@@Base+0x1d30>
   189e4:	mov    rdx,QWORD PTR [rax]
   189e7:	mov    QWORD PTR [rsp],rdx
   189eb:	cmp    QWORD PTR [rsp],0x0
   189f0:	mov    edx,0x2b5ccae2
   189f5:	mov    esi,0xe8829946
   189fa:	cmove  edx,esi
   189fd:	jmp    189c0 <decrypt.e9e6034e1c1a4091@@Base+0x1d30>
   189ff:	nop
   18a00:	cmp    edx,0x2b5ccae2
   18a06:	je     18a2c <decrypt.e9e6034e1c1a4091@@Base+0x1d9c>
   18a08:	cmp    edx,0x2ba4e3cc
   18a0e:	je     18a49 <decrypt.e9e6034e1c1a4091@@Base+0x1db9>
   18a10:	cmp    edx,0x3c25a876
   18a16:	jne    189c0 <decrypt.e9e6034e1c1a4091@@Base+0x1d30>
   18a18:	add    rax,0x10
   18a1c:	mov    edx,0xe143949
   18a21:	jmp    189c0 <decrypt.e9e6034e1c1a4091@@Base+0x1d30>
   18a23:	mov    edx,0xc5af4d4c
   18a28:	xor    ecx,ecx
   18a2a:	jmp    189c0 <decrypt.e9e6034e1c1a4091@@Base+0x1d30>
   18a2c:	mov    rdx,QWORD PTR [rsp]
   18a30:	cmp    rdx,0x6ffffef5
   18a37:	mov    edx,0x3c25a876
   18a3c:	mov    esi,0x2ba4e3cc
   18a41:	cmove  edx,esi
   18a44:	jmp    189c0 <decrypt.e9e6034e1c1a4091@@Base+0x1d30>
   18a49:	mov    edx,0xc5af4d4c
   18a4e:	mov    rcx,rax
   18a51:	jmp    189c0 <decrypt.e9e6034e1c1a4091@@Base+0x1d30>
   18a56:	mov    QWORD PTR [rsp+0x108],rcx
   18a5e:	cmp    QWORD PTR [rsp+0x108],0x0
   18a67:	setne  BYTE PTR [rsp+0x2f]
   18a6c:	mov    eax,0x7217a3f
   18a71:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18a73:	cmp    eax,0x7340c9ed
   18a78:	je     18ff5 <decrypt.e9e6034e1c1a4091@@Base+0x2365>
   18a7e:	cmp    eax,0x796e4eb7
   18a83:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18a85:	mov    eax,0x31c4f149
   18a8a:	xor    ecx,ecx
   18a8c:	mov    QWORD PTR [rsp+0x98],rcx
   18a94:	cs nop WORD PTR [rax+rax*1+0x0]
   18a9e:	xchg   ax,ax
   18aa0:	cmp    eax,0x2f37764d
   18aa5:	jle    18b00 <decrypt.e9e6034e1c1a4091@@Base+0x1e70>
   18aa7:	cmp    eax,0x5888e3a3
   18aac:	jle    18b80 <decrypt.e9e6034e1c1a4091@@Base+0x1ef0>
   18ab2:	cmp    eax,0x7340c9ec
   18ab7:	jg     18c20 <decrypt.e9e6034e1c1a4091@@Base+0x1f90>
   18abd:	cmp    eax,0x67337456
   18ac2:	jg     18e84 <decrypt.e9e6034e1c1a4091@@Base+0x21f4>
   18ac8:	cmp    eax,0x5888e3a4
   18acd:	je     1901e <decrypt.e9e6034e1c1a4091@@Base+0x238e>
   18ad3:	cmp    eax,0x597f4ada
   18ad8:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18ada:	add    r14d,0x1
   18ade:	mov    rax,QWORD PTR [rsp+0x38]
   18ae3:	test   BYTE PTR [rax],0x1
   18ae6:	mov    eax,0x2f37764e
   18aeb:	mov    ecx,0x67337457
   18af0:	cmove  eax,ecx
   18af3:	mov    QWORD PTR [rsp+0x188],r15
   18afb:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18afd:	nop    DWORD PTR [rax]
   18b00:	cmp    eax,0x5281fd8
   18b05:	jg     18be0 <decrypt.e9e6034e1c1a4091@@Base+0x1f50>
   18b0b:	cmp    eax,0xdaa7bcd5
   18b10:	jg     18d15 <decrypt.e9e6034e1c1a4091@@Base+0x2085>
   18b16:	cmp    eax,0xa34fc1d1
   18b1b:	jg     18eae <decrypt.e9e6034e1c1a4091@@Base+0x221e>
   18b21:	cmp    eax,0x9ab90982
   18b26:	je     19032 <decrypt.e9e6034e1c1a4091@@Base+0x23a2>
   18b2c:	cmp    eax,0xa329390a
   18b31:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18b37:	mov    rax,QWORD PTR [rsp+0x10]
   18b3c:	mov    edi,DWORD PTR [rax]
   18b3e:	add    rdi,QWORD PTR [rsp+0x178]
   18b46:	mov    rsi,QWORD PTR [rsp+0x80]
   18b4e:	call   1c300 <strcmp@plt>
   18b53:	mov    r11d,0xdbcaa111
   18b59:	mov    r10d,0x7c110c73
   18b5f:	mov    r9d,0x8efcf980
   18b65:	test   eax,eax
   18b67:	mov    eax,0x3d7b2ae4
   18b6c:	mov    ecx,0x351bad3e
   18b71:	cmove  eax,ecx
   18b74:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18b79:	nop    DWORD PTR [rax+0x0]
   18b80:	cmp    eax,0x3d7b2ae3
   18b85:	jle    18d53 <decrypt.e9e6034e1c1a4091@@Base+0x20c3>
   18b8b:	cmp    eax,0x4ca2fb10
   18b90:	jg     18ee1 <decrypt.e9e6034e1c1a4091@@Base+0x2251>
   18b96:	cmp    eax,0x3d7b2ae4
   18b9b:	je     1905c <decrypt.e9e6034e1c1a4091@@Base+0x23cc>
   18ba1:	cmp    eax,0x4bccb81b
   18ba6:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18bac:	cmp    DWORD PTR [rsp+0xf0],0x0
   18bb4:	mov    eax,0x31c4f149
   18bb9:	mov    ecx,0x597f4ada
   18bbe:	cmove  eax,ecx
   18bc1:	mov    rcx,r15
   18bc4:	mov    QWORD PTR [rsp+0x98],r15
   18bcc:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18bd1:	cs nop WORD PTR [rax+rax*1+0x0]
   18bdb:	nop    DWORD PTR [rax+rax*1+0x0]
   18be0:	cmp    eax,0xd5707d3
   18be5:	jle    18d9d <decrypt.e9e6034e1c1a4091@@Base+0x210d>
   18beb:	cmp    eax,0x1fe2fa8e
   18bf0:	jg     18f0b <decrypt.e9e6034e1c1a4091@@Base+0x227b>
   18bf6:	cmp    eax,0xd5707d4
   18bfb:	je     19074 <decrypt.e9e6034e1c1a4091@@Base+0x23e4>
   18c01:	cmp    eax,0x1db83ae8
   18c06:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18c0c:	mov    eax,0xf32341dd
   18c11:	xor    ecx,ecx
   18c13:	mov    QWORD PTR [rsp+0xc0],rcx
   18c1b:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18c20:	cmp    eax,0x79a69cda
   18c25:	jle    18a73 <decrypt.e9e6034e1c1a4091@@Base+0x1de3>
   18c2b:	cmp    eax,0x79a69cdb
   18c30:	je     1908e <decrypt.e9e6034e1c1a4091@@Base+0x23fe>
   18c36:	cmp    eax,0x79f04768
   18c3b:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18c41:	mov    r8d,r14d
   18c44:	mov    r14,r12
   18c47:	mov    r12d,ebx
   18c4a:	mov    rax,QWORD PTR [rsp+0xa0]
   18c52:	mov    rax,QWORD PTR [rax]
   18c55:	mov    rcx,QWORD PTR [rsp+0x108]
   18c5d:	mov    rdi,QWORD PTR [rcx+0x8]
   18c61:	lea    rbx,[rdi+rax*1]
   18c65:	mov    ecx,DWORD PTR [rdi+rax*1]
   18c68:	mov    QWORD PTR [rsp+0xa8],rcx
   18c70:	mov    esi,DWORD PTR [rdi+rax*1+0x8]
   18c74:	mov    ecx,DWORD PTR [rdi+rax*1+0xc]
   18c78:	lea    rdx,[rdi+rax*1+0x10]
   18c7d:	lea    rbx,[rbx+rsi*8]
   18c81:	add    rbx,0x10
   18c85:	mov    QWORD PTR [rsp+0x58],rbx
   18c8a:	mov    rbx,QWORD PTR [rsp+0xa8]
   18c92:	shl    rbx,0x2
   18c96:	add    rbx,QWORD PTR [rsp+0x58]
   18c9b:	mov    eax,DWORD PTR [rdi+rax*1+0x4]
   18c9f:	shl    rax,0x2
   18ca3:	sub    rbx,rax
   18ca6:	mov    QWORD PTR [rsp+0x60],rbx
   18cab:	mov    ebp,0x1505
   18cb0:	mov    rdi,QWORD PTR [rsp+0x80]
   18cb8:	mov    ebx,0x165bfaa3
   18cbd:	nop    DWORD PTR [rax]
   18cc0:	cmp    ebx,0xe6c054d6
   18cc6:	je     18d00 <decrypt.e9e6034e1c1a4091@@Base+0x2070>
   18cc8:	cmp    ebx,0x34d582be
   18cce:	je     190a8 <decrypt.e9e6034e1c1a4091@@Base+0x2418>
   18cd4:	cmp    ebx,0x165bfaa3
   18cda:	jne    18cc0 <decrypt.e9e6034e1c1a4091@@Base+0x2030>
   18cdc:	movzx  ebx,BYTE PTR [rdi]
   18cdf:	mov    BYTE PTR [rsp],bl
   18ce2:	cmp    BYTE PTR [rsp],0x0
   18ce6:	mov    ebx,0xe6c054d6
   18ceb:	mov    eax,0x34d582be
   18cf0:	cmove  ebx,eax
   18cf3:	jmp    18cc0 <decrypt.e9e6034e1c1a4091@@Base+0x2030>
   18cf5:	cs nop WORD PTR [rax+rax*1+0x0]
   18cff:	nop
   18d00:	add    rdi,0x1
   18d04:	movzx  ebx,BYTE PTR [rsp]
   18d08:	mov    eax,ebp
   18d0a:	shl    eax,0x5
   18d0d:	add    eax,ebp
   18d0f:	add    eax,ebx
   18d11:	mov    ebp,eax
   18d13:	jmp    18cb8 <decrypt.e9e6034e1c1a4091@@Base+0x2028>
   18d15:	cmp    eax,0xf32341dc
   18d1a:	jg     18fc0 <decrypt.e9e6034e1c1a4091@@Base+0x2330>
   18d20:	cmp    eax,0xdaa7bcd6
   18d25:	je     190f9 <decrypt.e9e6034e1c1a4091@@Base+0x2469>
   18d2b:	cmp    eax,0xedeea418
   18d30:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18d36:	mov    eax,0x4bccb81b
   18d3b:	mov    DWORD PTR [rsp+0xf0],0x0
   18d46:	mov    r15,QWORD PTR [rsp+0x188]
   18d4e:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18d53:	cmp    eax,0x2f37764e
   18d58:	je     18a85 <decrypt.e9e6034e1c1a4091@@Base+0x1df5>
   18d5e:	cmp    eax,0x31c4f149
   18d63:	je     1913b <decrypt.e9e6034e1c1a4091@@Base+0x24ab>
   18d69:	cmp    eax,0x351bad3e
   18d6e:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18d74:	mov    rax,QWORD PTR [rsp+0xa0]
   18d7c:	mov    r13,QWORD PTR [rax]
   18d7f:	mov    rax,QWORD PTR [rsp+0x10]
   18d84:	add    r13,QWORD PTR [rax+0x8]
   18d88:	mov    eax,0xf46c32ef
   18d8d:	mov    DWORD PTR [rsp+0xec],0x1
   18d98:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18d9d:	cmp    eax,0x5281fd9
   18da2:	je     19155 <decrypt.e9e6034e1c1a4091@@Base+0x24c5>
   18da8:	cmp    eax,0x7217a3f
   18dad:	je     1916f <decrypt.e9e6034e1c1a4091@@Base+0x24df>
   18db3:	cmp    eax,0x83b4ae3
   18db8:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18dbe:	mov    eax,ebx
   18dc0:	mov    QWORD PTR [rsp+0x20],rax
   18dc5:	mov    rax,QWORD PTR [rsp+0x170]
   18dcd:	mov    rcx,QWORD PTR [rsp+0x20]
   18dd2:	lea    rcx,[rcx+rcx*2]
   18dd6:	lea    rax,[rax+rcx*8]
   18dda:	mov    QWORD PTR [rsp+0x10],rax
   18ddf:	mov    rax,QWORD PTR [rsp+0x10]
   18de4:	movzx  ecx,BYTE PTR [rax+0x4]
   18de8:	shr    ecx,0x4
   18deb:	mov    DWORD PTR [rsp],ecx
   18dee:	mov    ecx,DWORD PTR [rsp]
   18df1:	cmp    ecx,0x1
   18df4:	sete   BYTE PTR [rsp+0xf]
   18df9:	mov    edx,0x61d8ab23
   18dfe:	xchg   ax,ax
   18e00:	cmp    edx,0x41fbe270
   18e06:	jle    18e40 <decrypt.e9e6034e1c1a4091@@Base+0x21b0>
   18e08:	cmp    edx,0x41fbe271
   18e0e:	je     18e69 <decrypt.e9e6034e1c1a4091@@Base+0x21d9>
   18e10:	cmp    edx,0x77e8396c
   18e16:	je     18e72 <decrypt.e9e6034e1c1a4091@@Base+0x21e2>
   18e18:	cmp    edx,0x61d8ab23
   18e1e:	jne    18e00 <decrypt.e9e6034e1c1a4091@@Base+0x2170>
   18e20:	cmp    BYTE PTR [rsp+0xf],0x0
   18e25:	mov    edx,0xd9ce5ee8
   18e2a:	mov    esi,0x77e8396c
   18e2f:	cmovne edx,esi
   18e32:	jmp    18e00 <decrypt.e9e6034e1c1a4091@@Base+0x2170>
   18e34:	cs nop WORD PTR [rax+rax*1+0x0]
   18e3e:	xchg   ax,ax
   18e40:	cmp    edx,0x9bdae320
   18e46:	je     19186 <decrypt.e9e6034e1c1a4091@@Base+0x24f6>
   18e4c:	cmp    edx,0xd9ce5ee8
   18e52:	jne    18e00 <decrypt.e9e6034e1c1a4091@@Base+0x2170>
   18e54:	mov    edx,DWORD PTR [rsp]
   18e57:	cmp    edx,0x2
   18e5a:	mov    edx,0x41fbe271
   18e5f:	mov    esi,0x77e8396c
   18e64:	cmove  edx,esi
   18e67:	jmp    18e00 <decrypt.e9e6034e1c1a4091@@Base+0x2170>
   18e69:	mov    edx,0x9bdae320
   18e6e:	xor    ecx,ecx
   18e70:	jmp    18e00 <decrypt.e9e6034e1c1a4091@@Base+0x2170>
   18e72:	cmp    WORD PTR [rax+0x6],0x0
   18e77:	setne  cl
   18e7a:	mov    edx,0x9bdae320
   18e7f:	jmp    18e00 <decrypt.e9e6034e1c1a4091@@Base+0x2170>
   18e84:	cmp    eax,0x67337457
   18e89:	je     1919b <decrypt.e9e6034e1c1a4091@@Base+0x250b>
   18e8f:	cmp    eax,0x6ac6d96b
   18e94:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18e9a:	mov    eax,0x79a69cdb
   18e9f:	xor    ecx,ecx
   18ea1:	mov    QWORD PTR [rsp+0x128],rcx
   18ea9:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18eae:	cmp    eax,0xa34fc1d2
   18eb3:	je     191e1 <decrypt.e9e6034e1c1a4091@@Base+0x2551>
   18eb9:	cmp    eax,0xcbc90c69
   18ebe:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18ec4:	mov    eax,0x9ab90982
   18ec9:	mov    DWORD PTR [rsp+0xf4],0x4
   18ed4:	mov    QWORD PTR [rsp+0x130],r12
   18edc:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18ee1:	cmp    eax,0x4ca2fb11
   18ee6:	je     19216 <decrypt.e9e6034e1c1a4091@@Base+0x2586>
   18eec:	cmp    eax,0x5677755a
   18ef1:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18ef7:	mov    eax,0xd5707d4
   18efc:	xor    ecx,ecx
   18efe:	mov    QWORD PTR [rsp+0xf8],rcx
   18f06:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18f0b:	cmp    eax,0x1fe2fa8f
   18f10:	je     192c4 <decrypt.e9e6034e1c1a4091@@Base+0x2634>
   18f16:	cmp    eax,0x28779045
   18f1b:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18f21:	mov    rax,QWORD PTR [rsp+0xa0]
   18f29:	mov    rax,QWORD PTR [rax]
   18f2c:	mov    rcx,QWORD PTR [rsp+0x40]
   18f31:	mov    rcx,QWORD PTR [rcx+0x8]
   18f35:	lea    rdx,[rcx+rax*1]
   18f39:	mov    esi,DWORD PTR [rcx+rax*1]
   18f3c:	add    rcx,rax
   18f3f:	add    rcx,0x8
   18f43:	lea    rax,[rdx+rsi*4]
   18f47:	add    rax,0x8
   18f4b:	mov    QWORD PTR [rsp+0x18],rax
   18f50:	xor    eax,eax
   18f52:	mov    rdx,QWORD PTR [rsp+0x80]
   18f5a:	mov    edi,0x7e3c7348
   18f5f:	nop
   18f60:	cmp    edi,0xed8c5d3b
   18f66:	je     19373 <decrypt.e9e6034e1c1a4091@@Base+0x26e3>
   18f6c:	cmp    edi,0x75a76fb8
   18f72:	je     18fa0 <decrypt.e9e6034e1c1a4091@@Base+0x2310>
   18f74:	cmp    edi,0x7e3c7348
   18f7a:	jne    18f60 <decrypt.e9e6034e1c1a4091@@Base+0x22d0>
   18f7c:	movzx  ebx,BYTE PTR [rdx]
   18f7f:	mov    BYTE PTR [rsp],bl
   18f82:	cmp    BYTE PTR [rsp],0x0
   18f86:	mov    edi,0x75a76fb8
   18f8b:	mov    ebx,0xed8c5d3b
   18f90:	cmove  edi,ebx
   18f93:	jmp    18f60 <decrypt.e9e6034e1c1a4091@@Base+0x22d0>
   18f95:	cs nop WORD PTR [rax+rax*1+0x0]
   18f9f:	nop
   18fa0:	shl    eax,0x4
   18fa3:	add    rdx,0x1
   18fa7:	movzx  edi,BYTE PTR [rsp]
   18fab:	add    edi,eax
   18fad:	mov    eax,edi
   18faf:	and    eax,0xfffffff
   18fb4:	shr    edi,0x18
   18fb7:	and    edi,0xfffffff0
   18fba:	xor    edi,eax
   18fbc:	mov    eax,edi
   18fbe:	jmp    18f5a <decrypt.e9e6034e1c1a4091@@Base+0x22ca>
   18fc0:	cmp    eax,0xf46c32ef
   18fc5:	jne    193b6 <decrypt.e9e6034e1c1a4091@@Base+0x2726>
   18fcb:	mov    edx,DWORD PTR [rsp+0xec]
   18fd2:	test   edx,edx
   18fd4:	mov    eax,0x9ab90982
   18fd9:	mov    ecx,0x5281fd9
   18fde:	cmove  eax,ecx
   18fe1:	mov    QWORD PTR [rsp+0x130],r13
   18fe9:	mov    DWORD PTR [rsp+0xf4],edx
   18ff0:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   18ff5:	mov    rax,QWORD PTR [rsp+0xa0]
   18ffd:	mov    r15,QWORD PTR [rax]
   19000:	mov    rax,QWORD PTR [rsp+0x78]
   19005:	add    r15,QWORD PTR [rax+0x8]
   19009:	mov    eax,0x4bccb81b
   1900e:	mov    DWORD PTR [rsp+0xf0],0x1
   19019:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   1901e:	test   ebx,ebx
   19020:	mov    eax,0x83b4ae3
   19025:	mov    ecx,0xcbc90c69
   1902a:	cmove  eax,ecx
   1902d:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   19032:	cmp    DWORD PTR [rsp+0xf4],0x4
   1903a:	mov    eax,0xd5707d4
   1903f:	mov    ecx,0x5677755a
   19044:	cmove  eax,ecx
   19047:	mov    rcx,QWORD PTR [rsp+0x130]
   1904f:	mov    QWORD PTR [rsp+0xf8],rcx
   19057:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   1905c:	mov    eax,0xf46c32ef
   19061:	mov    DWORD PTR [rsp+0xec],0x0
   1906c:	mov    r13,r12
   1906f:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   19074:	mov    eax,0xf32341dd
   19079:	mov    rcx,QWORD PTR [rsp+0xf8]
   19081:	mov    QWORD PTR [rsp+0xc0],rcx
   19089:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   1908e:	mov    eax,0xf32341dd
   19093:	mov    rcx,QWORD PTR [rsp+0x128]
   1909b:	mov    QWORD PTR [rsp+0xc0],rcx
   190a3:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   190a8:	mov    DWORD PTR [rsp+0x50],ebp
   190ac:	mov    eax,DWORD PTR [rsp+0x50]
   190b0:	shr    rax,cl
   190b3:	mov    ecx,DWORD PTR [rsp+0x50]
   190b7:	shr    rcx,0x6
   190bb:	add    esi,0xffffffff
   190be:	and    ecx,esi
   190c0:	mov    rdx,QWORD PTR [rdx+rcx*8]
   190c4:	mov    ecx,DWORD PTR [rsp+0x50]
   190c8:	mov    rsi,rdx
   190cb:	shr    rsi,cl
   190ce:	mov    ecx,eax
   190d0:	shr    rdx,cl
   190d3:	and    esi,edx
   190d5:	test   sil,0x1
   190d9:	mov    eax,0xa34fc1d2
   190de:	mov    ecx,0x6ac6d96b
   190e3:	cmove  eax,ecx
   190e6:	mov    ebp,0x9a4410e3
   190eb:	mov    ebx,r12d
   190ee:	mov    r12,r14
   190f1:	mov    r14d,r8d
   190f4:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   190f9:	mov    rax,QWORD PTR [rsp+0x78]
   190fe:	mov    edi,DWORD PTR [rax]
   19100:	add    rdi,QWORD PTR [rsp+0x178]
   19108:	mov    rsi,QWORD PTR [rsp+0x80]
   19110:	call   1c300 <strcmp@plt>
   19115:	mov    r11d,0xdbcaa111
   1911b:	mov    r10d,0x7c110c73
   19121:	mov    r9d,0x8efcf980
   19127:	test   eax,eax
   19129:	mov    eax,0xedeea418
   1912e:	mov    ecx,0x7340c9ed
   19133:	cmove  eax,ecx
   19136:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   1913b:	mov    eax,0x79a69cdb
   19140:	mov    rcx,QWORD PTR [rsp+0x98]
   19148:	mov    QWORD PTR [rsp+0x128],rcx
   19150:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   19155:	mov    rax,QWORD PTR [rsp+0x18]
   1915a:	mov    rcx,QWORD PTR [rsp+0x20]
   1915f:	mov    ebx,DWORD PTR [rax+rcx*4]
   19162:	mov    eax,0x5888e3a4
   19167:	mov    r12,r13
   1916a:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   1916f:	cmp    BYTE PTR [rsp+0x2f],0x0
   19174:	mov    eax,0x1fe2fa8f
   19179:	mov    ecx,0x79f04768
   1917e:	cmovne eax,ecx
   19181:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   19186:	test   cl,0x1
   19189:	mov    eax,0x3d7b2ae4
   1918e:	mov    ecx,0xa329390a
   19193:	cmovne eax,ecx
   19196:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   1919b:	mov    eax,r14d
   1919e:	lea    rcx,[rax+rax*2]
   191a2:	shl    rcx,0x3
   191a6:	add    rcx,QWORD PTR [rsp+0x170]
   191ae:	mov    QWORD PTR [rsp+0x78],rcx
   191b3:	shl    rax,0x2
   191b7:	add    rax,QWORD PTR [rsp+0x60]
   191bc:	mov    QWORD PTR [rsp+0x38],rax
   191c1:	mov    rax,QWORD PTR [rsp+0x38]
   191c6:	mov    eax,DWORD PTR [rax]
   191c8:	xor    eax,DWORD PTR [rsp+0x50]
   191cc:	cmp    eax,0x2
   191cf:	mov    eax,0xedeea418
   191d4:	mov    ecx,0x4ca2fb11
   191d9:	cmovb  eax,ecx
   191dc:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   191e1:	mov    eax,DWORD PTR [rsp+0x50]
   191e5:	mov    rcx,QWORD PTR [rsp+0xa8]
   191ed:	cmp    rax,rcx
   191f0:	jb     191f8 <decrypt.e9e6034e1c1a4091@@Base+0x2568>
   191f2:	xor    edx,edx
   191f4:	div    ecx
   191f6:	mov    eax,edx
   191f8:	mov    rcx,QWORD PTR [rsp+0x58]
   191fd:	mov    r14d,DWORD PTR [rcx+rax*4]
   19201:	test   r14d,r14d
   19204:	mov    eax,0x67337457
   19209:	mov    ecx,0x796e4eb7
   1920e:	cmove  eax,ecx
   19211:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   19216:	mov    rax,QWORD PTR [rsp+0x78]
   1921b:	movzx  ecx,BYTE PTR [rax+0x4]
   1921f:	shr    ecx,0x4
   19222:	mov    DWORD PTR [rsp],ecx
   19225:	mov    ecx,DWORD PTR [rsp]
   19228:	cmp    ecx,0x1
   1922b:	sete   BYTE PTR [rsp+0xf]
   19230:	mov    edx,0x61d8ab23
   19235:	cs nop WORD PTR [rax+rax*1+0x0]
   1923f:	nop
   19240:	cmp    edx,0x41fbe270
   19246:	jle    19280 <decrypt.e9e6034e1c1a4091@@Base+0x25f0>
   19248:	cmp    edx,0x41fbe271
   1924e:	je     192a9 <decrypt.e9e6034e1c1a4091@@Base+0x2619>
   19250:	cmp    edx,0x77e8396c
   19256:	je     192b2 <decrypt.e9e6034e1c1a4091@@Base+0x2622>
   19258:	cmp    edx,0x61d8ab23
   1925e:	jne    19240 <decrypt.e9e6034e1c1a4091@@Base+0x25b0>
   19260:	cmp    BYTE PTR [rsp+0xf],0x0
   19265:	mov    edx,0xd9ce5ee8
   1926a:	mov    esi,0x77e8396c
   1926f:	cmovne edx,esi
   19272:	jmp    19240 <decrypt.e9e6034e1c1a4091@@Base+0x25b0>
   19274:	cs nop WORD PTR [rax+rax*1+0x0]
   1927e:	xchg   ax,ax
   19280:	cmp    edx,0x9bdae320
   19286:	je     19384 <decrypt.e9e6034e1c1a4091@@Base+0x26f4>
   1928c:	cmp    edx,0xd9ce5ee8
   19292:	jne    19240 <decrypt.e9e6034e1c1a4091@@Base+0x25b0>
   19294:	mov    edx,DWORD PTR [rsp]
   19297:	cmp    edx,0x2
   1929a:	mov    edx,0x41fbe271
   1929f:	mov    esi,0x77e8396c
   192a4:	cmove  edx,esi
   192a7:	jmp    19240 <decrypt.e9e6034e1c1a4091@@Base+0x25b0>
   192a9:	mov    edx,0x9bdae320
   192ae:	xor    ecx,ecx
   192b0:	jmp    19240 <decrypt.e9e6034e1c1a4091@@Base+0x25b0>
   192b2:	cmp    WORD PTR [rax+0x6],0x0
   192b7:	setne  cl
   192ba:	mov    edx,0x9bdae320
   192bf:	jmp    19240 <decrypt.e9e6034e1c1a4091@@Base+0x25b0>
   192c4:	mov    edx,0xe143949
   192c9:	mov    rax,QWORD PTR [rsp+0x110]
   192d1:	cs nop WORD PTR [rax+rax*1+0x0]
   192db:	nop    DWORD PTR [rax+rax*1+0x0]
   192e0:	cmp    edx,0x2b5ccae1
   192e6:	jg     19320 <decrypt.e9e6034e1c1a4091@@Base+0x2690>
   192e8:	cmp    edx,0xc5af4d4c
   192ee:	je     19399 <decrypt.e9e6034e1c1a4091@@Base+0x2709>
   192f4:	cmp    edx,0xe8829946
   192fa:	je     19343 <decrypt.e9e6034e1c1a4091@@Base+0x26b3>
   192fc:	cmp    edx,0xe143949
   19302:	jne    192e0 <decrypt.e9e6034e1c1a4091@@Base+0x2650>
   19304:	mov    rdx,QWORD PTR [rax]
   19307:	mov    QWORD PTR [rsp],rdx
   1930b:	cmp    QWORD PTR [rsp],0x0
   19310:	mov    edx,0x2b5ccae2
   19315:	mov    esi,0xe8829946
   1931a:	cmove  edx,esi
   1931d:	jmp    192e0 <decrypt.e9e6034e1c1a4091@@Base+0x2650>
   1931f:	nop
   19320:	cmp    edx,0x2b5ccae2
   19326:	je     1934c <decrypt.e9e6034e1c1a4091@@Base+0x26bc>
   19328:	cmp    edx,0x2ba4e3cc
   1932e:	je     19366 <decrypt.e9e6034e1c1a4091@@Base+0x26d6>
   19330:	cmp    edx,0x3c25a876
   19336:	jne    192e0 <decrypt.e9e6034e1c1a4091@@Base+0x2650>
   19338:	add    rax,0x10
   1933c:	mov    edx,0xe143949
   19341:	jmp    192e0 <decrypt.e9e6034e1c1a4091@@Base+0x2650>
   19343:	mov    edx,0xc5af4d4c
   19348:	xor    ecx,ecx
   1934a:	jmp    192e0 <decrypt.e9e6034e1c1a4091@@Base+0x2650>
   1934c:	mov    rdx,QWORD PTR [rsp]
   19350:	cmp    rdx,0x4
   19354:	mov    edx,0x3c25a876
   19359:	mov    esi,0x2ba4e3cc
   1935e:	cmove  edx,esi
   19361:	jmp    192e0 <decrypt.e9e6034e1c1a4091@@Base+0x2650>
   19366:	mov    edx,0xc5af4d4c
   1936b:	mov    rcx,rax
   1936e:	jmp    192e0 <decrypt.e9e6034e1c1a4091@@Base+0x2650>
   19373:	xor    edx,edx
   19375:	div    esi
   19377:	mov    ebx,DWORD PTR [rcx+rdx*4]
   1937a:	mov    eax,0x5888e3a4
   1937f:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   19384:	test   cl,0x1
   19387:	mov    eax,0xedeea418
   1938c:	mov    ecx,0xdaa7bcd6
   19391:	cmovne eax,ecx
   19394:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   19399:	mov    QWORD PTR [rsp+0x40],rcx
   1939e:	cmp    QWORD PTR [rsp+0x40],0x0
   193a4:	mov    eax,0x28779045
   193a9:	mov    ecx,0x1db83ae8
   193ae:	cmove  eax,ecx
   193b1:	jmp    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   193b6:	cmp    eax,0xf32341dd
   193bb:	jne    18aa0 <decrypt.e9e6034e1c1a4091@@Base+0x1e10>
   193c1:	mov    rax,QWORD PTR [rsp+0xc0]
   193c9:	mov    QWORD PTR [rsp+0x158],rax
   193d1:	cmp    QWORD PTR [rsp+0x158],0x0
   193da:	mov    eax,0x5703d75c
   193df:	mov    ecx,0xc44a1517
   193e4:	cmove  eax,ecx
   193e7:	mov    r14d,0xe9ae3761
   193ed:	mov    r15d,0xdd981d8c
   193f3:	mov    r13d,0x219220a7
   193f9:	mov    ebx,0xf3c8b85f
   193fe:	mov    r12d,0x4bcdc3c2
   19404:	jmp    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   19409:	cmp    eax,0xfbde233d
   1940e:	jne    17300 <decrypt.e9e6034e1c1a4091@@Base+0x670>
   19414:	mov    eax,DWORD PTR [rsp+0xcc]
   1941b:	add    rsp,0x1c8
   19422:	pop    rbx
   19423:	pop    r12
   19425:	pop    r13
   19427:	pop    r14
   19429:	pop    r15
   1942b:	pop    rbp
   1942c:	ret
   1942d:	int3
   1942e:	int3
   1942f:	int3

0000000000019430 <_Znwm@@Base>:
   19430:	jmp    1c1a0 <malloc@plt>
   19435:	int3
   19436:	int3
   19437:	int3
   19438:	int3
   19439:	int3
   1943a:	int3
   1943b:	int3
   1943c:	int3
   1943d:	int3
   1943e:	int3
   1943f:	int3

0000000000019440 <_Znam@@Base>:
   19440:	jmp    1c1a0 <malloc@plt>
   19445:	int3
   19446:	int3
   19447:	int3
   19448:	int3
   19449:	int3
   1944a:	int3
   1944b:	int3
   1944c:	int3
   1944d:	int3
   1944e:	int3
   1944f:	int3

0000000000019450 <_ZdlPv@@Base>:
   19450:	jmp    1c1e0 <free@plt>
   19455:	int3
   19456:	int3
   19457:	int3
   19458:	int3
   19459:	int3
   1945a:	int3
   1945b:	int3
   1945c:	int3
   1945d:	int3
   1945e:	int3
   1945f:	int3

0000000000019460 <_ZdaPv@@Base>:
   19460:	jmp    1c1e0 <free@plt>
   19465:	int3
   19466:	int3
   19467:	int3
   19468:	int3
   19469:	int3
   1946a:	int3
   1946b:	int3
   1946c:	int3
   1946d:	int3
   1946e:	int3
   1946f:	int3

0000000000019470 <_ZnwmRKSt9nothrow_t@@Base>:
   19470:	jmp    1c1a0 <malloc@plt>
   19475:	int3
   19476:	int3
   19477:	int3
   19478:	int3
   19479:	int3
   1947a:	int3
   1947b:	int3
   1947c:	int3
   1947d:	int3
   1947e:	int3
   1947f:	int3

0000000000019480 <_ZnamRKSt9nothrow_t@@Base>:
   19480:	jmp    1c1a0 <malloc@plt>
   19485:	int3
   19486:	int3
   19487:	int3
   19488:	int3
   19489:	int3
   1948a:	int3
   1948b:	int3
   1948c:	int3
   1948d:	int3
   1948e:	int3
   1948f:	int3

0000000000019490 <_ZdlPvRKSt9nothrow_t@@Base>:
   19490:	jmp    1c1e0 <free@plt>
   19495:	int3
   19496:	int3
   19497:	int3
   19498:	int3
   19499:	int3
   1949a:	int3
   1949b:	int3
   1949c:	int3
   1949d:	int3
   1949e:	int3
   1949f:	int3

00000000000194a0 <_ZdaPvRKSt9nothrow_t@@Base>:
   194a0:	jmp    1c1e0 <free@plt>
   194a5:	int3
   194a6:	int3
   194a7:	int3
   194a8:	int3
   194a9:	int3
   194aa:	int3
   194ab:	int3
   194ac:	int3
   194ad:	int3
   194ae:	int3
   194af:	int3

00000000000194b0 <decrypt.fd6bbbfd28198940@@Base>:
   194b0:	movaps xmm0,XMMWORD PTR [rip+0x6f49]        # 20400 <dlopen@plt+0x3df0>
   194b7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed7e2]        # 6ca0 <decrypt.cb877afcdd0c01fb@@Base-0x3c30>
   194be:	movaps XMMWORD PTR [rip+0x6f3b],xmm0        # 20400 <dlopen@plt+0x3df0>
   194c5:	xor    BYTE PTR [rip+0x6f44],0xc4        # 20410 <dlopen@plt+0x3e00>
   194cc:	xor    BYTE PTR [rip+0x6f3e],0xc4        # 20411 <dlopen@plt+0x3e01>
   194d3:	xor    BYTE PTR [rip+0x6f38],0xc4        # 20412 <dlopen@plt+0x3e02>
   194da:	xor    BYTE PTR [rip+0x6f32],0xc4        # 20413 <dlopen@plt+0x3e03>
   194e1:	xor    BYTE PTR [rip+0x6f2c],0xc4        # 20414 <dlopen@plt+0x3e04>
   194e8:	xor    BYTE PTR [rip+0x6f26],0xc4        # 20415 <dlopen@plt+0x3e05>
   194ef:	ret

00000000000194f0 <decrypt.6bc3fe2015a56ca5@@Base>:
   194f0:	movaps xmm0,XMMWORD PTR [rip+0x6ee9]        # 203e0 <dlopen@plt+0x3dd0>
   194f7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed842]        # 6d40 <decrypt.cb877afcdd0c01fb@@Base-0x3b90>
   194fe:	movaps XMMWORD PTR [rip+0x6edb],xmm0        # 203e0 <dlopen@plt+0x3dd0>
   19505:	xor    BYTE PTR [rip+0x6ee4],0xc2        # 203f0 <dlopen@plt+0x3de0>
   1950c:	xor    BYTE PTR [rip+0x6ede],0xc2        # 203f1 <dlopen@plt+0x3de1>
   19513:	xor    BYTE PTR [rip+0x6ed8],0xc2        # 203f2 <dlopen@plt+0x3de2>
   1951a:	xor    BYTE PTR [rip+0x6ed2],0xc2        # 203f3 <dlopen@plt+0x3de3>
   19521:	xor    BYTE PTR [rip+0x6ecc],0xc2        # 203f4 <dlopen@plt+0x3de4>
   19528:	xor    BYTE PTR [rip+0x6ec6],0xc2        # 203f5 <dlopen@plt+0x3de5>
   1952f:	xor    BYTE PTR [rip+0x6ec0],0xc2        # 203f6 <dlopen@plt+0x3de6>
   19536:	xor    BYTE PTR [rip+0x6eba],0xc2        # 203f7 <dlopen@plt+0x3de7>
   1953d:	xor    BYTE PTR [rip+0x6eb4],0xc2        # 203f8 <dlopen@plt+0x3de8>
   19544:	xor    BYTE PTR [rip+0x6eae],0xc2        # 203f9 <dlopen@plt+0x3de9>
   1954b:	xor    BYTE PTR [rip+0x6ea8],0xc2        # 203fa <dlopen@plt+0x3dea>
   19552:	xor    BYTE PTR [rip+0x6ea2],0xc2        # 203fb <dlopen@plt+0x3deb>
   19559:	ret
   1955a:	int3
   1955b:	int3
   1955c:	int3
   1955d:	int3
   1955e:	int3
   1955f:	int3

0000000000019560 <decrypt.bda46ac05ccbc23c@@Base>:
   19560:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffed979]        # 6ee0 <decrypt.cb877afcdd0c01fb@@Base-0x39f0>
   19567:	movaps xmm1,XMMWORD PTR [rip+0x6e32]        # 203a0 <dlopen@plt+0x3d90>
   1956e:	xorps  xmm1,xmm0
   19571:	movaps XMMWORD PTR [rip+0x6e28],xmm1        # 203a0 <dlopen@plt+0x3d90>
   19578:	movaps xmm1,XMMWORD PTR [rip+0x6e31]        # 203b0 <dlopen@plt+0x3da0>
   1957f:	xorps  xmm1,xmm0
   19582:	movaps XMMWORD PTR [rip+0x6e27],xmm1        # 203b0 <dlopen@plt+0x3da0>
   19589:	xorps  xmm0,XMMWORD PTR [rip+0x6e30]        # 203c0 <dlopen@plt+0x3db0>
   19590:	movaps XMMWORD PTR [rip+0x6e29],xmm0        # 203c0 <dlopen@plt+0x3db0>
   19597:	xor    BYTE PTR [rip+0x6e32],0x8a        # 203d0 <dlopen@plt+0x3dc0>
   1959e:	xor    BYTE PTR [rip+0x6e2c],0x8a        # 203d1 <dlopen@plt+0x3dc1>
   195a5:	xor    BYTE PTR [rip+0x6e26],0x8a        # 203d2 <dlopen@plt+0x3dc2>
   195ac:	xor    BYTE PTR [rip+0x6e20],0x8a        # 203d3 <dlopen@plt+0x3dc3>
   195b3:	xor    BYTE PTR [rip+0x6e1a],0x8a        # 203d4 <dlopen@plt+0x3dc4>
   195ba:	xor    BYTE PTR [rip+0x6e14],0x8a        # 203d5 <dlopen@plt+0x3dc5>
   195c1:	ret
   195c2:	int3
   195c3:	int3
   195c4:	int3
   195c5:	int3
   195c6:	int3
   195c7:	int3
   195c8:	int3
   195c9:	int3
   195ca:	int3
   195cb:	int3
   195cc:	int3
   195cd:	int3
   195ce:	int3
   195cf:	int3

00000000000195d0 <decrypt.8028a6fe214f8a34@@Base>:
   195d0:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffed7d9]        # 6db0 <decrypt.cb877afcdd0c01fb@@Base-0x3b20>
   195d7:	movaps xmm1,XMMWORD PTR [rip+0x6d92]        # 20370 <dlopen@plt+0x3d60>
   195de:	xorps  xmm1,xmm0
   195e1:	movaps XMMWORD PTR [rip+0x6d88],xmm1        # 20370 <dlopen@plt+0x3d60>
   195e8:	xorps  xmm0,XMMWORD PTR [rip+0x6d91]        # 20380 <dlopen@plt+0x3d70>
   195ef:	movaps XMMWORD PTR [rip+0x6d8a],xmm0        # 20380 <dlopen@plt+0x3d70>
   195f6:	xor    BYTE PTR [rip+0x6d93],0x98        # 20390 <dlopen@plt+0x3d80>
   195fd:	ret
   195fe:	int3
   195ff:	int3

0000000000019600 <decrypt.4fc1e1be3ae06deb@@Base>:
   19600:	movaps xmm0,XMMWORD PTR [rip+0x70f9]        # 20700 <dlopen@plt+0x40f0>
   19607:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed682]        # 6c90 <decrypt.cb877afcdd0c01fb@@Base-0x3c40>
   1960e:	movaps XMMWORD PTR [rip+0x70eb],xmm0        # 20700 <dlopen@plt+0x40f0>
   19615:	xor    BYTE PTR [rip+0x70f4],0xe4        # 20710 <dlopen@plt+0x4100>
   1961c:	xor    BYTE PTR [rip+0x70ee],0xe4        # 20711 <dlopen@plt+0x4101>
   19623:	xor    BYTE PTR [rip+0x70e8],0xe4        # 20712 <dlopen@plt+0x4102>
   1962a:	xor    BYTE PTR [rip+0x70e2],0xe4        # 20713 <dlopen@plt+0x4103>
   19631:	xor    BYTE PTR [rip+0x70dc],0xe4        # 20714 <dlopen@plt+0x4104>
   19638:	xor    BYTE PTR [rip+0x70d6],0xe4        # 20715 <dlopen@plt+0x4105>
   1963f:	ret

0000000000019640 <decrypt.e2f73a784aa3833e@@Base>:
   19640:	xor    BYTE PTR [rip+0x70ae],0x6        # 206f5 <dlopen@plt+0x40e5>
   19647:	xor    BYTE PTR [rip+0x70a8],0x6        # 206f6 <dlopen@plt+0x40e6>
   1964e:	xor    BYTE PTR [rip+0x70a2],0x6        # 206f7 <dlopen@plt+0x40e7>
   19655:	xor    BYTE PTR [rip+0x709c],0x6        # 206f8 <dlopen@plt+0x40e8>
   1965c:	xor    BYTE PTR [rip+0x7096],0x6        # 206f9 <dlopen@plt+0x40e9>
   19663:	xor    BYTE PTR [rip+0x7090],0x6        # 206fa <dlopen@plt+0x40ea>
   1966a:	xor    BYTE PTR [rip+0x708a],0x6        # 206fb <dlopen@plt+0x40eb>
   19671:	ret
   19672:	int3
   19673:	int3
   19674:	int3
   19675:	int3
   19676:	int3
   19677:	int3
   19678:	int3
   19679:	int3
   1967a:	int3
   1967b:	int3
   1967c:	int3
   1967d:	int3
   1967e:	int3
   1967f:	int3

0000000000019680 <decrypt.9c97bb72b1e98846@@Base>:
   19680:	movaps xmm0,XMMWORD PTR [rip+0x7059]        # 206e0 <dlopen@plt+0x40d0>
   19687:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffedc82]        # 7310 <decrypt.cb877afcdd0c01fb@@Base-0x35c0>
   1968e:	movaps XMMWORD PTR [rip+0x704b],xmm0        # 206e0 <dlopen@plt+0x40d0>
   19695:	xor    BYTE PTR [rip+0x7054],0x4a        # 206f0 <dlopen@plt+0x40e0>
   1969c:	xor    BYTE PTR [rip+0x704e],0x4a        # 206f1 <dlopen@plt+0x40e1>
   196a3:	xor    BYTE PTR [rip+0x7048],0x4a        # 206f2 <dlopen@plt+0x40e2>
   196aa:	xor    BYTE PTR [rip+0x7042],0x4a        # 206f3 <dlopen@plt+0x40e3>
   196b1:	xor    BYTE PTR [rip+0x703c],0x4a        # 206f4 <dlopen@plt+0x40e4>
   196b8:	ret
   196b9:	int3
   196ba:	int3
   196bb:	int3
   196bc:	int3
   196bd:	int3
   196be:	int3
   196bf:	int3

00000000000196c0 <decrypt.74b9fc77439f9152@@Base>:
   196c0:	xor    BYTE PTR [rip+0x700b],0x3e        # 206d2 <dlopen@plt+0x40c2>
   196c7:	xor    BYTE PTR [rip+0x7005],0x3e        # 206d3 <dlopen@plt+0x40c3>
   196ce:	xor    BYTE PTR [rip+0x6fff],0x3e        # 206d4 <dlopen@plt+0x40c4>
   196d5:	xor    BYTE PTR [rip+0x6ff9],0x3e        # 206d5 <dlopen@plt+0x40c5>
   196dc:	xor    BYTE PTR [rip+0x6ff3],0x3e        # 206d6 <dlopen@plt+0x40c6>
   196e3:	xor    BYTE PTR [rip+0x6fed],0x3e        # 206d7 <dlopen@plt+0x40c7>
   196ea:	xor    BYTE PTR [rip+0x6fe7],0x3e        # 206d8 <dlopen@plt+0x40c8>
   196f1:	xor    BYTE PTR [rip+0x6fe1],0x3e        # 206d9 <dlopen@plt+0x40c9>
   196f8:	xor    BYTE PTR [rip+0x6fdb],0x3e        # 206da <dlopen@plt+0x40ca>
   196ff:	xor    BYTE PTR [rip+0x6fd5],0x3e        # 206db <dlopen@plt+0x40cb>
   19706:	xor    BYTE PTR [rip+0x6fcf],0x3e        # 206dc <dlopen@plt+0x40cc>
   1970d:	xor    BYTE PTR [rip+0x6fc9],0x3e        # 206dd <dlopen@plt+0x40cd>
   19714:	ret
   19715:	int3
   19716:	int3
   19717:	int3
   19718:	int3
   19719:	int3
   1971a:	int3
   1971b:	int3
   1971c:	int3
   1971d:	int3
   1971e:	int3
   1971f:	int3

0000000000019720 <decrypt.6284fe473b0493fb@@Base>:
   19720:	movaps xmm0,XMMWORD PTR [rip+0x6f99]        # 206c0 <dlopen@plt+0x40b0>
   19727:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffedc62]        # 7390 <decrypt.cb877afcdd0c01fb@@Base-0x3540>
   1972e:	movaps XMMWORD PTR [rip+0x6f8b],xmm0        # 206c0 <dlopen@plt+0x40b0>
   19735:	xor    BYTE PTR [rip+0x6f94],0x86        # 206d0 <dlopen@plt+0x40c0>
   1973c:	xor    BYTE PTR [rip+0x6f8e],0x86        # 206d1 <dlopen@plt+0x40c1>
   19743:	ret
   19744:	int3
   19745:	int3
   19746:	int3
   19747:	int3
   19748:	int3
   19749:	int3
   1974a:	int3
   1974b:	int3
   1974c:	int3
   1974d:	int3
   1974e:	int3
   1974f:	int3

0000000000019750 <decrypt.cd2009090506547e@@Base>:
   19750:	movaps xmm0,XMMWORD PTR [rip+0x6f49]        # 206a0 <dlopen@plt+0x4090>
   19757:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffedaf2]        # 7250 <decrypt.cb877afcdd0c01fb@@Base-0x3680>
   1975e:	movaps XMMWORD PTR [rip+0x6f3b],xmm0        # 206a0 <dlopen@plt+0x4090>
   19765:	xor    BYTE PTR [rip+0x6f44],0xfb        # 206b0 <dlopen@plt+0x40a0>
   1976c:	xor    BYTE PTR [rip+0x6f3e],0xfb        # 206b1 <dlopen@plt+0x40a1>
   19773:	xor    BYTE PTR [rip+0x6f38],0xfb        # 206b2 <dlopen@plt+0x40a2>
   1977a:	xor    BYTE PTR [rip+0x6f32],0xfb        # 206b3 <dlopen@plt+0x40a3>
   19781:	xor    BYTE PTR [rip+0x6f2c],0xfb        # 206b4 <dlopen@plt+0x40a4>
   19788:	ret
   19789:	int3
   1978a:	int3
   1978b:	int3
   1978c:	int3
   1978d:	int3
   1978e:	int3
   1978f:	int3

0000000000019790 <decrypt.6d3f82ad8676786c@@Base>:
   19790:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffed919]        # 70b0 <decrypt.cb877afcdd0c01fb@@Base-0x3820>
   19797:	movaps xmm1,XMMWORD PTR [rip+0x6ed2]        # 20670 <dlopen@plt+0x4060>
   1979e:	xorps  xmm1,xmm0
   197a1:	movaps XMMWORD PTR [rip+0x6ec8],xmm1        # 20670 <dlopen@plt+0x4060>
   197a8:	xorps  xmm0,XMMWORD PTR [rip+0x6ed1]        # 20680 <dlopen@plt+0x4070>
   197af:	movaps XMMWORD PTR [rip+0x6eca],xmm0        # 20680 <dlopen@plt+0x4070>
   197b6:	movsd  xmm0,QWORD PTR [rip+0x6ed2]        # 20690 <dlopen@plt+0x4080>
   197be:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed52b]        # 6cf0 <decrypt.cb877afcdd0c01fb@@Base-0x3be0>
   197c5:	movlps QWORD PTR [rip+0x6ec4],xmm0        # 20690 <dlopen@plt+0x4080>
   197cc:	xor    BYTE PTR [rip+0x6ec5],0xda        # 20698 <dlopen@plt+0x4088>
   197d3:	xor    BYTE PTR [rip+0x6ebf],0xda        # 20699 <dlopen@plt+0x4089>
   197da:	xor    BYTE PTR [rip+0x6eb9],0xda        # 2069a <dlopen@plt+0x408a>
   197e1:	xor    BYTE PTR [rip+0x6eb3],0xda        # 2069b <dlopen@plt+0x408b>
   197e8:	ret
   197e9:	int3
   197ea:	int3
   197eb:	int3
   197ec:	int3
   197ed:	int3
   197ee:	int3
   197ef:	int3

00000000000197f0 <decrypt.eb839041bb2392dd@@Base>:
   197f0:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffed429]        # 6c20 <decrypt.cb877afcdd0c01fb@@Base-0x3cb0>
   197f7:	movaps xmm1,XMMWORD PTR [rip+0x6e32]        # 20630 <dlopen@plt+0x4020>
   197fe:	xorps  xmm1,xmm0
   19801:	movaps XMMWORD PTR [rip+0x6e28],xmm1        # 20630 <dlopen@plt+0x4020>
   19808:	movaps xmm1,XMMWORD PTR [rip+0x6e31]        # 20640 <dlopen@plt+0x4030>
   1980f:	xorps  xmm1,xmm0
   19812:	movaps XMMWORD PTR [rip+0x6e27],xmm1        # 20640 <dlopen@plt+0x4030>
   19819:	xorps  xmm0,XMMWORD PTR [rip+0x6e30]        # 20650 <dlopen@plt+0x4040>
   19820:	movaps XMMWORD PTR [rip+0x6e29],xmm0        # 20650 <dlopen@plt+0x4040>
   19827:	movsd  xmm0,QWORD PTR [rip+0x6e31]        # 20660 <dlopen@plt+0x4050>
   1982f:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffedb6a]        # 73a0 <decrypt.cb877afcdd0c01fb@@Base-0x3530>
   19836:	movlps QWORD PTR [rip+0x6e23],xmm0        # 20660 <dlopen@plt+0x4050>
   1983d:	xor    BYTE PTR [rip+0x6e24],0xa9        # 20668 <dlopen@plt+0x4058>
   19844:	xor    BYTE PTR [rip+0x6e1e],0xa9        # 20669 <dlopen@plt+0x4059>
   1984b:	xor    BYTE PTR [rip+0x6e18],0xa9        # 2066a <dlopen@plt+0x405a>
   19852:	ret
   19853:	int3
   19854:	int3
   19855:	int3
   19856:	int3
   19857:	int3
   19858:	int3
   19859:	int3
   1985a:	int3
   1985b:	int3
   1985c:	int3
   1985d:	int3
   1985e:	int3
   1985f:	int3

0000000000019860 <decrypt.cd3a53b7d587fe0@@Base>:
   19860:	xor    BYTE PTR [rip+0x6dc0],0x2b        # 20627 <dlopen@plt+0x4017>
   19867:	xor    BYTE PTR [rip+0x6dba],0x2b        # 20628 <dlopen@plt+0x4018>
   1986e:	xor    BYTE PTR [rip+0x6db4],0x2b        # 20629 <dlopen@plt+0x4019>
   19875:	xor    BYTE PTR [rip+0x6dae],0x2b        # 2062a <dlopen@plt+0x401a>
   1987c:	xor    BYTE PTR [rip+0x6da8],0x2b        # 2062b <dlopen@plt+0x401b>
   19883:	ret
   19884:	int3
   19885:	int3
   19886:	int3
   19887:	int3
   19888:	int3
   19889:	int3
   1988a:	int3
   1988b:	int3
   1988c:	int3
   1988d:	int3
   1988e:	int3
   1988f:	int3

0000000000019890 <decrypt.6fee60fadb10bcef@@Base>:
   19890:	movaps xmm0,XMMWORD PTR [rip+0x6d79]        # 20610 <dlopen@plt+0x4000>
   19897:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed6d2]        # 6f70 <decrypt.cb877afcdd0c01fb@@Base-0x3960>
   1989e:	movaps XMMWORD PTR [rip+0x6d6b],xmm0        # 20610 <dlopen@plt+0x4000>
   198a5:	xor    BYTE PTR [rip+0x6d74],0x88        # 20620 <dlopen@plt+0x4010>
   198ac:	xor    BYTE PTR [rip+0x6d6e],0x88        # 20621 <dlopen@plt+0x4011>
   198b3:	xor    BYTE PTR [rip+0x6d68],0x88        # 20622 <dlopen@plt+0x4012>
   198ba:	xor    BYTE PTR [rip+0x6d62],0x88        # 20623 <dlopen@plt+0x4013>
   198c1:	xor    BYTE PTR [rip+0x6d5c],0x88        # 20624 <dlopen@plt+0x4014>
   198c8:	xor    BYTE PTR [rip+0x6d56],0x88        # 20625 <dlopen@plt+0x4015>
   198cf:	xor    BYTE PTR [rip+0x6d50],0x88        # 20626 <dlopen@plt+0x4016>
   198d6:	ret
   198d7:	int3
   198d8:	int3
   198d9:	int3
   198da:	int3
   198db:	int3
   198dc:	int3
   198dd:	int3
   198de:	int3
   198df:	int3

00000000000198e0 <decrypt.89910c11aa0f0000@@Base>:
   198e0:	movaps xmm0,XMMWORD PTR [rip+0x6d09]        # 205f0 <dlopen@plt+0x3fe0>
   198e7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed412]        # 6d00 <decrypt.cb877afcdd0c01fb@@Base-0x3bd0>
   198ee:	movaps XMMWORD PTR [rip+0x6cfb],xmm0        # 205f0 <dlopen@plt+0x3fe0>
   198f5:	xor    BYTE PTR [rip+0x6d04],0x3e        # 20600 <dlopen@plt+0x3ff0>
   198fc:	xor    BYTE PTR [rip+0x6cfe],0x3e        # 20601 <dlopen@plt+0x3ff1>
   19903:	xor    BYTE PTR [rip+0x6cf8],0x3e        # 20602 <dlopen@plt+0x3ff2>
   1990a:	xor    BYTE PTR [rip+0x6cf2],0x3e        # 20603 <dlopen@plt+0x3ff3>
   19911:	xor    BYTE PTR [rip+0x6cec],0x3e        # 20604 <dlopen@plt+0x3ff4>
   19918:	xor    BYTE PTR [rip+0x6ce6],0x3e        # 20605 <dlopen@plt+0x3ff5>
   1991f:	xor    BYTE PTR [rip+0x6ce0],0x3e        # 20606 <dlopen@plt+0x3ff6>
   19926:	xor    BYTE PTR [rip+0x6cda],0x3e        # 20607 <dlopen@plt+0x3ff7>
   1992d:	xor    BYTE PTR [rip+0x6cd4],0x3e        # 20608 <dlopen@plt+0x3ff8>
   19934:	xor    BYTE PTR [rip+0x6cce],0x3e        # 20609 <dlopen@plt+0x3ff9>
   1993b:	xor    BYTE PTR [rip+0x6cc8],0x3e        # 2060a <dlopen@plt+0x3ffa>
   19942:	ret
   19943:	int3
   19944:	int3
   19945:	int3
   19946:	int3
   19947:	int3
   19948:	int3
   19949:	int3
   1994a:	int3
   1994b:	int3
   1994c:	int3
   1994d:	int3
   1994e:	int3
   1994f:	int3

0000000000019950 <decrypt.547a11b487631d49@@Base>:
   19950:	movaps xmm0,XMMWORD PTR [rip+0x6c79]        # 205d0 <dlopen@plt+0x3fc0>
   19957:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed672]        # 6fd0 <decrypt.cb877afcdd0c01fb@@Base-0x3900>
   1995e:	movaps XMMWORD PTR [rip+0x6c6b],xmm0        # 205d0 <dlopen@plt+0x3fc0>
   19965:	xor    BYTE PTR [rip+0x6c74],0xcb        # 205e0 <dlopen@plt+0x3fd0>
   1996c:	ret
   1996d:	int3
   1996e:	int3
   1996f:	int3

0000000000019970 <decrypt.1000fc96b369d7b0@@Base>:
   19970:	movaps xmm0,XMMWORD PTR [rip+0x6c39]        # 205b0 <dlopen@plt+0x3fa0>
   19977:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed572]        # 6ef0 <decrypt.cb877afcdd0c01fb@@Base-0x39e0>
   1997e:	movaps XMMWORD PTR [rip+0x6c2b],xmm0        # 205b0 <dlopen@plt+0x3fa0>
   19985:	xor    BYTE PTR [rip+0x6c34],0x3b        # 205c0 <dlopen@plt+0x3fb0>
   1998c:	xor    BYTE PTR [rip+0x6c2e],0x3b        # 205c1 <dlopen@plt+0x3fb1>
   19993:	ret
   19994:	int3
   19995:	int3
   19996:	int3
   19997:	int3
   19998:	int3
   19999:	int3
   1999a:	int3
   1999b:	int3
   1999c:	int3
   1999d:	int3
   1999e:	int3
   1999f:	int3

00000000000199a0 <decrypt.e7bf8781f6413fdd@@Base>:
   199a0:	movaps xmm0,XMMWORD PTR [rip+0x6be9]        # 20590 <dlopen@plt+0x3f80>
   199a7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed9a2]        # 7350 <decrypt.cb877afcdd0c01fb@@Base-0x3580>
   199ae:	movaps XMMWORD PTR [rip+0x6bdb],xmm0        # 20590 <dlopen@plt+0x3f80>
   199b5:	xor    BYTE PTR [rip+0x6be4],0x6a        # 205a0 <dlopen@plt+0x3f90>
   199bc:	xor    BYTE PTR [rip+0x6bde],0x6a        # 205a1 <dlopen@plt+0x3f91>
   199c3:	xor    BYTE PTR [rip+0x6bd8],0x6a        # 205a2 <dlopen@plt+0x3f92>
   199ca:	xor    BYTE PTR [rip+0x6bd2],0x6a        # 205a3 <dlopen@plt+0x3f93>
   199d1:	xor    BYTE PTR [rip+0x6bcc],0x6a        # 205a4 <dlopen@plt+0x3f94>
   199d8:	xor    BYTE PTR [rip+0x6bc6],0x6a        # 205a5 <dlopen@plt+0x3f95>
   199df:	xor    BYTE PTR [rip+0x6bc0],0x6a        # 205a6 <dlopen@plt+0x3f96>
   199e6:	xor    BYTE PTR [rip+0x6bba],0x6a        # 205a7 <dlopen@plt+0x3f97>
   199ed:	xor    BYTE PTR [rip+0x6bb4],0x6a        # 205a8 <dlopen@plt+0x3f98>
   199f4:	xor    BYTE PTR [rip+0x6bae],0x6a        # 205a9 <dlopen@plt+0x3f99>
   199fb:	xor    BYTE PTR [rip+0x6ba8],0x6a        # 205aa <dlopen@plt+0x3f9a>
   19a02:	ret
   19a03:	int3
   19a04:	int3
   19a05:	int3
   19a06:	int3
   19a07:	int3
   19a08:	int3
   19a09:	int3
   19a0a:	int3
   19a0b:	int3
   19a0c:	int3
   19a0d:	int3
   19a0e:	int3
   19a0f:	int3

0000000000019a10 <decrypt.feea83a60de0b7e5@@Base>:
   19a10:	movaps xmm0,XMMWORD PTR [rip+0x6b59]        # 20570 <dlopen@plt+0x3f60>
   19a17:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed6c2]        # 70e0 <decrypt.cb877afcdd0c01fb@@Base-0x37f0>
   19a1e:	movaps XMMWORD PTR [rip+0x6b4b],xmm0        # 20570 <dlopen@plt+0x3f60>
   19a25:	xor    BYTE PTR [rip+0x6b54],0x52        # 20580 <dlopen@plt+0x3f70>
   19a2c:	xor    BYTE PTR [rip+0x6b4e],0x52        # 20581 <dlopen@plt+0x3f71>
   19a33:	xor    BYTE PTR [rip+0x6b48],0x52        # 20582 <dlopen@plt+0x3f72>
   19a3a:	xor    BYTE PTR [rip+0x6b42],0x52        # 20583 <dlopen@plt+0x3f73>
   19a41:	xor    BYTE PTR [rip+0x6b3c],0x52        # 20584 <dlopen@plt+0x3f74>
   19a48:	xor    BYTE PTR [rip+0x6b36],0x52        # 20585 <dlopen@plt+0x3f75>
   19a4f:	xor    BYTE PTR [rip+0x6b30],0x52        # 20586 <dlopen@plt+0x3f76>
   19a56:	xor    BYTE PTR [rip+0x6b2a],0x52        # 20587 <dlopen@plt+0x3f77>
   19a5d:	xor    BYTE PTR [rip+0x6b24],0x52        # 20588 <dlopen@plt+0x3f78>
   19a64:	xor    BYTE PTR [rip+0x6b1e],0x52        # 20589 <dlopen@plt+0x3f79>
   19a6b:	xor    BYTE PTR [rip+0x6b18],0x52        # 2058a <dlopen@plt+0x3f7a>
   19a72:	xor    BYTE PTR [rip+0x6b12],0x52        # 2058b <dlopen@plt+0x3f7b>
   19a79:	xor    BYTE PTR [rip+0x6b0c],0x52        # 2058c <dlopen@plt+0x3f7c>
   19a80:	ret
   19a81:	int3
   19a82:	int3
   19a83:	int3
   19a84:	int3
   19a85:	int3
   19a86:	int3
   19a87:	int3
   19a88:	int3
   19a89:	int3
   19a8a:	int3
   19a8b:	int3
   19a8c:	int3
   19a8d:	int3
   19a8e:	int3
   19a8f:	int3

0000000000019a90 <decrypt.8736aff091d38d9f@@Base>:
   19a90:	movaps xmm0,XMMWORD PTR [rip+0x6ab9]        # 20550 <dlopen@plt+0x3f40>
   19a97:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed5c2]        # 7060 <decrypt.cb877afcdd0c01fb@@Base-0x3870>
   19a9e:	movaps XMMWORD PTR [rip+0x6aab],xmm0        # 20550 <dlopen@plt+0x3f40>
   19aa5:	xor    BYTE PTR [rip+0x6ab4],0x92        # 20560 <dlopen@plt+0x3f50>
   19aac:	xor    BYTE PTR [rip+0x6aae],0x92        # 20561 <dlopen@plt+0x3f51>
   19ab3:	xor    BYTE PTR [rip+0x6aa8],0x92        # 20562 <dlopen@plt+0x3f52>
   19aba:	xor    BYTE PTR [rip+0x6aa2],0x92        # 20563 <dlopen@plt+0x3f53>
   19ac1:	xor    BYTE PTR [rip+0x6a9c],0x92        # 20564 <dlopen@plt+0x3f54>
   19ac8:	xor    BYTE PTR [rip+0x6a96],0x92        # 20565 <dlopen@plt+0x3f55>
   19acf:	xor    BYTE PTR [rip+0x6a90],0x92        # 20566 <dlopen@plt+0x3f56>
   19ad6:	ret
   19ad7:	int3
   19ad8:	int3
   19ad9:	int3
   19ada:	int3
   19adb:	int3
   19adc:	int3
   19add:	int3
   19ade:	int3
   19adf:	int3

0000000000019ae0 <decrypt.ea69c787e13ec2e9@@Base>:
   19ae0:	movaps xmm0,XMMWORD PTR [rip+0x6a49]        # 20530 <dlopen@plt+0x3f20>
   19ae7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed502]        # 6ff0 <decrypt.cb877afcdd0c01fb@@Base-0x38e0>
   19aee:	movaps XMMWORD PTR [rip+0x6a3b],xmm0        # 20530 <dlopen@plt+0x3f20>
   19af5:	xor    BYTE PTR [rip+0x6a44],0x3c        # 20540 <dlopen@plt+0x3f30>
   19afc:	xor    BYTE PTR [rip+0x6a3e],0x3c        # 20541 <dlopen@plt+0x3f31>
   19b03:	xor    BYTE PTR [rip+0x6a38],0x3c        # 20542 <dlopen@plt+0x3f32>
   19b0a:	xor    BYTE PTR [rip+0x6a32],0x3c        # 20543 <dlopen@plt+0x3f33>
   19b11:	xor    BYTE PTR [rip+0x6a2c],0x3c        # 20544 <dlopen@plt+0x3f34>
   19b18:	ret
   19b19:	int3
   19b1a:	int3
   19b1b:	int3
   19b1c:	int3
   19b1d:	int3
   19b1e:	int3
   19b1f:	int3

0000000000019b20 <decrypt.36dc61f8dc8bca56@@Base>:
   19b20:	movaps xmm0,XMMWORD PTR [rip+0x69e9]        # 20510 <dlopen@plt+0x3f00>
   19b27:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed8f2]        # 7420 <decrypt.cb877afcdd0c01fb@@Base-0x34b0>
   19b2e:	movaps XMMWORD PTR [rip+0x69db],xmm0        # 20510 <dlopen@plt+0x3f00>
   19b35:	xor    BYTE PTR [rip+0x69e4],0x4        # 20520 <dlopen@plt+0x3f10>
   19b3c:	xor    BYTE PTR [rip+0x69de],0x4        # 20521 <dlopen@plt+0x3f11>
   19b43:	ret
   19b44:	int3
   19b45:	int3
   19b46:	int3
   19b47:	int3
   19b48:	int3
   19b49:	int3
   19b4a:	int3
   19b4b:	int3
   19b4c:	int3
   19b4d:	int3
   19b4e:	int3
   19b4f:	int3

0000000000019b50 <decrypt.111cbb574888f287@@Base>:
   19b50:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffed269]        # 6dc0 <decrypt.cb877afcdd0c01fb@@Base-0x3b10>
   19b57:	movaps xmm1,XMMWORD PTR [rip+0x6952]        # 204b0 <dlopen@plt+0x3ea0>
   19b5e:	xorps  xmm1,xmm0
   19b61:	movaps XMMWORD PTR [rip+0x6948],xmm1        # 204b0 <dlopen@plt+0x3ea0>
   19b68:	movaps xmm1,XMMWORD PTR [rip+0x6951]        # 204c0 <dlopen@plt+0x3eb0>
   19b6f:	xorps  xmm1,xmm0
   19b72:	movaps XMMWORD PTR [rip+0x6947],xmm1        # 204c0 <dlopen@plt+0x3eb0>
   19b79:	movaps xmm1,XMMWORD PTR [rip+0x6950]        # 204d0 <dlopen@plt+0x3ec0>
   19b80:	xorps  xmm1,xmm0
   19b83:	movaps XMMWORD PTR [rip+0x6946],xmm1        # 204d0 <dlopen@plt+0x3ec0>
   19b8a:	movaps xmm1,XMMWORD PTR [rip+0x694f]        # 204e0 <dlopen@plt+0x3ed0>
   19b91:	xorps  xmm1,xmm0
   19b94:	movaps XMMWORD PTR [rip+0x6945],xmm1        # 204e0 <dlopen@plt+0x3ed0>
   19b9b:	xorps  xmm0,XMMWORD PTR [rip+0x694e]        # 204f0 <dlopen@plt+0x3ee0>
   19ba2:	movaps XMMWORD PTR [rip+0x6947],xmm0        # 204f0 <dlopen@plt+0x3ee0>
   19ba9:	movsd  xmm0,QWORD PTR [rip+0x694f]        # 20500 <dlopen@plt+0x3ef0>
   19bb1:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed3c8]        # 6f80 <decrypt.cb877afcdd0c01fb@@Base-0x3950>
   19bb8:	movlps QWORD PTR [rip+0x6941],xmm0        # 20500 <dlopen@plt+0x3ef0>
   19bbf:	xor    BYTE PTR [rip+0x6942],0x33        # 20508 <dlopen@plt+0x3ef8>
   19bc6:	ret
   19bc7:	int3
   19bc8:	int3
   19bc9:	int3
   19bca:	int3
   19bcb:	int3
   19bcc:	int3
   19bcd:	int3
   19bce:	int3
   19bcf:	int3

0000000000019bd0 <decrypt.87cdbde664500a4e@@Base>:
   19bd0:	xor    BYTE PTR [rip+0x68c8],0x1b        # 2049f <dlopen@plt+0x3e8f>
   19bd7:	xor    BYTE PTR [rip+0x68c2],0x1b        # 204a0 <dlopen@plt+0x3e90>
   19bde:	xor    BYTE PTR [rip+0x68bc],0x1b        # 204a1 <dlopen@plt+0x3e91>
   19be5:	xor    BYTE PTR [rip+0x68b6],0x1b        # 204a2 <dlopen@plt+0x3e92>
   19bec:	xor    BYTE PTR [rip+0x68b0],0x1b        # 204a3 <dlopen@plt+0x3e93>
   19bf3:	xor    BYTE PTR [rip+0x68aa],0x1b        # 204a4 <dlopen@plt+0x3e94>
   19bfa:	xor    BYTE PTR [rip+0x68a4],0x1b        # 204a5 <dlopen@plt+0x3e95>
   19c01:	xor    BYTE PTR [rip+0x689e],0x1b        # 204a6 <dlopen@plt+0x3e96>
   19c08:	xor    BYTE PTR [rip+0x6898],0x1b        # 204a7 <dlopen@plt+0x3e97>
   19c0f:	xor    BYTE PTR [rip+0x6892],0x1b        # 204a8 <dlopen@plt+0x3e98>
   19c16:	xor    BYTE PTR [rip+0x688c],0x1b        # 204a9 <dlopen@plt+0x3e99>
   19c1d:	ret
   19c1e:	int3
   19c1f:	int3

0000000000019c20 <decrypt.b1928a24a09e9b81@@Base>:
   19c20:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffed689]        # 72b0 <decrypt.cb877afcdd0c01fb@@Base-0x3620>
   19c27:	movaps xmm1,XMMWORD PTR [rip+0x6842]        # 20470 <dlopen@plt+0x3e60>
   19c2e:	xorps  xmm1,xmm0
   19c31:	movaps XMMWORD PTR [rip+0x6838],xmm1        # 20470 <dlopen@plt+0x3e60>
   19c38:	xorps  xmm0,XMMWORD PTR [rip+0x6841]        # 20480 <dlopen@plt+0x3e70>
   19c3f:	movaps XMMWORD PTR [rip+0x683a],xmm0        # 20480 <dlopen@plt+0x3e70>
   19c46:	movsd  xmm0,QWORD PTR [rip+0x6842]        # 20490 <dlopen@plt+0x3e80>
   19c4e:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed7eb]        # 7440 <decrypt.cb877afcdd0c01fb@@Base-0x3490>
   19c55:	movlps QWORD PTR [rip+0x6834],xmm0        # 20490 <dlopen@plt+0x3e80>
   19c5c:	xor    BYTE PTR [rip+0x6835],0x50        # 20498 <dlopen@plt+0x3e88>
   19c63:	xor    BYTE PTR [rip+0x682f],0x50        # 20499 <dlopen@plt+0x3e89>
   19c6a:	xor    BYTE PTR [rip+0x6829],0x50        # 2049a <dlopen@plt+0x3e8a>
   19c71:	xor    BYTE PTR [rip+0x6823],0x50        # 2049b <dlopen@plt+0x3e8b>
   19c78:	xor    BYTE PTR [rip+0x681d],0x50        # 2049c <dlopen@plt+0x3e8c>
   19c7f:	xor    BYTE PTR [rip+0x6817],0x50        # 2049d <dlopen@plt+0x3e8d>
   19c86:	xor    BYTE PTR [rip+0x6811],0x50        # 2049e <dlopen@plt+0x3e8e>
   19c8d:	ret
   19c8e:	int3
   19c8f:	int3

0000000000019c90 <decrypt.b8f47e07d6b3c2d0@@Base>:
   19c90:	xor    BYTE PTR [rip+0x67cd],0xb6        # 20464 <dlopen@plt+0x3e54>
   19c97:	xor    BYTE PTR [rip+0x67c7],0xb6        # 20465 <dlopen@plt+0x3e55>
   19c9e:	xor    BYTE PTR [rip+0x67c1],0xb6        # 20466 <dlopen@plt+0x3e56>
   19ca5:	xor    BYTE PTR [rip+0x67bb],0xb6        # 20467 <dlopen@plt+0x3e57>
   19cac:	xor    BYTE PTR [rip+0x67b5],0xb6        # 20468 <dlopen@plt+0x3e58>
   19cb3:	xor    BYTE PTR [rip+0x67af],0xb6        # 20469 <dlopen@plt+0x3e59>
   19cba:	ret
   19cbb:	int3
   19cbc:	int3
   19cbd:	int3
   19cbe:	int3
   19cbf:	int3

0000000000019cc0 <decrypt.408df926fd0c9a0b@@Base>:
   19cc0:	xor    BYTE PTR [rip+0x6798],0xfe        # 2045f <dlopen@plt+0x3e4f>
   19cc7:	xor    BYTE PTR [rip+0x6792],0xfe        # 20460 <dlopen@plt+0x3e50>
   19cce:	xor    BYTE PTR [rip+0x678c],0xfe        # 20461 <dlopen@plt+0x3e51>
   19cd5:	xor    BYTE PTR [rip+0x6786],0xfe        # 20462 <dlopen@plt+0x3e52>
   19cdc:	xor    BYTE PTR [rip+0x6780],0xfe        # 20463 <dlopen@plt+0x3e53>
   19ce3:	ret
   19ce4:	int3
   19ce5:	int3
   19ce6:	int3
   19ce7:	int3
   19ce8:	int3
   19ce9:	int3
   19cea:	int3
   19ceb:	int3
   19cec:	int3
   19ced:	int3
   19cee:	int3
   19cef:	int3

0000000000019cf0 <decrypt.8c37ba92684f33b1@@Base>:
   19cf0:	movaps xmm0,XMMWORD PTR [rip+0x6749]        # 20440 <dlopen@plt+0x3e30>
   19cf7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed0c2]        # 6dc0 <decrypt.cb877afcdd0c01fb@@Base-0x3b10>
   19cfe:	movaps XMMWORD PTR [rip+0x673b],xmm0        # 20440 <dlopen@plt+0x3e30>
   19d05:	movsd  xmm0,QWORD PTR [rip+0x6743]        # 20450 <dlopen@plt+0x3e40>
   19d0d:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffed26c]        # 6f80 <decrypt.cb877afcdd0c01fb@@Base-0x3950>
   19d14:	movlps QWORD PTR [rip+0x6735],xmm0        # 20450 <dlopen@plt+0x3e40>
   19d1b:	xor    BYTE PTR [rip+0x6736],0x33        # 20458 <dlopen@plt+0x3e48>
   19d22:	xor    BYTE PTR [rip+0x6730],0x33        # 20459 <dlopen@plt+0x3e49>
   19d29:	xor    BYTE PTR [rip+0x672a],0x33        # 2045a <dlopen@plt+0x3e4a>
   19d30:	xor    BYTE PTR [rip+0x6724],0x33        # 2045b <dlopen@plt+0x3e4b>
   19d37:	xor    BYTE PTR [rip+0x671e],0x33        # 2045c <dlopen@plt+0x3e4c>
   19d3e:	xor    BYTE PTR [rip+0x6718],0x33        # 2045d <dlopen@plt+0x3e4d>
   19d45:	xor    BYTE PTR [rip+0x6712],0x33        # 2045e <dlopen@plt+0x3e4e>
   19d4c:	ret
   19d4d:	int3
   19d4e:	int3
   19d4f:	int3

0000000000019d50 <decrypt.ea9c28e4653d1cd0@@Base>:
   19d50:	xor    BYTE PTR [rip+0x66d3],0x46        # 2042a <dlopen@plt+0x3e1a>
   19d57:	xor    BYTE PTR [rip+0x66cd],0x46        # 2042b <dlopen@plt+0x3e1b>
   19d5e:	xor    BYTE PTR [rip+0x66c7],0x46        # 2042c <dlopen@plt+0x3e1c>
   19d65:	xor    BYTE PTR [rip+0x66c1],0x46        # 2042d <dlopen@plt+0x3e1d>
   19d6c:	xor    BYTE PTR [rip+0x66bb],0x46        # 2042e <dlopen@plt+0x3e1e>
   19d73:	xor    BYTE PTR [rip+0x66b5],0x46        # 2042f <dlopen@plt+0x3e1f>
   19d7a:	xor    BYTE PTR [rip+0x66af],0x46        # 20430 <dlopen@plt+0x3e20>
   19d81:	ret
   19d82:	int3
   19d83:	int3
   19d84:	int3
   19d85:	int3
   19d86:	int3
   19d87:	int3
   19d88:	int3
   19d89:	int3
   19d8a:	int3
   19d8b:	int3
   19d8c:	int3
   19d8d:	int3
   19d8e:	int3
   19d8f:	int3

0000000000019d90 <decrypt.ff34af033b99108a@@Base>:
   19d90:	xor    BYTE PTR [rip+0x6691],0xd1        # 20428 <dlopen@plt+0x3e18>
   19d97:	xor    BYTE PTR [rip+0x668b],0xd1        # 20429 <dlopen@plt+0x3e19>
   19d9e:	ret
   19d9f:	int3

0000000000019da0 <decrypt.3ddd0a034a148f41@@Base>:
   19da0:	xor    BYTE PTR [rip+0x667d],0xfa        # 20424 <dlopen@plt+0x3e14>
   19da7:	xor    BYTE PTR [rip+0x6677],0xfa        # 20425 <dlopen@plt+0x3e15>
   19dae:	xor    BYTE PTR [rip+0x6671],0xfa        # 20426 <dlopen@plt+0x3e16>
   19db5:	xor    BYTE PTR [rip+0x666b],0xfa        # 20427 <dlopen@plt+0x3e17>
   19dbc:	ret
   19dbd:	int3
   19dbe:	int3
   19dbf:	int3

0000000000019dc0 <decrypt.4356b9105359e62@@Base>:
   19dc0:	xor    BYTE PTR [rip+0x664f],0x91        # 20416 <dlopen@plt+0x3e06>
   19dc7:	xor    BYTE PTR [rip+0x6649],0x91        # 20417 <dlopen@plt+0x3e07>
   19dce:	xor    BYTE PTR [rip+0x6643],0x91        # 20418 <dlopen@plt+0x3e08>
   19dd5:	xor    BYTE PTR [rip+0x663d],0x91        # 20419 <dlopen@plt+0x3e09>
   19ddc:	xor    BYTE PTR [rip+0x6637],0x91        # 2041a <dlopen@plt+0x3e0a>
   19de3:	xor    BYTE PTR [rip+0x6631],0x91        # 2041b <dlopen@plt+0x3e0b>
   19dea:	xor    BYTE PTR [rip+0x662b],0x91        # 2041c <dlopen@plt+0x3e0c>
   19df1:	xor    BYTE PTR [rip+0x6625],0x91        # 2041d <dlopen@plt+0x3e0d>
   19df8:	xor    BYTE PTR [rip+0x661f],0x91        # 2041e <dlopen@plt+0x3e0e>
   19dff:	xor    BYTE PTR [rip+0x6619],0x91        # 2041f <dlopen@plt+0x3e0f>
   19e06:	xor    BYTE PTR [rip+0x6613],0x91        # 20420 <dlopen@plt+0x3e10>
   19e0d:	xor    BYTE PTR [rip+0x660d],0x91        # 20421 <dlopen@plt+0x3e11>
   19e14:	xor    BYTE PTR [rip+0x6607],0x91        # 20422 <dlopen@plt+0x3e12>
   19e1b:	xor    BYTE PTR [rip+0x6601],0x91        # 20423 <dlopen@plt+0x3e13>
   19e22:	ret
   19e23:	int3
   19e24:	int3
   19e25:	int3
   19e26:	int3
   19e27:	int3
   19e28:	int3
   19e29:	int3
   19e2a:	int3
   19e2b:	int3
   19e2c:	int3
   19e2d:	int3
   19e2e:	int3
   19e2f:	int3
   19e30:	sub    rsp,0xd8
   19e37:	test   al,al
   19e39:	je     19e72 <decrypt.4356b9105359e62@@Base+0xb2>
   19e3b:	movaps XMMWORD PTR [rsp+0x50],xmm0
   19e40:	movaps XMMWORD PTR [rsp+0x60],xmm1
   19e45:	movaps XMMWORD PTR [rsp+0x70],xmm2
   19e4a:	movaps XMMWORD PTR [rsp+0x80],xmm3
   19e52:	movaps XMMWORD PTR [rsp+0x90],xmm4
   19e5a:	movaps XMMWORD PTR [rsp+0xa0],xmm5
   19e62:	movaps XMMWORD PTR [rsp+0xb0],xmm6
   19e6a:	movaps XMMWORD PTR [rsp+0xc0],xmm7
   19e72:	mov    QWORD PTR [rsp+0x38],rcx
   19e77:	mov    QWORD PTR [rsp+0x40],r8
   19e7c:	mov    QWORD PTR [rsp+0x48],r9
   19e81:	lea    rax,[rsp+0x20]
   19e86:	mov    QWORD PTR [rsp+0x10],rax
   19e8b:	lea    rax,[rsp+0xe0]
   19e93:	mov    QWORD PTR [rsp+0x8],rax
   19e98:	movabs rax,0x3000000018
   19ea2:	mov    QWORD PTR [rsp],rax
   19ea6:	lea    rcx,[rip+0x6703]        # 205b0 <dlopen@plt+0x3fa0>
   19ead:	mov    r8,rsp
   19eb0:	mov    edx,0x40
   19eb5:	xor    esi,esi
   19eb7:	call   1c360 <__vsprintf_chk@plt>
   19ebc:	add    rsp,0xd8
   19ec3:	ret
   19ec4:	int3
   19ec5:	int3
   19ec6:	int3
   19ec7:	int3
   19ec8:	int3
   19ec9:	int3
   19eca:	int3
   19ecb:	int3
   19ecc:	int3
   19ecd:	int3
   19ece:	int3
   19ecf:	int3
   19ed0:	push   rbx
   19ed1:	sub    rsp,0x10
   19ed5:	mov    rbx,rsi
   19ed8:	mov    rax,QWORD PTR [rip+0x6da1]        # 20c80 <dlopen@plt+0x4670>
   19edf:	call   QWORD PTR [rax+0x30]
   19ee2:	mov    DWORD PTR [rsp+0x4],eax
   19ee6:	cmp    DWORD PTR [rsp+0x4],0x0
   19eeb:	sete   al
   19eee:	test   rbx,rbx
   19ef1:	setne  cl
   19ef4:	and    cl,al
   19ef6:	mov    BYTE PTR [rsp+0x3],cl
   19efa:	mov    esi,0xe18ad185
   19eff:	lea    rax,[rip+0x6dca]        # 20cd0 <dlopen@plt+0x46c0>
   19f06:	mov    ecx,0x5c12db87
   19f0b:	mov    edx,0xfbb7dc21
   19f10:	cmp    esi,0xfbb7dc20
   19f16:	jg     19f40 <decrypt.4356b9105359e62@@Base+0x180>
   19f18:	cmp    esi,0xc13984e4
   19f1e:	je     19f68 <decrypt.4356b9105359e62@@Base+0x1a8>
   19f20:	cmp    esi,0xe18ad185
   19f26:	jne    19f10 <decrypt.4356b9105359e62@@Base+0x150>
   19f28:	cmp    BYTE PTR [rsp+0x3],0x0
   19f2d:	mov    esi,0xfbb7dc21
   19f32:	cmovne esi,ecx
   19f35:	jmp    19f10 <decrypt.4356b9105359e62@@Base+0x150>
   19f37:	nop    WORD PTR [rax+rax*1+0x0]
   19f40:	cmp    esi,0xfbb7dc21
   19f46:	je     19f77 <decrypt.4356b9105359e62@@Base+0x1b7>
   19f48:	cmp    esi,0x5c12db87
   19f4e:	jne    19f10 <decrypt.4356b9105359e62@@Base+0x150>
   19f50:	mov    rsi,QWORD PTR [rbx]
   19f53:	mov    QWORD PTR [rsp+0x8],rsi
   19f58:	cmp    QWORD PTR [rsp+0x8],0x0
   19f5e:	mov    esi,0xc13984e4
   19f63:	cmove  esi,edx
   19f66:	jmp    19f10 <decrypt.4356b9105359e62@@Base+0x150>
   19f68:	mov    rsi,QWORD PTR [rsp+0x8]
   19f6d:	mov    QWORD PTR [rsi],rax
   19f70:	mov    esi,0xfbb7dc21
   19f75:	jmp    19f10 <decrypt.4356b9105359e62@@Base+0x150>
   19f77:	mov    eax,DWORD PTR [rsp+0x4]
   19f7b:	add    rsp,0x10
   19f7f:	pop    rbx
   19f80:	ret
   19f81:	int3
   19f82:	int3
   19f83:	int3
   19f84:	int3
   19f85:	int3
   19f86:	int3
   19f87:	int3
   19f88:	int3
   19f89:	int3
   19f8a:	int3
   19f8b:	int3
   19f8c:	int3
   19f8d:	int3
   19f8e:	int3
   19f8f:	int3
   19f90:	push   rbx
   19f91:	sub    rsp,0x10
   19f95:	mov    rbx,rsi
   19f98:	mov    rax,QWORD PTR [rip+0x6ce1]        # 20c80 <dlopen@plt+0x4670>
   19f9f:	call   QWORD PTR [rax+0x20]
   19fa2:	mov    DWORD PTR [rsp+0x4],eax
   19fa6:	cmp    DWORD PTR [rsp+0x4],0x0
   19fab:	sete   al
   19fae:	test   rbx,rbx
   19fb1:	setne  cl
   19fb4:	and    cl,al
   19fb6:	mov    BYTE PTR [rsp+0x3],cl
   19fba:	mov    esi,0x7805bdfa
   19fbf:	lea    rax,[rip+0x6d0a]        # 20cd0 <dlopen@plt+0x46c0>
   19fc6:	mov    ecx,0xb1997f11
   19fcb:	mov    edx,0x1c5bac0a
   19fd0:	cmp    esi,0x1c5bac09
   19fd6:	jg     19ff0 <decrypt.4356b9105359e62@@Base+0x230>
   19fd8:	cmp    esi,0x947b6890
   19fde:	je     1a00f <decrypt.4356b9105359e62@@Base+0x24f>
   19fe0:	cmp    esi,0xb1997f11
   19fe6:	jne    19fd0 <decrypt.4356b9105359e62@@Base+0x210>
   19fe8:	jmp    1a036 <decrypt.4356b9105359e62@@Base+0x276>
   19fea:	nop    WORD PTR [rax+rax*1+0x0]
   19ff0:	cmp    esi,0x1c5bac0a
   19ff6:	je     1a01e <decrypt.4356b9105359e62@@Base+0x25e>
   19ff8:	cmp    esi,0x7805bdfa
   19ffe:	jne    19fd0 <decrypt.4356b9105359e62@@Base+0x210>
   1a000:	cmp    BYTE PTR [rsp+0x3],0x0
   1a005:	mov    esi,0xb1997f11
   1a00a:	cmovne esi,edx
   1a00d:	jmp    19fd0 <decrypt.4356b9105359e62@@Base+0x210>
   1a00f:	mov    rsi,QWORD PTR [rsp+0x8]
   1a014:	mov    QWORD PTR [rsi],rax
   1a017:	mov    esi,0xb1997f11
   1a01c:	jmp    19fd0 <decrypt.4356b9105359e62@@Base+0x210>
   1a01e:	mov    rsi,QWORD PTR [rbx]
   1a021:	mov    QWORD PTR [rsp+0x8],rsi
   1a026:	cmp    QWORD PTR [rsp+0x8],0x0
   1a02c:	mov    esi,0x947b6890
   1a031:	cmove  esi,ecx
   1a034:	jmp    19fd0 <decrypt.4356b9105359e62@@Base+0x210>
   1a036:	mov    eax,DWORD PTR [rsp+0x4]
   1a03a:	add    rsp,0x10
   1a03e:	pop    rbx
   1a03f:	ret
   1a040:	push   rbp
   1a041:	push   r15
   1a043:	push   r14
   1a045:	push   r13
   1a047:	push   r12
   1a049:	push   rbx
   1a04a:	push   rax
   1a04b:	mov    rbx,rcx
   1a04e:	mov    r14,rdx
   1a051:	mov    r15,rsi
   1a054:	mov    r12,rdi
   1a057:	lea    rdi,[rip+0x6512]        # 20570 <dlopen@plt+0x3f60>
   1a05e:	mov    rsi,rdx
   1a061:	call   1c300 <strcmp@plt>
   1a066:	test   eax,eax
   1a068:	sete   BYTE PTR [rsp+0x7]
   1a06d:	mov    eax,0xde75aa3c
   1a072:	lea    r13,[rip+0x64d7]        # 20550 <dlopen@plt+0x3f40>
   1a079:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a07b:	mov    rax,QWORD PTR [rip+0x6c46]        # 20cc8 <dlopen@plt+0x46b8>
   1a082:	mov    rdi,r12
   1a085:	mov    rsi,r15
   1a088:	mov    rdx,r14
   1a08b:	mov    rcx,rbx
   1a08e:	call   QWORD PTR [rax+0x108]
   1a094:	mov    rbp,rax
   1a097:	mov    eax,0x7ffa4041
   1a09c:	nop    DWORD PTR [rax+0x0]
   1a0a0:	cmp    eax,0x2a6eb57c
   1a0a5:	jle    1a0f0 <decrypt.4356b9105359e62@@Base+0x330>
   1a0a7:	cmp    eax,0x74964d25
   1a0ac:	jg     1a140 <decrypt.4356b9105359e62@@Base+0x380>
   1a0b2:	cmp    eax,0x2a6eb57d
   1a0b7:	je     1a07b <decrypt.4356b9105359e62@@Base+0x2bb>
   1a0b9:	cmp    eax,0x32ed214b
   1a0be:	je     1a1b5 <decrypt.4356b9105359e62@@Base+0x3f5>
   1a0c4:	cmp    eax,0x71ae6438
   1a0c9:	jne    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a0cb:	mov    rdi,r13
   1a0ce:	mov    rsi,rbx
   1a0d1:	call   1c300 <strcmp@plt>
   1a0d6:	test   eax,eax
   1a0d8:	mov    eax,0xe24ecd4
   1a0dd:	mov    ecx,0xa008946b
   1a0e2:	cmove  eax,ecx
   1a0e5:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a0e7:	nop    WORD PTR [rax+rax*1+0x0]
   1a0f0:	cmp    eax,0xce39b7fb
   1a0f5:	jle    1a180 <decrypt.4356b9105359e62@@Base+0x3c0>
   1a0fb:	cmp    eax,0xce39b7fc
   1a100:	je     1a1e2 <decrypt.4356b9105359e62@@Base+0x422>
   1a106:	cmp    eax,0xde75aa3c
   1a10b:	je     1a20f <decrypt.4356b9105359e62@@Base+0x44f>
   1a111:	cmp    eax,0xe24ecd4
   1a116:	jne    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a118:	lea    rdi,[rip+0x6411]        # 20530 <dlopen@plt+0x3f20>
   1a11f:	mov    rsi,r14
   1a122:	call   1c300 <strcmp@plt>
   1a127:	test   eax,eax
   1a129:	mov    eax,0x74964d26
   1a12e:	mov    ecx,0xb0919a1a
   1a133:	cmove  eax,ecx
   1a136:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a13b:	nop    DWORD PTR [rax+rax*1+0x0]
   1a140:	cmp    eax,0x74964d26
   1a145:	je     1a226 <decrypt.4356b9105359e62@@Base+0x466>
   1a14b:	cmp    eax,0x7b88fdb5
   1a150:	jne    1a276 <decrypt.4356b9105359e62@@Base+0x4b6>
   1a156:	lea    rdi,[rip+0x6353]        # 204b0 <dlopen@plt+0x3ea0>
   1a15d:	mov    rsi,rbx
   1a160:	call   1c300 <strcmp@plt>
   1a165:	test   eax,eax
   1a167:	mov    eax,0x2a6eb57d
   1a16c:	mov    ecx,0x32ed214b
   1a171:	cmove  eax,ecx
   1a174:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a179:	nop    DWORD PTR [rax+0x0]
   1a180:	cmp    eax,0xa008946b
   1a185:	je     1a249 <decrypt.4356b9105359e62@@Base+0x489>
   1a18b:	cmp    eax,0xb0919a1a
   1a190:	jne    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a196:	mov    rdi,r13
   1a199:	mov    rsi,rbx
   1a19c:	call   1c300 <strcmp@plt>
   1a1a1:	test   eax,eax
   1a1a3:	mov    eax,0x74964d26
   1a1a8:	mov    ecx,0xce39b7fc
   1a1ad:	cmove  eax,ecx
   1a1b0:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a1b5:	mov    rax,QWORD PTR [rip+0x6b0c]        # 20cc8 <dlopen@plt+0x46b8>
   1a1bc:	mov    rdi,r12
   1a1bf:	mov    rsi,r15
   1a1c2:	mov    rdx,r14
   1a1c5:	mov    rcx,rbx
   1a1c8:	call   QWORD PTR [rax+0x108]
   1a1ce:	mov    rbp,rax
   1a1d1:	mov    QWORD PTR [rip+0x7240],rax        # 21418 <dlopen@plt+0x4e08>
   1a1d8:	mov    eax,0x7ffa4041
   1a1dd:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a1e2:	mov    rax,QWORD PTR [rip+0x6adf]        # 20cc8 <dlopen@plt+0x46b8>
   1a1e9:	mov    rdi,r12
   1a1ec:	mov    rsi,r15
   1a1ef:	mov    rdx,r14
   1a1f2:	mov    rcx,rbx
   1a1f5:	call   QWORD PTR [rax+0x108]
   1a1fb:	mov    rbp,rax
   1a1fe:	mov    QWORD PTR [rip+0x723b],rax        # 21440 <dlopen@plt+0x4e30>
   1a205:	mov    eax,0x7ffa4041
   1a20a:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a20f:	cmp    BYTE PTR [rsp+0x7],0x0
   1a214:	mov    eax,0xe24ecd4
   1a219:	mov    ecx,0x71ae6438
   1a21e:	cmovne eax,ecx
   1a221:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a226:	lea    rdi,[rip+0x62e3]        # 20510 <dlopen@plt+0x3f00>
   1a22d:	mov    rsi,r14
   1a230:	call   1c300 <strcmp@plt>
   1a235:	test   eax,eax
   1a237:	mov    eax,0x2a6eb57d
   1a23c:	mov    ecx,0x7b88fdb5
   1a241:	cmove  eax,ecx
   1a244:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a249:	mov    rax,QWORD PTR [rip+0x6a78]        # 20cc8 <dlopen@plt+0x46b8>
   1a250:	mov    rdi,r12
   1a253:	mov    rsi,r15
   1a256:	mov    rdx,r14
   1a259:	mov    rcx,rbx
   1a25c:	call   QWORD PTR [rax+0x108]
   1a262:	mov    rbp,rax
   1a265:	mov    QWORD PTR [rip+0x71cc],rax        # 21438 <dlopen@plt+0x4e28>
   1a26c:	mov    eax,0x7ffa4041
   1a271:	jmp    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a276:	cmp    eax,0x7ffa4041
   1a27b:	jne    1a0a0 <decrypt.4356b9105359e62@@Base+0x2e0>
   1a281:	mov    rax,rbp
   1a284:	add    rsp,0x8
   1a288:	pop    rbx
   1a289:	pop    r12
   1a28b:	pop    r13
   1a28d:	pop    r14
   1a28f:	pop    r15
   1a291:	pop    rbp
   1a292:	ret
   1a293:	int3
   1a294:	int3
   1a295:	int3
   1a296:	int3
   1a297:	int3
   1a298:	int3
   1a299:	int3
   1a29a:	int3
   1a29b:	int3
   1a29c:	int3
   1a29d:	int3
   1a29e:	int3
   1a29f:	int3
   1a2a0:	push   rbp
   1a2a1:	push   r15
   1a2a3:	push   r14
   1a2a5:	push   r13
   1a2a7:	push   r12
   1a2a9:	push   rbx
   1a2aa:	sub    rsp,0x48
   1a2ae:	mov    ebx,ecx
   1a2b0:	mov    r14,rdx
   1a2b3:	mov    QWORD PTR [rsp+0x20],rsi
   1a2b8:	mov    QWORD PTR [rsp+0x18],rdi
   1a2bd:	movsxd rax,ecx
   1a2c0:	mov    ecx,0x18
   1a2c5:	mul    rcx
   1a2c8:	mov    rcx,0xffffffffffffffff
   1a2cf:	mov    QWORD PTR [rsp+0x40],rax
   1a2d4:	cmovno rcx,rax
   1a2d8:	mov    QWORD PTR [rsp+0x38],rcx
   1a2dd:	mov    eax,0xdbfa7d07
   1a2e2:	xor    r15d,r15d
   1a2e5:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a2e7:	add    r15d,0x1
   1a2eb:	mov    eax,0xdbfa7d07
   1a2f0:	cmp    eax,0xf7ef732f
   1a2f5:	jle    1a330 <decrypt.4356b9105359e62@@Base+0x570>
   1a2f7:	cmp    eax,0x23dd5308
   1a2fc:	jg     1a370 <decrypt.4356b9105359e62@@Base+0x5b0>
   1a2fe:	cmp    eax,0xf7ef7330
   1a303:	je     1a2e7 <decrypt.4356b9105359e62@@Base+0x527>
   1a305:	cmp    eax,0x1779792f
   1a30a:	je     1a3e1 <decrypt.4356b9105359e62@@Base+0x621>
   1a310:	cmp    eax,0x23ab7969
   1a315:	jne    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a317:	mov    rdi,QWORD PTR [rsp+0x8]
   1a31c:	call   1c1e0 <free@plt>
   1a321:	mov    eax,0x1779792f
   1a326:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a328:	nop    DWORD PTR [rax+rax*1+0x0]
   1a330:	cmp    eax,0xaf94fb87
   1a335:	jle    1a3b0 <decrypt.4356b9105359e62@@Base+0x5f0>
   1a337:	cmp    eax,0xaf94fb88
   1a33c:	je     1a3f9 <decrypt.4356b9105359e62@@Base+0x639>
   1a342:	cmp    eax,0xd7b30909
   1a347:	je     1a422 <decrypt.4356b9105359e62@@Base+0x662>
   1a34d:	cmp    eax,0xdbfa7d07
   1a352:	jne    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a354:	cmp    r15d,ebx
   1a357:	mov    eax,0x8bd593da
   1a35c:	mov    ecx,0xd7b30909
   1a361:	cmovl  eax,ecx
   1a364:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a366:	cs nop WORD PTR [rax+rax*1+0x0]
   1a370:	cmp    eax,0x67487bc3
   1a375:	je     1a464 <decrypt.4356b9105359e62@@Base+0x6a4>
   1a37b:	cmp    eax,0x6ca356a5
   1a380:	jne    1a4ea <decrypt.4356b9105359e62@@Base+0x72a>
   1a386:	mov    rax,QWORD PTR [rip+0x693b]        # 20cc8 <dlopen@plt+0x46b8>
   1a38d:	mov    rdi,QWORD PTR [rsp+0x18]
   1a392:	mov    rsi,QWORD PTR [rsp+0x20]
   1a397:	mov    rdx,r14
   1a39a:	mov    ecx,ebx
   1a39c:	call   QWORD PTR [rax+0x6b8]
   1a3a2:	mov    r13d,eax
   1a3a5:	mov    eax,0x23dd5309
   1a3aa:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a3af:	nop
   1a3b0:	cmp    eax,0x8bd593da
   1a3b5:	je     1a4da <decrypt.4356b9105359e62@@Base+0x71a>
   1a3bb:	cmp    eax,0xad276c4d
   1a3c0:	jne    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a3c6:	cmp    r12d,0x2
   1a3ca:	mov    eax,0x23dd5309
   1a3cf:	mov    ecx,0x6ca356a5
   1a3d4:	cmove  eax,ecx
   1a3d7:	mov    r13d,DWORD PTR [rsp+0x10]
   1a3dc:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a3e1:	mov    eax,0xad276c4d
   1a3e6:	mov    r12d,0x1
   1a3ec:	mov    ecx,DWORD PTR [rsp+0x14]
   1a3f0:	mov    DWORD PTR [rsp+0x10],ecx
   1a3f4:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a3f9:	mov    rax,QWORD PTR [rsp+0x30]
   1a3fe:	mov    rsi,QWORD PTR [rax+0x8]
   1a402:	lea    rdi,[rip+0x6067]        # 20470 <dlopen@plt+0x3e60>
   1a409:	call   1c300 <strcmp@plt>
   1a40e:	test   eax,eax
   1a410:	mov    eax,0xf7ef7330
   1a415:	mov    ecx,0x67487bc3
   1a41a:	cmove  eax,ecx
   1a41d:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a422:	movsxd rax,r15d
   1a425:	mov    QWORD PTR [rsp+0x28],rax
   1a42a:	mov    rax,QWORD PTR [rsp+0x28]
   1a42f:	lea    rax,[rax+rax*2]
   1a433:	lea    rax,[r14+rax*8]
   1a437:	mov    QWORD PTR [rsp+0x30],rax
   1a43c:	mov    rax,QWORD PTR [rsp+0x30]
   1a441:	mov    rsi,QWORD PTR [rax]
   1a444:	lea    rdi,[rip+0x6054]        # 2049f <dlopen@plt+0x3e8f>
   1a44b:	call   1c300 <strcmp@plt>
   1a450:	test   eax,eax
   1a452:	mov    eax,0xf7ef7330
   1a457:	mov    ecx,0xaf94fb88
   1a45c:	cmove  eax,ecx
   1a45f:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a464:	mov    rdi,QWORD PTR [rsp+0x38]
   1a469:	call   1c1a0 <malloc@plt>
   1a46e:	mov    QWORD PTR [rsp+0x8],rax
   1a473:	mov    rbp,QWORD PTR [rsp+0x8]
   1a478:	mov    rax,QWORD PTR [rsp+0x8]
   1a47d:	mov    rdi,QWORD PTR [rsp+0x8]
   1a482:	mov    rsi,r14
   1a485:	mov    rdx,QWORD PTR [rsp+0x40]
   1a48a:	call   1c400 <memcpy@plt>
   1a48f:	mov    rax,QWORD PTR [rsp+0x28]
   1a494:	lea    rax,[rax+rax*2]
   1a498:	mov    rcx,QWORD PTR [rbp+rax*8+0x10]
   1a49d:	mov    QWORD PTR [rip+0x6fa4],rcx        # 21448 <dlopen@plt+0x4e38>
   1a4a4:	lea    rcx,[rip+0x1355]        # 1b800 <decrypt.4356b9105359e62@@Base+0x1a40>
   1a4ab:	mov    QWORD PTR [rbp+rax*8+0x10],rcx
   1a4b0:	mov    rax,QWORD PTR [rip+0x6811]        # 20cc8 <dlopen@plt+0x46b8>
   1a4b7:	mov    rdi,QWORD PTR [rsp+0x18]
   1a4bc:	mov    rsi,QWORD PTR [rsp+0x20]
   1a4c1:	mov    rdx,rbp
   1a4c4:	mov    ecx,ebx
   1a4c6:	call   QWORD PTR [rax+0x6b8]
   1a4cc:	mov    DWORD PTR [rsp+0x14],eax
   1a4d0:	mov    eax,0x23ab7969
   1a4d5:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a4da:	mov    eax,0xad276c4d
   1a4df:	mov    r12d,0x2
   1a4e5:	jmp    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a4ea:	cmp    eax,0x23dd5309
   1a4ef:	jne    1a2f0 <decrypt.4356b9105359e62@@Base+0x530>
   1a4f5:	mov    eax,r13d
   1a4f8:	add    rsp,0x48
   1a4fc:	pop    rbx
   1a4fd:	pop    r12
   1a4ff:	pop    r13
   1a501:	pop    r14
   1a503:	pop    r15
   1a505:	pop    rbp
   1a506:	ret
   1a507:	int3
   1a508:	int3
   1a509:	int3
   1a50a:	int3
   1a50b:	int3
   1a50c:	int3
   1a50d:	int3
   1a50e:	int3
   1a50f:	int3
   1a510:	push   rbp
   1a511:	push   r15
   1a513:	push   r14
   1a515:	push   r13
   1a517:	push   r12
   1a519:	push   rbx
   1a51a:	sub    rsp,0x118
   1a521:	mov    QWORD PTR [rsp+0x50],rdx
   1a526:	cmp    QWORD PTR [rip+0x6f0b],rdx        # 21438 <dlopen@plt+0x4e28>
   1a52d:	sete   BYTE PTR [rsp+0x7]
   1a532:	mov    r12,rcx
   1a535:	mov    QWORD PTR [rsp+0x60],rsi
   1a53a:	mov    rbx,rdi
   1a53d:	mov    eax,0x695c0b2b
   1a542:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a544:	mov    rax,QWORD PTR [rip+0x677d]        # 20cc8 <dlopen@plt+0x46b8>
   1a54b:	mov    rdi,rbx
   1a54e:	mov    rsi,QWORD PTR [rsp+0x60]
   1a553:	mov    rdx,QWORD PTR [rsp+0x50]
   1a558:	mov    rcx,r12
   1a55b:	call   QWORD PTR [rax+0x190]
   1a561:	mov    DWORD PTR [rsp+0x10],eax
   1a565:	mov    eax,0xd175e273
   1a56a:	nop    WORD PTR [rax+rax*1+0x0]
   1a570:	cmp    eax,0x11441233
   1a575:	jg     1a620 <decrypt.4356b9105359e62@@Base+0x860>
   1a57b:	cmp    eax,0xf0e8fd62
   1a580:	jg     1a6c0 <decrypt.4356b9105359e62@@Base+0x900>
   1a586:	cmp    eax,0xe1346668
   1a58b:	jle    1a767 <decrypt.4356b9105359e62@@Base+0x9a7>
   1a591:	cmp    eax,0xe842c53f
   1a596:	jg     1a91b <decrypt.4356b9105359e62@@Base+0xb5b>
   1a59c:	cmp    eax,0xe1346669
   1a5a1:	je     1aa1d <decrypt.4356b9105359e62@@Base+0xc5d>
   1a5a7:	cmp    eax,0xe6f957da
   1a5ac:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a5ae:	mov    eax,DWORD PTR [r13+0x0]
   1a5b2:	mov    DWORD PTR [rsp+0x68],eax
   1a5b6:	mov    rax,QWORD PTR [rsp+0x78]
   1a5bb:	lea    rdi,[rsp+0xc8]
   1a5c3:	mov    QWORD PTR [rsp+0x80],rdi
   1a5cb:	mov    rax,QWORD PTR [rsp+0x80]
   1a5d3:	mov    rdx,QWORD PTR [rsp+0xa0]
   1a5db:	mov    rsi,rbx
   1a5de:	call   ab80 <decrypt.ede4d84b1e2999a4@@Base+0x60>
   1a5e3:	mov    rax,QWORD PTR [rip+0x66de]        # 20cc8 <dlopen@plt+0x46b8>
   1a5ea:	mov    rdi,rbx
   1a5ed:	mov    rsi,QWORD PTR [rsp+0x60]
   1a5f2:	mov    rdx,QWORD PTR [rsp+0x50]
   1a5f7:	mov    rcx,r12
   1a5fa:	call   QWORD PTR [rax+0x190]
   1a600:	mov    DWORD PTR [rsp+0x24],eax
   1a604:	cmp    DWORD PTR [rsp+0x24],0x0
   1a609:	mov    eax,0xe930369d
   1a60e:	mov    ecx,0xfaff086e
   1a613:	cmove  eax,ecx
   1a616:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a61b:	nop    DWORD PTR [rax+rax*1+0x0]
   1a620:	cmp    eax,0x3c7be67e
   1a625:	jg     1a720 <decrypt.4356b9105359e62@@Base+0x960>
   1a62b:	cmp    eax,0x1da91fc7
   1a630:	jle    1a79a <decrypt.4356b9105359e62@@Base+0x9da>
   1a636:	cmp    eax,0x2a089d81
   1a63b:	jg     1a952 <decrypt.4356b9105359e62@@Base+0xb92>
   1a641:	cmp    eax,0x1da91fc8
   1a646:	je     1aa38 <decrypt.4356b9105359e62@@Base+0xc78>
   1a64c:	cmp    eax,0x291f22f6
   1a651:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a657:	lea    rcx,[rsp+0x100]
   1a65f:	mov    QWORD PTR [rsp+0x70],rcx
   1a664:	mov    rax,QWORD PTR [rsp+0x70]
   1a669:	mov    QWORD PTR [rsp+0x38],rcx
   1a66e:	mov    rax,QWORD PTR [rsp+0x38]
   1a673:	mov    QWORD PTR [rsp+0x78],rax
   1a678:	mov    rax,QWORD PTR [rsp+0x78]
   1a67d:	mov    rcx,QWORD PTR [r12+0x10]
   1a682:	mov    QWORD PTR [rax+0x10],rcx
   1a686:	movups xmm0,XMMWORD PTR [r12]
   1a68b:	movups XMMWORD PTR [rax],xmm0
   1a68e:	mov    rax,QWORD PTR [rsp+0x38]
   1a693:	mov    QWORD PTR [rsp+0x58],rax
   1a698:	mov    rax,QWORD PTR [rsp+0x58]
   1a69d:	mov    eax,DWORD PTR [rax]
   1a69f:	mov    DWORD PTR [rsp+0x1c],eax
   1a6a3:	mov    eax,DWORD PTR [rsp+0x1c]
   1a6a7:	cmp    eax,0x29
   1a6aa:	mov    eax,0x60616d22
   1a6af:	mov    ecx,0xe842c540
   1a6b4:	cmovb  eax,ecx
   1a6b7:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a6bc:	nop    DWORD PTR [rax+0x0]
   1a6c0:	cmp    eax,0xfd0457f9
   1a6c5:	jle    1a7d9 <decrypt.4356b9105359e62@@Base+0xa19>
   1a6cb:	cmp    eax,0x78bb879
   1a6d0:	jg     1a983 <decrypt.4356b9105359e62@@Base+0xbc3>
   1a6d6:	cmp    eax,0xfd0457fa
   1a6db:	je     1aa63 <decrypt.4356b9105359e62@@Base+0xca3>
   1a6e1:	cmp    eax,0xfe6cc4e1
   1a6e6:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a6ec:	mov    rax,QWORD PTR [r14]
   1a6ef:	mov    QWORD PTR [rsp+0xa8],rax
   1a6f7:	mov    rax,QWORD PTR [rsp+0x40]
   1a6fc:	mov    eax,DWORD PTR [rax]
   1a6fe:	mov    DWORD PTR [rsp+0x2c],eax
   1a702:	mov    eax,DWORD PTR [rsp+0x2c]
   1a706:	cmp    eax,0x29
   1a709:	mov    eax,0x6888ee85
   1a70e:	mov    ecx,0xc79cfbe
   1a713:	cmovb  eax,ecx
   1a716:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a71b:	nop    DWORD PTR [rax+rax*1+0x0]
   1a720:	cmp    eax,0x60616d21
   1a725:	jle    1a892 <decrypt.4356b9105359e62@@Base+0xad2>
   1a72b:	cmp    eax,0x695c0b2a
   1a730:	jg     1a9bf <decrypt.4356b9105359e62@@Base+0xbff>
   1a736:	cmp    eax,0x60616d22
   1a73b:	je     1aa84 <decrypt.4356b9105359e62@@Base+0xcc4>
   1a741:	cmp    eax,0x6888ee85
   1a746:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a74c:	mov    rax,QWORD PTR [rsp+0x8]
   1a751:	mov    r15,QWORD PTR [rax+0x8]
   1a755:	lea    rcx,[r15+0x8]
   1a759:	mov    QWORD PTR [rax+0x8],rcx
   1a75d:	mov    eax,0x1da91fc8
   1a762:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a767:	cmp    eax,0xd175e272
   1a76c:	jg     1a9ec <decrypt.4356b9105359e62@@Base+0xc2c>
   1a772:	cmp    eax,0x8bcc11a9
   1a777:	je     1aa9f <decrypt.4356b9105359e62@@Base+0xcdf>
   1a77d:	cmp    eax,0xac6eb60b
   1a782:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a788:	mov    eax,0xfc973216
   1a78d:	mov    DWORD PTR [rsp+0x18],0x22
   1a795:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a79a:	cmp    eax,0x11441234
   1a79f:	je     1aac5 <decrypt.4356b9105359e62@@Base+0xd05>
   1a7a5:	cmp    eax,0x1b5b926d
   1a7aa:	je     1aaf5 <decrypt.4356b9105359e62@@Base+0xd35>
   1a7b0:	cmp    eax,0x1cc02704
   1a7b5:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a7bb:	mov    rax,QWORD PTR [rsp+0x50]
   1a7c0:	cmp    QWORD PTR [rip+0x6c79],rax        # 21440 <dlopen@plt+0x4e30>
   1a7c7:	mov    eax,0x3c7be67f
   1a7cc:	mov    ecx,0x2a089d82
   1a7d1:	cmove  eax,ecx
   1a7d4:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a7d9:	cmp    eax,0xf0e8fd63
   1a7de:	je     1ab92 <decrypt.4356b9105359e62@@Base+0xdd2>
   1a7e4:	cmp    eax,0xfaff086e
   1a7e9:	je     1aba6 <decrypt.4356b9105359e62@@Base+0xde6>
   1a7ef:	cmp    eax,0xfc973216
   1a7f4:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a7fa:	mov    rcx,QWORD PTR [rsp+0xc0]
   1a802:	mov    esi,DWORD PTR [rsp+0x6c]
   1a806:	mov    rdi,rbx
   1a809:	lea    rdx,[rip+0x5c4f]        # 2045f <dlopen@plt+0x3e4f>
   1a810:	mov    r8d,DWORD PTR [rsp+0x18]
   1a815:	call   13420 <decrypt.b4aadfab661ad7df@@Base+0xfb0>
   1a81a:	mov    rax,QWORD PTR [rsp+0xc0]
   1a822:	mov    QWORD PTR [rsp+0x48],rax
   1a827:	cmp    QWORD PTR [rsp+0x48],0x0
   1a82d:	setne  BYTE PTR [rsp+0x6]
   1a832:	mov    eax,0x14dfa77c
   1a837:	nop    WORD PTR [rax+rax*1+0x0]
   1a840:	cmp    eax,0x8697d86d
   1a845:	je     1abb8 <decrypt.4356b9105359e62@@Base+0xdf8>
   1a84b:	cmp    eax,0x600fb363
   1a850:	je     1a86d <decrypt.4356b9105359e62@@Base+0xaad>
   1a852:	cmp    eax,0x14dfa77c
   1a857:	jne    1a840 <decrypt.4356b9105359e62@@Base+0xa80>
   1a859:	cmp    BYTE PTR [rsp+0x6],0x0
   1a85e:	mov    eax,0x8697d86d
   1a863:	mov    ecx,0x600fb363
   1a868:	cmovne eax,ecx
   1a86b:	jmp    1a840 <decrypt.4356b9105359e62@@Base+0xa80>
   1a86d:	mov    rdi,QWORD PTR [rsp+0xb0]
   1a875:	mov    rsi,QWORD PTR [rsp+0xb8]
   1a87d:	mov    rdx,QWORD PTR [rsp+0x48]
   1a882:	mov    rax,QWORD PTR [rdi]
   1a885:	call   QWORD PTR [rax+0x550]
   1a88b:	mov    eax,0x8697d86d
   1a890:	jmp    1a840 <decrypt.4356b9105359e62@@Base+0xa80>
   1a892:	cmp    eax,0x3c7be67f
   1a897:	je     1a544 <decrypt.4356b9105359e62@@Base+0x784>
   1a89d:	cmp    eax,0x561809c4
   1a8a2:	je     1abda <decrypt.4356b9105359e62@@Base+0xe1a>
   1a8a8:	cmp    eax,0x5d322dca
   1a8ad:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a8b3:	mov    rax,QWORD PTR [rsp+0x90]
   1a8bb:	lea    rdi,[rsp+0xb0]
   1a8c3:	mov    QWORD PTR [rsp+0x98],rdi
   1a8cb:	mov    rax,QWORD PTR [rsp+0x98]
   1a8d3:	mov    rdx,QWORD PTR [rsp+0xa8]
   1a8db:	mov    rsi,rbx
   1a8de:	call   ab80 <decrypt.ede4d84b1e2999a4@@Base+0x60>
   1a8e3:	mov    rax,QWORD PTR [rip+0x63de]        # 20cc8 <dlopen@plt+0x46b8>
   1a8ea:	mov    rdi,rbx
   1a8ed:	mov    rsi,QWORD PTR [rsp+0x60]
   1a8f2:	mov    rdx,QWORD PTR [rsp+0x50]
   1a8f7:	mov    rcx,r12
   1a8fa:	call   QWORD PTR [rax+0x190]
   1a900:	mov    DWORD PTR [rsp+0x34],eax
   1a904:	cmp    DWORD PTR [rsp+0x34],0x0
   1a909:	mov    eax,0x6a50aa91
   1a90e:	mov    ecx,0x78bb87a
   1a913:	cmove  eax,ecx
   1a916:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a91b:	cmp    eax,0xe842c540
   1a920:	je     1abec <decrypt.4356b9105359e62@@Base+0xe2c>
   1a926:	cmp    eax,0xe930369d
   1a92b:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a931:	mov    eax,DWORD PTR [rsp+0x24]
   1a935:	cmp    eax,0x11
   1a938:	mov    eax,0x1b5b926d
   1a93d:	mov    ecx,0x561809c4
   1a942:	cmove  eax,ecx
   1a945:	mov    DWORD PTR [rsp+0x14],0x2
   1a94d:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a952:	cmp    eax,0x2a089d82
   1a957:	je     1ac12 <decrypt.4356b9105359e62@@Base+0xe52>
   1a95d:	cmp    eax,0x3919de8d
   1a962:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a968:	mov    rax,QWORD PTR [rsp+0x38]
   1a96d:	mov    r13,QWORD PTR [rax+0x8]
   1a971:	lea    rcx,[r13+0x8]
   1a975:	mov    QWORD PTR [rax+0x8],rcx
   1a979:	mov    eax,0xe6f957da
   1a97e:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a983:	cmp    eax,0x78bb87a
   1a988:	je     1ac83 <decrypt.4356b9105359e62@@Base+0xec3>
   1a98e:	cmp    eax,0xc79cfbe
   1a993:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a999:	mov    rax,QWORD PTR [rsp+0x8]
   1a99e:	movsxd r15,DWORD PTR [rsp+0x2c]
   1a9a3:	add    r15,QWORD PTR [rax+0x10]
   1a9a7:	mov    eax,DWORD PTR [rsp+0x2c]
   1a9ab:	add    eax,0x8
   1a9ae:	mov    rcx,QWORD PTR [rsp+0x40]
   1a9b3:	mov    DWORD PTR [rcx],eax
   1a9b5:	mov    eax,0x1da91fc8
   1a9ba:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a9bf:	cmp    eax,0x6a50aa91
   1a9c4:	je     1ac95 <decrypt.4356b9105359e62@@Base+0xed5>
   1a9ca:	cmp    eax,0x695c0b2b
   1a9cf:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a9d5:	cmp    BYTE PTR [rsp+0x7],0x0
   1a9da:	mov    eax,0x1cc02704
   1a9df:	mov    ecx,0x291f22f6
   1a9e4:	cmovne eax,ecx
   1a9e7:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1a9ec:	cmp    eax,0xd843741e
   1a9f1:	jne    1acd5 <decrypt.4356b9105359e62@@Base+0xf15>
   1a9f7:	mov    rax,QWORD PTR [rsp+0x38]
   1a9fc:	movsxd r13,DWORD PTR [rsp+0x20]
   1aa01:	add    r13,QWORD PTR [rax+0x10]
   1aa05:	mov    eax,DWORD PTR [rsp+0x20]
   1aa09:	add    eax,0x8
   1aa0c:	mov    rcx,QWORD PTR [rsp+0x58]
   1aa11:	mov    DWORD PTR [rcx],eax
   1aa13:	mov    eax,0xe6f957da
   1aa18:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1aa1d:	mov    rax,QWORD PTR [rsp+0x8]
   1aa22:	mov    r14,QWORD PTR [rax+0x8]
   1aa26:	lea    rcx,[r14+0x8]
   1aa2a:	mov    QWORD PTR [rax+0x8],rcx
   1aa2e:	mov    eax,0xfe6cc4e1
   1aa33:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1aa38:	mov    eax,DWORD PTR [r15]
   1aa3b:	mov    DWORD PTR [rsp+0x6c],eax
   1aa3f:	mov    rax,QWORD PTR [rsp+0x40]
   1aa44:	mov    eax,DWORD PTR [rax]
   1aa46:	mov    DWORD PTR [rsp+0x30],eax
   1aa4a:	mov    eax,DWORD PTR [rsp+0x30]
   1aa4e:	cmp    eax,0x29
   1aa51:	mov    eax,0xf0e8fd63
   1aa56:	mov    ecx,0xfd0457fa
   1aa5b:	cmovb  eax,ecx
   1aa5e:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1aa63:	mov    rax,QWORD PTR [rsp+0x8]
   1aa68:	mov    eax,DWORD PTR [rsp+0x30]
   1aa6c:	mov    eax,DWORD PTR [rsp+0x30]
   1aa70:	add    eax,0x8
   1aa73:	mov    rcx,QWORD PTR [rsp+0x40]
   1aa78:	mov    DWORD PTR [rcx],eax
   1aa7a:	mov    eax,0x5d322dca
   1aa7f:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1aa84:	mov    rax,QWORD PTR [rsp+0x38]
   1aa89:	mov    rbp,QWORD PTR [rax+0x8]
   1aa8d:	lea    rcx,[rbp+0x8]
   1aa91:	mov    QWORD PTR [rax+0x8],rcx
   1aa95:	mov    eax,0x11441234
   1aa9a:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1aa9f:	mov    rax,QWORD PTR [rsp+0x8]
   1aaa4:	movsxd r14,DWORD PTR [rsp+0x28]
   1aaa9:	add    r14,QWORD PTR [rax+0x10]
   1aaad:	mov    eax,DWORD PTR [rsp+0x28]
   1aab1:	add    eax,0x8
   1aab4:	mov    rcx,QWORD PTR [rsp+0x40]
   1aab9:	mov    DWORD PTR [rcx],eax
   1aabb:	mov    eax,0xfe6cc4e1
   1aac0:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1aac5:	mov    rax,QWORD PTR [rbp+0x0]
   1aac9:	mov    QWORD PTR [rsp+0xa0],rax
   1aad1:	mov    rax,QWORD PTR [rsp+0x58]
   1aad6:	mov    eax,DWORD PTR [rax]
   1aad8:	mov    DWORD PTR [rsp+0x20],eax
   1aadc:	mov    eax,DWORD PTR [rsp+0x20]
   1aae0:	cmp    eax,0x29
   1aae3:	mov    eax,0x3919de8d
   1aae8:	mov    ecx,0xd843741e
   1aaed:	cmovb  eax,ecx
   1aaf0:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1aaf5:	mov    rcx,QWORD PTR [rsp+0xd8]
   1aafd:	mov    esi,DWORD PTR [rsp+0x68]
   1ab01:	mov    rdi,rbx
   1ab04:	lea    rdx,[rip+0x5959]        # 20464 <dlopen@plt+0x3e54>
   1ab0b:	mov    r8d,DWORD PTR [rsp+0x14]
   1ab10:	call   13420 <decrypt.b4aadfab661ad7df@@Base+0xfb0>
   1ab15:	mov    rax,QWORD PTR [rsp+0xd8]
   1ab1d:	mov    QWORD PTR [rsp+0x48],rax
   1ab22:	cmp    QWORD PTR [rsp+0x48],0x0
   1ab28:	setne  BYTE PTR [rsp+0x6]
   1ab2d:	mov    eax,0x14dfa77c
   1ab32:	cs nop WORD PTR [rax+rax*1+0x0]
   1ab3c:	nop    DWORD PTR [rax+0x0]
   1ab40:	cmp    eax,0x8697d86d
   1ab45:	je     1acb6 <decrypt.4356b9105359e62@@Base+0xef6>
   1ab4b:	cmp    eax,0x600fb363
   1ab50:	je     1ab6d <decrypt.4356b9105359e62@@Base+0xdad>
   1ab52:	cmp    eax,0x14dfa77c
   1ab57:	jne    1ab40 <decrypt.4356b9105359e62@@Base+0xd80>
   1ab59:	cmp    BYTE PTR [rsp+0x6],0x0
   1ab5e:	mov    eax,0x8697d86d
   1ab63:	mov    ecx,0x600fb363
   1ab68:	cmovne eax,ecx
   1ab6b:	jmp    1ab40 <decrypt.4356b9105359e62@@Base+0xd80>
   1ab6d:	mov    rdi,QWORD PTR [rsp+0xc8]
   1ab75:	mov    rsi,QWORD PTR [rsp+0xd0]
   1ab7d:	mov    rdx,QWORD PTR [rsp+0x48]
   1ab82:	mov    rax,QWORD PTR [rdi]
   1ab85:	call   QWORD PTR [rax+0x550]
   1ab8b:	mov    eax,0x8697d86d
   1ab90:	jmp    1ab40 <decrypt.4356b9105359e62@@Base+0xd80>
   1ab92:	mov    rax,QWORD PTR [rsp+0x8]
   1ab97:	add    QWORD PTR [rax+0x8],0x8
   1ab9c:	mov    eax,0x5d322dca
   1aba1:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1aba6:	mov    eax,0x1b5b926d
   1abab:	mov    DWORD PTR [rsp+0x14],0x1
   1abb3:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1abb8:	mov    rax,QWORD PTR [rsp+0x98]
   1abc0:	mov    rax,QWORD PTR [rsp+0x88]
   1abc8:	mov    eax,0xd175e273
   1abcd:	mov    ecx,DWORD PTR [rsp+0x34]
   1abd1:	mov    DWORD PTR [rsp+0x10],ecx
   1abd5:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1abda:	mov    eax,0x1b5b926d
   1abdf:	mov    DWORD PTR [rsp+0x14],0x22
   1abe7:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1abec:	mov    rax,QWORD PTR [rsp+0x38]
   1abf1:	movsxd rbp,DWORD PTR [rsp+0x1c]
   1abf6:	add    rbp,QWORD PTR [rax+0x10]
   1abfa:	mov    eax,DWORD PTR [rsp+0x1c]
   1abfe:	add    eax,0x8
   1ac01:	mov    rcx,QWORD PTR [rsp+0x58]
   1ac06:	mov    DWORD PTR [rcx],eax
   1ac08:	mov    eax,0x11441234
   1ac0d:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1ac12:	lea    rcx,[rsp+0xe0]
   1ac1a:	mov    QWORD PTR [rsp+0x88],rcx
   1ac22:	mov    rax,QWORD PTR [rsp+0x88]
   1ac2a:	mov    QWORD PTR [rsp+0x8],rcx
   1ac2f:	mov    rax,QWORD PTR [rsp+0x8]
   1ac34:	mov    QWORD PTR [rsp+0x90],rax
   1ac3c:	mov    rax,QWORD PTR [rsp+0x90]
   1ac44:	mov    rcx,QWORD PTR [r12+0x10]
   1ac49:	mov    QWORD PTR [rax+0x10],rcx
   1ac4d:	movups xmm0,XMMWORD PTR [r12]
   1ac52:	movups XMMWORD PTR [rax],xmm0
   1ac55:	mov    rax,QWORD PTR [rsp+0x8]
   1ac5a:	mov    QWORD PTR [rsp+0x40],rax
   1ac5f:	mov    rax,QWORD PTR [rsp+0x40]
   1ac64:	mov    eax,DWORD PTR [rax]
   1ac66:	mov    DWORD PTR [rsp+0x28],eax
   1ac6a:	mov    eax,DWORD PTR [rsp+0x28]
   1ac6e:	cmp    eax,0x29
   1ac71:	mov    eax,0xe1346669
   1ac76:	mov    ecx,0x8bcc11a9
   1ac7b:	cmovb  eax,ecx
   1ac7e:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1ac83:	mov    eax,0xfc973216
   1ac88:	mov    DWORD PTR [rsp+0x18],0x1
   1ac90:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1ac95:	mov    eax,DWORD PTR [rsp+0x34]
   1ac99:	cmp    eax,0x11
   1ac9c:	mov    eax,0xfc973216
   1aca1:	mov    ecx,0xac6eb60b
   1aca6:	cmove  eax,ecx
   1aca9:	mov    DWORD PTR [rsp+0x18],0x2
   1acb1:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1acb6:	mov    rax,QWORD PTR [rsp+0x80]
   1acbe:	mov    rax,QWORD PTR [rsp+0x70]
   1acc3:	mov    eax,0xd175e273
   1acc8:	mov    ecx,DWORD PTR [rsp+0x24]
   1accc:	mov    DWORD PTR [rsp+0x10],ecx
   1acd0:	jmp    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1acd5:	cmp    eax,0xd175e273
   1acda:	jne    1a570 <decrypt.4356b9105359e62@@Base+0x7b0>
   1ace0:	mov    eax,DWORD PTR [rsp+0x10]
   1ace4:	add    rsp,0x118
   1aceb:	pop    rbx
   1acec:	pop    r12
   1acee:	pop    r13
   1acf0:	pop    r14
   1acf2:	pop    r15
   1acf4:	pop    rbp
   1acf5:	ret
   1acf6:	int3
   1acf7:	int3
   1acf8:	int3
   1acf9:	int3
   1acfa:	int3
   1acfb:	int3
   1acfc:	int3
   1acfd:	int3
   1acfe:	int3
   1acff:	int3
   1ad00:	push   rbp
   1ad01:	push   r15
   1ad03:	push   r14
   1ad05:	push   r13
   1ad07:	push   r12
   1ad09:	push   rbx
   1ad0a:	sub    rsp,0x108
   1ad11:	mov    rbp,rdx
   1ad14:	cmp    QWORD PTR [rip+0x66fd],rdx        # 21418 <dlopen@plt+0x4e08>
   1ad1b:	sete   BYTE PTR [rsp+0x16]
   1ad20:	mov    QWORD PTR [rsp+0x60],rcx
   1ad25:	mov    r12,rsi
   1ad28:	mov    rbx,rdi
   1ad2b:	mov    eax,0xc913cb17
   1ad30:	mov    r13d,0x600fb363
   1ad36:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1ad38:	mov    rax,QWORD PTR [rsp+0x90]
   1ad40:	mov    rax,QWORD PTR [rsp+0x80]
   1ad48:	mov    eax,0x82b6eb34
   1ad4d:	mov    rcx,QWORD PTR [rsp+0x40]
   1ad52:	mov    QWORD PTR [rsp+0x70],rcx
   1ad57:	nop    WORD PTR [rax+rax*1+0x0]
   1ad60:	cmp    eax,0xe601d3b6
   1ad65:	jg     1add0 <decrypt.4356b9105359e62@@Base+0x1010>
   1ad67:	cmp    eax,0xa339e50d
   1ad6c:	jg     1ae40 <decrypt.4356b9105359e62@@Base+0x1080>
   1ad72:	cmp    eax,0x97c256de
   1ad77:	jg     1af01 <decrypt.4356b9105359e62@@Base+0x1141>
   1ad7d:	cmp    eax,0x888d15f7
   1ad82:	jle    1b0da <decrypt.4356b9105359e62@@Base+0x131a>
   1ad88:	cmp    eax,0x888d15f8
   1ad8d:	je     1b3d5 <decrypt.4356b9105359e62@@Base+0x1615>
   1ad93:	cmp    eax,0x8ec66355
   1ad98:	je     1b3e8 <decrypt.4356b9105359e62@@Base+0x1628>
   1ad9e:	cmp    eax,0x96ed9a53
   1ada3:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1ada5:	mov    rax,QWORD PTR [rbx]
   1ada8:	mov    rdi,rbx
   1adab:	call   QWORD PTR [rax+0x720]
   1adb1:	test   al,al
   1adb3:	mov    eax,0xda75bfd2
   1adb8:	mov    ecx,0x97cae579
   1adbd:	cmove  eax,ecx
   1adc0:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1adc2:	cs nop WORD PTR [rax+rax*1+0x0]
   1adcc:	nop    DWORD PTR [rax+0x0]
   1add0:	cmp    eax,0x2b62315b
   1add5:	jg     1aea0 <decrypt.4356b9105359e62@@Base+0x10e0>
   1addb:	cmp    eax,0x7fe5752
   1ade0:	jg     1af51 <decrypt.4356b9105359e62@@Base+0x1191>
   1ade6:	cmp    eax,0xf40ec8bc
   1adeb:	jle    1b11f <decrypt.4356b9105359e62@@Base+0x135f>
   1adf1:	cmp    eax,0xf40ec8bd
   1adf6:	je     1b3fb <decrypt.4356b9105359e62@@Base+0x163b>
   1adfc:	cmp    eax,0xf5837702
   1ae01:	je     1b425 <decrypt.4356b9105359e62@@Base+0x1665>
   1ae07:	cmp    eax,0x3711390
   1ae0c:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1ae12:	mov    eax,DWORD PTR [rsp+0x5c]
   1ae16:	cmp    eax,0x11
   1ae19:	mov    eax,0x2e2b3186
   1ae1e:	mov    ecx,0xdc0524b0
   1ae23:	cmove  eax,ecx
   1ae26:	mov    r14d,0x2
   1ae2c:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1ae31:	cs nop WORD PTR [rax+rax*1+0x0]
   1ae3b:	nop    DWORD PTR [rax+rax*1+0x0]
   1ae40:	cmp    eax,0xc913cb16
   1ae45:	jg     1afed <decrypt.4356b9105359e62@@Base+0x122d>
   1ae4b:	cmp    eax,0xb1a387b9
   1ae50:	jle    1b169 <decrypt.4356b9105359e62@@Base+0x13a9>
   1ae56:	cmp    eax,0xb1a387ba
   1ae5b:	je     1b444 <decrypt.4356b9105359e62@@Base+0x1684>
   1ae61:	cmp    eax,0xb4d5b57d
   1ae66:	je     1b457 <decrypt.4356b9105359e62@@Base+0x1697>
   1ae6c:	cmp    eax,0xc87a7f5d
   1ae71:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1ae77:	mov    rax,QWORD PTR [rsp]
   1ae7b:	mov    eax,DWORD PTR [rsp+0x3c]
   1ae7f:	mov    eax,DWORD PTR [rsp+0x3c]
   1ae83:	add    eax,0x8
   1ae86:	mov    rcx,QWORD PTR [rsp+0x8]
   1ae8b:	mov    DWORD PTR [rcx],eax
   1ae8d:	mov    eax,0xb4d5b57d
   1ae92:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1ae97:	nop    WORD PTR [rax+rax*1+0x0]
   1aea0:	cmp    eax,0x41037027
   1aea5:	jg     1b08e <decrypt.4356b9105359e62@@Base+0x12ce>
   1aeab:	cmp    eax,0x309f35d0
   1aeb0:	jle    1b1a3 <decrypt.4356b9105359e62@@Base+0x13e3>
   1aeb6:	cmp    eax,0x309f35d1
   1aebb:	je     1b4e7 <decrypt.4356b9105359e62@@Base+0x1727>
   1aec1:	cmp    eax,0x378e0839
   1aec6:	je     1b507 <decrypt.4356b9105359e62@@Base+0x1747>
   1aecc:	cmp    eax,0x3dae0fdf
   1aed1:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1aed7:	mov    rax,QWORD PTR [rip+0x5dea]        # 20cc8 <dlopen@plt+0x46b8>
   1aede:	mov    rdi,rbx
   1aee1:	mov    rsi,r12
   1aee4:	mov    rdx,rbp
   1aee7:	mov    rcx,QWORD PTR [rsp+0x60]
   1aeec:	call   QWORD PTR [rax+0x118]
   1aef2:	mov    QWORD PTR [rsp+0x70],rax
   1aef7:	mov    eax,0x82b6eb34
   1aefc:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1af01:	cmp    eax,0x985f5e95
   1af06:	jle    1b1e1 <decrypt.4356b9105359e62@@Base+0x1421>
   1af0c:	cmp    eax,0x985f5e96
   1af11:	je     1b53c <decrypt.4356b9105359e62@@Base+0x177c>
   1af17:	cmp    eax,0x98898e9c
   1af1c:	je     1b55c <decrypt.4356b9105359e62@@Base+0x179c>
   1af22:	cmp    eax,0x9912ff61
   1af27:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1af2d:	mov    rax,QWORD PTR [rsp+0x8]
   1af32:	mov    eax,DWORD PTR [rax]
   1af34:	mov    DWORD PTR [rsp+0x2c],eax
   1af38:	mov    eax,DWORD PTR [rsp+0x2c]
   1af3c:	cmp    eax,0x29
   1af3f:	mov    eax,0x888d15f8
   1af44:	mov    ecx,0x309f35d1
   1af49:	cmovb  eax,ecx
   1af4c:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1af51:	cmp    eax,0xca84aa0
   1af56:	jle    1b201 <decrypt.4356b9105359e62@@Base+0x1441>
   1af5c:	cmp    eax,0xca84aa1
   1af61:	je     1b56f <decrypt.4356b9105359e62@@Base+0x17af>
   1af67:	cmp    eax,0x178b3eac
   1af6c:	je     1b593 <decrypt.4356b9105359e62@@Base+0x17d3>
   1af72:	cmp    eax,0x18c4e03d
   1af77:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1af7d:	lea    rcx,[rsp+0xf0]
   1af85:	mov    QWORD PTR [rsp+0x80],rcx
   1af8d:	mov    rax,QWORD PTR [rsp+0x80]
   1af95:	mov    QWORD PTR [rsp],rcx
   1af99:	mov    rax,QWORD PTR [rsp]
   1af9d:	mov    QWORD PTR [rsp+0x88],rax
   1afa5:	mov    rax,QWORD PTR [rsp+0x88]
   1afad:	mov    rdx,QWORD PTR [rsp+0x60]
   1afb2:	mov    rcx,QWORD PTR [rdx+0x10]
   1afb6:	mov    QWORD PTR [rax+0x10],rcx
   1afba:	movups xmm0,XMMWORD PTR [rdx]
   1afbd:	movups XMMWORD PTR [rax],xmm0
   1afc0:	mov    rax,QWORD PTR [rsp]
   1afc4:	mov    QWORD PTR [rsp+0x8],rax
   1afc9:	mov    rax,QWORD PTR [rsp+0x8]
   1afce:	mov    eax,DWORD PTR [rax]
   1afd0:	mov    DWORD PTR [rsp+0x20],eax
   1afd4:	mov    eax,DWORD PTR [rsp+0x20]
   1afd8:	cmp    eax,0x29
   1afdb:	mov    eax,0xf5837702
   1afe0:	mov    ecx,0xf40ec8bd
   1afe5:	cmovb  eax,ecx
   1afe8:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1afed:	cmp    eax,0xda75bfd1
   1aff2:	jle    1b37b <decrypt.4356b9105359e62@@Base+0x15bb>
   1aff8:	cmp    eax,0xda75bfd2
   1affd:	je     1b5b3 <decrypt.4356b9105359e62@@Base+0x17f3>
   1b003:	cmp    eax,0xdc0524b0
   1b008:	je     1b5c9 <decrypt.4356b9105359e62@@Base+0x1809>
   1b00e:	cmp    eax,0xe179cb6e
   1b013:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b019:	mov    rax,QWORD PTR [rsp+0xe8]
   1b021:	mov    QWORD PTR [rsp+0x48],rax
   1b026:	cmp    QWORD PTR [rsp+0x48],0x0
   1b02c:	setne  BYTE PTR [rsp+0x18]
   1b031:	mov    eax,0x14dfa77c
   1b036:	cs nop WORD PTR [rax+rax*1+0x0]
   1b040:	cmp    eax,0x8697d86d
   1b045:	je     1b5d9 <decrypt.4356b9105359e62@@Base+0x1819>
   1b04b:	cmp    eax,0x600fb363
   1b050:	je     1b069 <decrypt.4356b9105359e62@@Base+0x12a9>
   1b052:	cmp    eax,0x14dfa77c
   1b057:	jne    1b040 <decrypt.4356b9105359e62@@Base+0x1280>
   1b059:	cmp    BYTE PTR [rsp+0x18],0x0
   1b05e:	mov    eax,0x8697d86d
   1b063:	cmovne eax,r13d
   1b067:	jmp    1b040 <decrypt.4356b9105359e62@@Base+0x1280>
   1b069:	mov    rdi,QWORD PTR [rsp+0xd8]
   1b071:	mov    rsi,QWORD PTR [rsp+0xe0]
   1b079:	mov    rdx,QWORD PTR [rsp+0x48]
   1b07e:	mov    rax,QWORD PTR [rdi]
   1b081:	call   QWORD PTR [rax+0x550]
   1b087:	mov    eax,0x8697d86d
   1b08c:	jmp    1b040 <decrypt.4356b9105359e62@@Base+0x1280>
   1b08e:	cmp    eax,0x4bc9f135
   1b093:	jle    1b39b <decrypt.4356b9105359e62@@Base+0x15db>
   1b099:	cmp    eax,0x4bc9f136
   1b09e:	je     1b64e <decrypt.4356b9105359e62@@Base+0x188e>
   1b0a4:	cmp    eax,0x790e1cd2
   1b0a9:	je     1b661 <decrypt.4356b9105359e62@@Base+0x18a1>
   1b0af:	cmp    eax,0x7d4180a4
   1b0b4:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b0ba:	mov    rax,QWORD PTR [rsp]
   1b0be:	mov    eax,DWORD PTR [rsp+0x38]
   1b0c2:	mov    eax,DWORD PTR [rsp+0x38]
   1b0c6:	add    eax,0x8
   1b0c9:	mov    rcx,QWORD PTR [rsp+0x8]
   1b0ce:	mov    DWORD PTR [rcx],eax
   1b0d0:	mov    eax,0xae8e5056
   1b0d5:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b0da:	cmp    eax,0x85b5a520
   1b0df:	je     1b686 <decrypt.4356b9105359e62@@Base+0x18c6>
   1b0e5:	cmp    eax,0x88055bc4
   1b0ea:	jne    1b7d5 <decrypt.4356b9105359e62@@Base+0x1a15>
   1b0f0:	mov    rax,QWORD PTR [r15]
   1b0f3:	mov    QWORD PTR [rsp+0xb8],rax
   1b0fb:	mov    rax,QWORD PTR [rsp+0x8]
   1b100:	mov    eax,DWORD PTR [rax]
   1b102:	mov    DWORD PTR [rsp+0x28],eax
   1b106:	mov    eax,DWORD PTR [rsp+0x28]
   1b10a:	cmp    eax,0x29
   1b10d:	mov    eax,0x2b62315c
   1b112:	mov    ecx,0x178b3eac
   1b117:	cmovb  eax,ecx
   1b11a:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b11f:	cmp    eax,0xe601d3b7
   1b124:	je     1b6a6 <decrypt.4356b9105359e62@@Base+0x18e6>
   1b12a:	cmp    eax,0xea4cac88
   1b12f:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b135:	mov    rax,QWORD PTR [rsp+0x78]
   1b13a:	mov    rax,QWORD PTR [rax]
   1b13d:	mov    QWORD PTR [rsp+0xb0],rax
   1b145:	mov    rax,QWORD PTR [rsp+0x8]
   1b14a:	mov    eax,DWORD PTR [rax]
   1b14c:	mov    DWORD PTR [rsp+0x24],eax
   1b150:	mov    eax,DWORD PTR [rsp+0x24]
   1b154:	cmp    eax,0x29
   1b157:	mov    eax,0xa339e50e
   1b15c:	mov    ecx,0x790e1cd2
   1b161:	cmovb  eax,ecx
   1b164:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b169:	cmp    eax,0xa339e50e
   1b16e:	je     1b70e <decrypt.4356b9105359e62@@Base+0x194e>
   1b174:	cmp    eax,0xae8e5056
   1b179:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b17f:	mov    rax,QWORD PTR [rsp+0x8]
   1b184:	mov    eax,DWORD PTR [rax]
   1b186:	mov    DWORD PTR [rsp+0x3c],eax
   1b18a:	mov    eax,DWORD PTR [rsp+0x3c]
   1b18e:	cmp    eax,0x29
   1b191:	mov    eax,0x98898e9c
   1b196:	mov    ecx,0xc87a7f5d
   1b19b:	cmovb  eax,ecx
   1b19e:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b1a3:	cmp    eax,0x2b62315c
   1b1a8:	je     1b728 <decrypt.4356b9105359e62@@Base+0x1968>
   1b1ae:	cmp    eax,0x2e2b3186
   1b1b3:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b1b9:	mov    rcx,QWORD PTR [rsp+0xd0]
   1b1c1:	mov    esi,DWORD PTR [rsp+0x6c]
   1b1c5:	mov    rdi,rbx
   1b1c8:	lea    rdx,[rip+0x5290]        # 2045f <dlopen@plt+0x3e4f>
   1b1cf:	mov    r8d,r14d
   1b1d2:	call   13420 <decrypt.b4aadfab661ad7df@@Base+0xfb0>
   1b1d7:	mov    eax,0xe179cb6e
   1b1dc:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b1e1:	cmp    eax,0x97c256df
   1b1e6:	je     1b73b <decrypt.4356b9105359e62@@Base+0x197b>
   1b1ec:	cmp    eax,0x97cae579
   1b1f1:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b1f7:	mov    eax,0xe179cb6e
   1b1fc:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b201:	cmp    eax,0x7fe5753
   1b206:	je     1b75f <decrypt.4356b9105359e62@@Base+0x199f>
   1b20c:	cmp    eax,0x8469b0b
   1b211:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b217:	mov    rsi,QWORD PTR [rsp+0x40]
   1b21c:	mov    rax,QWORD PTR [rbx]
   1b21f:	mov    rdi,rbx
   1b222:	call   QWORD PTR [rax+0xf8]
   1b228:	mov    QWORD PTR [rsp+0x48],rbx
   1b22d:	mov    QWORD PTR [rsp+0x50],rax
   1b232:	mov    r13,r12
   1b235:	mov    r12,rbp
   1b238:	mov    rbp,QWORD PTR [rbx]
   1b23b:	mov    rdi,rbx
   1b23e:	mov    rsi,rax
   1b241:	lea    rdx,[rip+0x51e2]        # 2042a <dlopen@plt+0x3e1a>
   1b248:	mov    DWORD PTR [rsp+0x68],r14d
   1b24d:	mov    r14,r15
   1b250:	lea    r15,[rip+0x51d1]        # 20428 <dlopen@plt+0x3e18>
   1b257:	mov    rcx,r15
   1b25a:	call   QWORD PTR [rbp+0x2f0]
   1b260:	mov    rbp,r12
   1b263:	mov    r12,r13
   1b266:	mov    r13d,0x600fb363
   1b26c:	mov    QWORD PTR [rip+0x61ad],rax        # 21420 <dlopen@plt+0x4e10>
   1b273:	mov    rsi,QWORD PTR [rsp+0x50]
   1b278:	mov    rax,QWORD PTR [rbx]
   1b27b:	mov    rdi,rbx
   1b27e:	lea    rdx,[rip+0x519f]        # 20424 <dlopen@plt+0x3e14>
   1b285:	mov    rcx,r15
   1b288:	call   QWORD PTR [rax+0x2f0]
   1b28e:	mov    QWORD PTR [rip+0x6193],rax        # 21428 <dlopen@plt+0x4e18>
   1b295:	mov    rsi,QWORD PTR [rsp+0x50]
   1b29a:	mov    rax,QWORD PTR [rbx]
   1b29d:	mov    rdi,rbx
   1b2a0:	lea    rdx,[rip+0x516f]        # 20416 <dlopen@plt+0x3e06>
   1b2a7:	mov    rcx,r15
   1b2aa:	mov    r15,r14
   1b2ad:	mov    r14d,DWORD PTR [rsp+0x68]
   1b2b2:	call   QWORD PTR [rax+0x2f0]
   1b2b8:	mov    QWORD PTR [rip+0x6171],rax        # 21430 <dlopen@plt+0x4e20>
   1b2bf:	lea    rax,[rsp+0x50]
   1b2c4:	mov    QWORD PTR [rsp+0xa8],rax
   1b2cc:	mov    rax,QWORD PTR [rsp+0xa8]
   1b2d4:	mov    rax,QWORD PTR [rax]
   1b2d7:	mov    QWORD PTR [rsp+0x18],rax
   1b2dc:	cmp    QWORD PTR [rsp+0x18],0x0
   1b2e2:	setne  BYTE PTR [rsp+0x17]
   1b2e7:	mov    eax,0xde4a86e3
   1b2ec:	nop    DWORD PTR [rax+0x0]
   1b2f0:	cmp    eax,0xde4a86e2
   1b2f5:	jle    1b320 <decrypt.4356b9105359e62@@Base+0x1560>
   1b2f7:	cmp    eax,0x29bc6241
   1b2fc:	je     1b333 <decrypt.4356b9105359e62@@Base+0x1573>
   1b2fe:	cmp    eax,0xde7eadbb
   1b303:	je     1b348 <decrypt.4356b9105359e62@@Base+0x1588>
   1b305:	cmp    eax,0xde4a86e3
   1b30a:	jne    1b2f0 <decrypt.4356b9105359e62@@Base+0x1530>
   1b30c:	cmp    BYTE PTR [rsp+0x17],0x0
   1b311:	mov    eax,0xce3afc08
   1b316:	mov    ecx,0x29bc6241
   1b31b:	cmovne eax,ecx
   1b31e:	jmp    1b2f0 <decrypt.4356b9105359e62@@Base+0x1530>
   1b320:	cmp    eax,0xc230d56b
   1b325:	je     1b35e <decrypt.4356b9105359e62@@Base+0x159e>
   1b327:	cmp    eax,0xce3afc08
   1b32c:	jne    1b2f0 <decrypt.4356b9105359e62@@Base+0x1530>
   1b32e:	jmp    1b76f <decrypt.4356b9105359e62@@Base+0x19af>
   1b333:	cmp    QWORD PTR [rsp+0x18],0x0
   1b339:	mov    eax,0xc230d56b
   1b33e:	mov    ecx,0xde7eadbb
   1b343:	cmove  eax,ecx
   1b346:	jmp    1b2f0 <decrypt.4356b9105359e62@@Base+0x1530>
   1b348:	mov    rax,QWORD PTR [rsp+0xa8]
   1b350:	mov    QWORD PTR [rax],0x0
   1b357:	mov    eax,0xce3afc08
   1b35c:	jmp    1b2f0 <decrypt.4356b9105359e62@@Base+0x1530>
   1b35e:	mov    rdi,QWORD PTR [rsp+0x48]
   1b363:	mov    rsi,QWORD PTR [rsp+0x18]
   1b368:	mov    rax,QWORD PTR [rdi]
   1b36b:	call   QWORD PTR [rax+0xb8]
   1b371:	mov    eax,0xde7eadbb
   1b376:	jmp    1b2f0 <decrypt.4356b9105359e62@@Base+0x1530>
   1b37b:	cmp    eax,0xc913cb17
   1b380:	je     1b779 <decrypt.4356b9105359e62@@Base+0x19b9>
   1b386:	cmp    eax,0xd7c9ba60
   1b38b:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b391:	mov    eax,0xe179cb6e
   1b396:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b39b:	cmp    eax,0x41037028
   1b3a0:	je     1b790 <decrypt.4356b9105359e62@@Base+0x19d0>
   1b3a6:	cmp    eax,0x439d7985
   1b3ab:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b3b1:	mov    rax,QWORD PTR [rsp+0x8]
   1b3b6:	mov    eax,DWORD PTR [rax]
   1b3b8:	mov    DWORD PTR [rsp+0x34],eax
   1b3bc:	mov    eax,DWORD PTR [rsp+0x34]
   1b3c0:	cmp    eax,0x29
   1b3c3:	mov    eax,0x4bc9f136
   1b3c8:	mov    ecx,0x985f5e96
   1b3cd:	cmovb  eax,ecx
   1b3d0:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b3d5:	mov    rax,QWORD PTR [rsp]
   1b3d9:	add    QWORD PTR [rax+0x8],0x8
   1b3de:	mov    eax,0xca84aa1
   1b3e3:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b3e8:	mov    rax,QWORD PTR [rsp]
   1b3ec:	add    QWORD PTR [rax+0x8],0x8
   1b3f1:	mov    eax,0x439d7985
   1b3f6:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b3fb:	mov    rax,QWORD PTR [rsp]
   1b3ff:	movsxd rcx,DWORD PTR [rsp+0x20]
   1b404:	add    rcx,QWORD PTR [rax+0x10]
   1b408:	mov    QWORD PTR [rsp+0x78],rcx
   1b40d:	mov    eax,DWORD PTR [rsp+0x20]
   1b411:	add    eax,0x8
   1b414:	mov    rcx,QWORD PTR [rsp+0x8]
   1b419:	mov    DWORD PTR [rcx],eax
   1b41b:	mov    eax,0xea4cac88
   1b420:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b425:	mov    rax,QWORD PTR [rsp]
   1b429:	mov    rcx,QWORD PTR [rax+0x8]
   1b42d:	mov    QWORD PTR [rsp+0x78],rcx
   1b432:	add    rcx,0x8
   1b436:	mov    QWORD PTR [rax+0x8],rcx
   1b43a:	mov    eax,0xea4cac88
   1b43f:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b444:	mov    rax,QWORD PTR [rsp]
   1b448:	add    QWORD PTR [rax+0x8],0x8
   1b44d:	mov    eax,0xae8e5056
   1b452:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b457:	mov    rax,QWORD PTR [rsp+0x88]
   1b45f:	lea    rdi,[rsp+0xc0]
   1b467:	mov    QWORD PTR [rsp+0x90],rdi
   1b46f:	mov    rax,QWORD PTR [rsp+0x90]
   1b477:	mov    rdx,QWORD PTR [rsp+0xb0]
   1b47f:	mov    rsi,rbx
   1b482:	call   ab80 <decrypt.ede4d84b1e2999a4@@Base+0x60>
   1b487:	lea    rdi,[rsp+0xd8]
   1b48f:	mov    QWORD PTR [rsp+0x98],rdi
   1b497:	mov    rax,QWORD PTR [rsp+0x98]
   1b49f:	mov    rdx,QWORD PTR [rsp+0xb8]
   1b4a7:	mov    rsi,rbx
   1b4aa:	call   ab80 <decrypt.ede4d84b1e2999a4@@Base+0x60>
   1b4af:	mov    rax,QWORD PTR [rip+0x5812]        # 20cc8 <dlopen@plt+0x46b8>
   1b4b6:	mov    rdi,rbx
   1b4b9:	mov    rsi,r12
   1b4bc:	mov    rdx,rbp
   1b4bf:	mov    rcx,QWORD PTR [rsp+0x60]
   1b4c4:	call   QWORD PTR [rax+0x118]
   1b4ca:	mov    QWORD PTR [rsp+0x40],rax
   1b4cf:	cmp    QWORD PTR [rsp+0x40],0x0
   1b4d5:	mov    eax,0x378e0839
   1b4da:	mov    ecx,0xd7c9ba60
   1b4df:	cmove  eax,ecx
   1b4e2:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b4e7:	mov    rax,QWORD PTR [rsp]
   1b4eb:	mov    eax,DWORD PTR [rsp+0x2c]
   1b4ef:	mov    eax,DWORD PTR [rsp+0x2c]
   1b4f3:	add    eax,0x8
   1b4f6:	mov    rcx,QWORD PTR [rsp+0x8]
   1b4fb:	mov    DWORD PTR [rcx],eax
   1b4fd:	mov    eax,0xca84aa1
   1b502:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b507:	cmp    QWORD PTR [rip+0x5f21],0x0        # 21430 <dlopen@plt+0x4e20>
   1b50f:	mov    eax,0x8469b0b
   1b514:	mov    ecx,0x41037028
   1b519:	cmovne eax,ecx
   1b51c:	cmp    QWORD PTR [rip+0x5f04],0x0        # 21428 <dlopen@plt+0x4e18>
   1b524:	mov    ecx,0x8469b0b
   1b529:	cmove  eax,ecx
   1b52c:	cmp    QWORD PTR [rip+0x5eec],0x0        # 21420 <dlopen@plt+0x4e10>
   1b534:	cmove  eax,ecx
   1b537:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b53c:	mov    rax,QWORD PTR [rsp]
   1b540:	mov    eax,DWORD PTR [rsp+0x34]
   1b544:	mov    eax,DWORD PTR [rsp+0x34]
   1b548:	add    eax,0x8
   1b54b:	mov    rcx,QWORD PTR [rsp+0x8]
   1b550:	mov    DWORD PTR [rcx],eax
   1b552:	mov    eax,0x97c256df
   1b557:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b55c:	mov    rax,QWORD PTR [rsp]
   1b560:	add    QWORD PTR [rax+0x8],0x8
   1b565:	mov    eax,0xb4d5b57d
   1b56a:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b56f:	mov    rax,QWORD PTR [rsp+0x8]
   1b574:	mov    eax,DWORD PTR [rax]
   1b576:	mov    DWORD PTR [rsp+0x30],eax
   1b57a:	mov    eax,DWORD PTR [rsp+0x30]
   1b57e:	cmp    eax,0x29
   1b581:	mov    eax,0x8ec66355
   1b586:	mov    ecx,0x85b5a520
   1b58b:	cmovb  eax,ecx
   1b58e:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b593:	mov    rax,QWORD PTR [rsp]
   1b597:	mov    eax,DWORD PTR [rsp+0x28]
   1b59b:	mov    eax,DWORD PTR [rsp+0x28]
   1b59f:	add    eax,0x8
   1b5a2:	mov    rcx,QWORD PTR [rsp+0x8]
   1b5a7:	mov    DWORD PTR [rcx],eax
   1b5a9:	mov    eax,0x9912ff61
   1b5ae:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b5b3:	mov    rax,QWORD PTR [rbx]
   1b5b6:	mov    rdi,rbx
   1b5b9:	call   QWORD PTR [rax+0x88]
   1b5bf:	mov    eax,0x97cae579
   1b5c4:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b5c9:	mov    eax,0x2e2b3186
   1b5ce:	mov    r14d,0x22
   1b5d4:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b5d9:	mov    rax,QWORD PTR [rsp+0x98]
   1b5e1:	mov    rax,QWORD PTR [rsp+0xd0]
   1b5e9:	mov    QWORD PTR [rsp+0x48],rax
   1b5ee:	cmp    QWORD PTR [rsp+0x48],0x0
   1b5f4:	setne  BYTE PTR [rsp+0x18]
   1b5f9:	mov    eax,0x14dfa77c
   1b5fe:	xchg   ax,ax
   1b600:	cmp    eax,0x8697d86d
   1b605:	je     1ad38 <decrypt.4356b9105359e62@@Base+0xf78>
   1b60b:	cmp    eax,0x600fb363
   1b610:	je     1b629 <decrypt.4356b9105359e62@@Base+0x1869>
   1b612:	cmp    eax,0x14dfa77c
   1b617:	jne    1b600 <decrypt.4356b9105359e62@@Base+0x1840>
   1b619:	cmp    BYTE PTR [rsp+0x18],0x0
   1b61e:	mov    eax,0x8697d86d
   1b623:	cmovne eax,r13d
   1b627:	jmp    1b600 <decrypt.4356b9105359e62@@Base+0x1840>
   1b629:	mov    rdi,QWORD PTR [rsp+0xc0]
   1b631:	mov    rsi,QWORD PTR [rsp+0xc8]
   1b639:	mov    rdx,QWORD PTR [rsp+0x48]
   1b63e:	mov    rax,QWORD PTR [rdi]
   1b641:	call   QWORD PTR [rax+0x550]
   1b647:	mov    eax,0x8697d86d
   1b64c:	jmp    1b600 <decrypt.4356b9105359e62@@Base+0x1840>
   1b64e:	mov    rax,QWORD PTR [rsp]
   1b652:	add    QWORD PTR [rax+0x8],0x8
   1b657:	mov    eax,0x97c256df
   1b65c:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b661:	mov    rax,QWORD PTR [rsp]
   1b665:	movsxd r15,DWORD PTR [rsp+0x24]
   1b66a:	add    r15,QWORD PTR [rax+0x10]
   1b66e:	mov    eax,DWORD PTR [rsp+0x24]
   1b672:	add    eax,0x8
   1b675:	mov    rcx,QWORD PTR [rsp+0x8]
   1b67a:	mov    DWORD PTR [rcx],eax
   1b67c:	mov    eax,0x88055bc4
   1b681:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b686:	mov    rax,QWORD PTR [rsp]
   1b68a:	mov    eax,DWORD PTR [rsp+0x30]
   1b68e:	mov    eax,DWORD PTR [rsp+0x30]
   1b692:	add    eax,0x8
   1b695:	mov    rcx,QWORD PTR [rsp+0x8]
   1b69a:	mov    DWORD PTR [rcx],eax
   1b69c:	mov    eax,0x439d7985
   1b6a1:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b6a6:	mov    rsi,QWORD PTR [rsp+0x40]
   1b6ab:	mov    rdx,QWORD PTR [rsp+0xa0]
   1b6b3:	mov    rax,QWORD PTR [rbx]
   1b6b6:	mov    rdi,rbx
   1b6b9:	call   QWORD PTR [rax+0x320]
   1b6bf:	mov    DWORD PTR [rsp+0x5c],eax
   1b6c3:	mov    rdx,QWORD PTR [rip+0x5d5e]        # 21428 <dlopen@plt+0x4e18>
   1b6ca:	mov    rsi,QWORD PTR [rsp+0x40]
   1b6cf:	mov    rax,QWORD PTR [rbx]
   1b6d2:	mov    rdi,rbx
   1b6d5:	call   QWORD PTR [rax+0x320]
   1b6db:	mov    DWORD PTR [rsp+0x6c],eax
   1b6df:	mov    rdx,QWORD PTR [rip+0x5d4a]        # 21430 <dlopen@plt+0x4e20>
   1b6e6:	mov    rsi,QWORD PTR [rsp+0x40]
   1b6eb:	mov    rax,QWORD PTR [rbx]
   1b6ee:	mov    rdi,rbx
   1b6f1:	call   QWORD PTR [rax+0x320]
   1b6f7:	cmp    DWORD PTR [rsp+0x5c],0x0
   1b6fc:	mov    eax,0x3711390
   1b701:	mov    ecx,0x7fe5753
   1b706:	cmove  eax,ecx
   1b709:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b70e:	mov    rax,QWORD PTR [rsp]
   1b712:	mov    r15,QWORD PTR [rax+0x8]
   1b716:	lea    rcx,[r15+0x8]
   1b71a:	mov    QWORD PTR [rax+0x8],rcx
   1b71e:	mov    eax,0x88055bc4
   1b723:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b728:	mov    rax,QWORD PTR [rsp]
   1b72c:	add    QWORD PTR [rax+0x8],0x8
   1b731:	mov    eax,0x9912ff61
   1b736:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b73b:	mov    rax,QWORD PTR [rsp+0x8]
   1b740:	mov    eax,DWORD PTR [rax]
   1b742:	mov    DWORD PTR [rsp+0x38],eax
   1b746:	mov    eax,DWORD PTR [rsp+0x38]
   1b74a:	cmp    eax,0x29
   1b74d:	mov    eax,0xb1a387ba
   1b752:	mov    ecx,0x7d4180a4
   1b757:	cmovb  eax,ecx
   1b75a:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b75f:	mov    eax,0x2e2b3186
   1b764:	mov    r14d,0x1
   1b76a:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b76f:	mov    eax,0x41037028
   1b774:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b779:	cmp    BYTE PTR [rsp+0x16],0x0
   1b77e:	mov    eax,0x3dae0fdf
   1b783:	mov    ecx,0x18c4e03d
   1b788:	cmovne eax,ecx
   1b78b:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b790:	mov    rax,QWORD PTR [rip+0x5c89]        # 21420 <dlopen@plt+0x4e10>
   1b797:	cmp    QWORD PTR [rip+0x5c91],0x0        # 21430 <dlopen@plt+0x4e20>
   1b79f:	mov    QWORD PTR [rsp+0xa0],rax
   1b7a7:	mov    eax,0x96ed9a53
   1b7ac:	mov    ecx,0xe601d3b7
   1b7b1:	cmovne eax,ecx
   1b7b4:	cmp    QWORD PTR [rip+0x5c6c],0x0        # 21428 <dlopen@plt+0x4e18>
   1b7bc:	mov    ecx,0x96ed9a53
   1b7c1:	cmove  eax,ecx
   1b7c4:	cmp    QWORD PTR [rsp+0xa0],0x0
   1b7cd:	cmove  eax,ecx
   1b7d0:	jmp    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b7d5:	cmp    eax,0x82b6eb34
   1b7da:	jne    1ad60 <decrypt.4356b9105359e62@@Base+0xfa0>
   1b7e0:	mov    rax,QWORD PTR [rsp+0x70]
   1b7e5:	add    rsp,0x108
   1b7ec:	pop    rbx
   1b7ed:	pop    r12
   1b7ef:	pop    r13
   1b7f1:	pop    r14
   1b7f3:	pop    r15
   1b7f5:	pop    rbp
   1b7f6:	ret
   1b7f7:	int3
   1b7f8:	int3
   1b7f9:	int3
   1b7fa:	int3
   1b7fb:	int3
   1b7fc:	int3
   1b7fd:	int3
   1b7fe:	int3
   1b7ff:	int3
   1b800:	lea    rax,[rip+0x54c9]        # 20cd0 <dlopen@plt+0x46c0>
   1b807:	mov    QWORD PTR [rdi],rax
   1b80a:	mov    rax,QWORD PTR [rip+0x5c37]        # 21448 <dlopen@plt+0x4e38>
   1b811:	jmp    rax
   1b813:	int3
   1b814:	int3
   1b815:	int3
   1b816:	int3
   1b817:	int3
   1b818:	int3
   1b819:	int3
   1b81a:	int3
   1b81b:	int3
   1b81c:	int3
   1b81d:	int3
   1b81e:	int3
   1b81f:	int3

000000000001b820 <decrypt.fbd6c0cd6167d74b@@Base>:
   1b820:	movaps xmm0,XMMWORD PTR [rip+0x5069]        # 20890 <dlopen@plt+0x4280>
   1b827:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb652]        # 6e80 <decrypt.cb877afcdd0c01fb@@Base-0x3a50>
   1b82e:	movaps XMMWORD PTR [rip+0x505b],xmm0        # 20890 <dlopen@plt+0x4280>
   1b835:	xor    BYTE PTR [rip+0x5064],0xc        # 208a0 <dlopen@plt+0x4290>
   1b83c:	xor    BYTE PTR [rip+0x505e],0xc        # 208a1 <dlopen@plt+0x4291>
   1b843:	xor    BYTE PTR [rip+0x5058],0xc        # 208a2 <dlopen@plt+0x4292>
   1b84a:	xor    BYTE PTR [rip+0x5052],0xc        # 208a3 <dlopen@plt+0x4293>
   1b851:	xor    BYTE PTR [rip+0x504c],0xc        # 208a4 <dlopen@plt+0x4294>
   1b858:	xor    BYTE PTR [rip+0x5046],0xc        # 208a5 <dlopen@plt+0x4295>
   1b85f:	ret

000000000001b860 <decrypt.2f8f6606ebf96dd6@@Base>:
   1b860:	xor    BYTE PTR [rip+0x5021],0xc        # 20888 <dlopen@plt+0x4278>
   1b867:	xor    BYTE PTR [rip+0x501b],0xc        # 20889 <dlopen@plt+0x4279>
   1b86e:	xor    BYTE PTR [rip+0x5015],0xc        # 2088a <dlopen@plt+0x427a>
   1b875:	xor    BYTE PTR [rip+0x500f],0xc        # 2088b <dlopen@plt+0x427b>
   1b87c:	xor    BYTE PTR [rip+0x5009],0xc        # 2088c <dlopen@plt+0x427c>
   1b883:	xor    BYTE PTR [rip+0x5003],0xc        # 2088d <dlopen@plt+0x427d>
   1b88a:	xor    BYTE PTR [rip+0x4ffd],0xc        # 2088e <dlopen@plt+0x427e>
   1b891:	ret
   1b892:	int3
   1b893:	int3
   1b894:	int3
   1b895:	int3
   1b896:	int3
   1b897:	int3
   1b898:	int3
   1b899:	int3
   1b89a:	int3
   1b89b:	int3
   1b89c:	int3
   1b89d:	int3
   1b89e:	int3
   1b89f:	int3

000000000001b8a0 <decrypt.49b5553530a0d107@@Base>:
   1b8a0:	movaps xmm0,XMMWORD PTR [rip+0x4fc9]        # 20870 <dlopen@plt+0x4260>
   1b8a7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb842]        # 70f0 <decrypt.cb877afcdd0c01fb@@Base-0x37e0>
   1b8ae:	movaps XMMWORD PTR [rip+0x4fbb],xmm0        # 20870 <dlopen@plt+0x4260>
   1b8b5:	xor    BYTE PTR [rip+0x4fc4],0xcc        # 20880 <dlopen@plt+0x4270>
   1b8bc:	xor    BYTE PTR [rip+0x4fbe],0xcc        # 20881 <dlopen@plt+0x4271>
   1b8c3:	xor    BYTE PTR [rip+0x4fb8],0xcc        # 20882 <dlopen@plt+0x4272>
   1b8ca:	xor    BYTE PTR [rip+0x4fb2],0xcc        # 20883 <dlopen@plt+0x4273>
   1b8d1:	xor    BYTE PTR [rip+0x4fac],0xcc        # 20884 <dlopen@plt+0x4274>
   1b8d8:	xor    BYTE PTR [rip+0x4fa6],0xcc        # 20885 <dlopen@plt+0x4275>
   1b8df:	xor    BYTE PTR [rip+0x4fa0],0xcc        # 20886 <dlopen@plt+0x4276>
   1b8e6:	xor    BYTE PTR [rip+0x4f9a],0xcc        # 20887 <dlopen@plt+0x4277>
   1b8ed:	ret
   1b8ee:	int3
   1b8ef:	int3

000000000001b8f0 <decrypt.13cc00483950da35@@Base>:
   1b8f0:	xor    BYTE PTR [rip+0x4f6b],0x4b        # 20862 <dlopen@plt+0x4252>
   1b8f7:	xor    BYTE PTR [rip+0x4f65],0x4b        # 20863 <dlopen@plt+0x4253>
   1b8fe:	xor    BYTE PTR [rip+0x4f5f],0x4b        # 20864 <dlopen@plt+0x4254>
   1b905:	xor    BYTE PTR [rip+0x4f59],0x4b        # 20865 <dlopen@plt+0x4255>
   1b90c:	xor    BYTE PTR [rip+0x4f53],0x4b        # 20866 <dlopen@plt+0x4256>
   1b913:	xor    BYTE PTR [rip+0x4f4d],0x4b        # 20867 <dlopen@plt+0x4257>
   1b91a:	xor    BYTE PTR [rip+0x4f47],0x4b        # 20868 <dlopen@plt+0x4258>
   1b921:	xor    BYTE PTR [rip+0x4f41],0x4b        # 20869 <dlopen@plt+0x4259>
   1b928:	xor    BYTE PTR [rip+0x4f3b],0x4b        # 2086a <dlopen@plt+0x425a>
   1b92f:	xor    BYTE PTR [rip+0x4f35],0x4b        # 2086b <dlopen@plt+0x425b>
   1b936:	xor    BYTE PTR [rip+0x4f2f],0x4b        # 2086c <dlopen@plt+0x425c>
   1b93d:	xor    BYTE PTR [rip+0x4f29],0x4b        # 2086d <dlopen@plt+0x425d>
   1b944:	ret
   1b945:	int3
   1b946:	int3
   1b947:	int3
   1b948:	int3
   1b949:	int3
   1b94a:	int3
   1b94b:	int3
   1b94c:	int3
   1b94d:	int3
   1b94e:	int3
   1b94f:	int3

000000000001b950 <decrypt.275d39781d37506c@@Base>:
   1b950:	movaps xmm0,XMMWORD PTR [rip+0x4ef9]        # 20850 <dlopen@plt+0x4240>
   1b957:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb4a2]        # 6e00 <decrypt.cb877afcdd0c01fb@@Base-0x3ad0>
   1b95e:	movaps XMMWORD PTR [rip+0x4eeb],xmm0        # 20850 <dlopen@plt+0x4240>
   1b965:	xor    BYTE PTR [rip+0x4ef4],0x9b        # 20860 <dlopen@plt+0x4250>
   1b96c:	xor    BYTE PTR [rip+0x4eee],0x9b        # 20861 <dlopen@plt+0x4251>
   1b973:	ret
   1b974:	int3
   1b975:	int3
   1b976:	int3
   1b977:	int3
   1b978:	int3
   1b979:	int3
   1b97a:	int3
   1b97b:	int3
   1b97c:	int3
   1b97d:	int3
   1b97e:	int3
   1b97f:	int3

000000000001b980 <decrypt.d77482c02e12c7f9@@Base>:
   1b980:	movaps xmm0,XMMWORD PTR [rip+0x4ea9]        # 20830 <dlopen@plt+0x4220>
   1b987:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb842]        # 71d0 <decrypt.cb877afcdd0c01fb@@Base-0x3700>
   1b98e:	movaps XMMWORD PTR [rip+0x4e9b],xmm0        # 20830 <dlopen@plt+0x4220>
   1b995:	xor    BYTE PTR [rip+0x4ea4],0xbd        # 20840 <dlopen@plt+0x4230>
   1b99c:	xor    BYTE PTR [rip+0x4e9e],0xbd        # 20841 <dlopen@plt+0x4231>
   1b9a3:	xor    BYTE PTR [rip+0x4e98],0xbd        # 20842 <dlopen@plt+0x4232>
   1b9aa:	xor    BYTE PTR [rip+0x4e92],0xbd        # 20843 <dlopen@plt+0x4233>
   1b9b1:	xor    BYTE PTR [rip+0x4e8c],0xbd        # 20844 <dlopen@plt+0x4234>
   1b9b8:	ret
   1b9b9:	int3
   1b9ba:	int3
   1b9bb:	int3
   1b9bc:	int3
   1b9bd:	int3
   1b9be:	int3
   1b9bf:	int3

000000000001b9c0 <decrypt.15e74fdbd7a2aafe@@Base>:
   1b9c0:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffeb649]        # 7010 <decrypt.cb877afcdd0c01fb@@Base-0x38c0>
   1b9c7:	movaps xmm1,XMMWORD PTR [rip+0x4e32]        # 20800 <dlopen@plt+0x41f0>
   1b9ce:	xorps  xmm1,xmm0
   1b9d1:	movaps XMMWORD PTR [rip+0x4e28],xmm1        # 20800 <dlopen@plt+0x41f0>
   1b9d8:	xorps  xmm0,XMMWORD PTR [rip+0x4e31]        # 20810 <dlopen@plt+0x4200>
   1b9df:	movaps XMMWORD PTR [rip+0x4e2a],xmm0        # 20810 <dlopen@plt+0x4200>
   1b9e6:	movsd  xmm0,QWORD PTR [rip+0x4e32]        # 20820 <dlopen@plt+0x4210>
   1b9ee:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb7eb]        # 71e0 <decrypt.cb877afcdd0c01fb@@Base-0x36f0>
   1b9f5:	movlps QWORD PTR [rip+0x4e24],xmm0        # 20820 <dlopen@plt+0x4210>
   1b9fc:	xor    BYTE PTR [rip+0x4e25],0x2b        # 20828 <dlopen@plt+0x4218>
   1ba03:	xor    BYTE PTR [rip+0x4e1f],0x2b        # 20829 <dlopen@plt+0x4219>
   1ba0a:	xor    BYTE PTR [rip+0x4e19],0x2b        # 2082a <dlopen@plt+0x421a>
   1ba11:	xor    BYTE PTR [rip+0x4e13],0x2b        # 2082b <dlopen@plt+0x421b>
   1ba18:	xor    BYTE PTR [rip+0x4e0d],0x2b        # 2082c <dlopen@plt+0x421c>
   1ba1f:	xor    BYTE PTR [rip+0x4e07],0x2b        # 2082d <dlopen@plt+0x421d>
   1ba26:	xor    BYTE PTR [rip+0x4e01],0x2b        # 2082e <dlopen@plt+0x421e>
   1ba2d:	ret
   1ba2e:	int3
   1ba2f:	int3

000000000001ba30 <decrypt.823b6e07f7fca82f@@Base>:
   1ba30:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffeb859]        # 7290 <decrypt.cb877afcdd0c01fb@@Base-0x3640>
   1ba37:	movaps xmm1,XMMWORD PTR [rip+0x4d82]        # 207c0 <dlopen@plt+0x41b0>
   1ba3e:	xorps  xmm1,xmm0
   1ba41:	movaps XMMWORD PTR [rip+0x4d78],xmm1        # 207c0 <dlopen@plt+0x41b0>
   1ba48:	movaps xmm1,XMMWORD PTR [rip+0x4d81]        # 207d0 <dlopen@plt+0x41c0>
   1ba4f:	xorps  xmm1,xmm0
   1ba52:	movaps XMMWORD PTR [rip+0x4d77],xmm1        # 207d0 <dlopen@plt+0x41c0>
   1ba59:	xorps  xmm0,XMMWORD PTR [rip+0x4d80]        # 207e0 <dlopen@plt+0x41d0>
   1ba60:	movaps XMMWORD PTR [rip+0x4d79],xmm0        # 207e0 <dlopen@plt+0x41d0>
   1ba67:	movsd  xmm0,QWORD PTR [rip+0x4d81]        # 207f0 <dlopen@plt+0x41e0>
   1ba6f:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb6da]        # 7150 <decrypt.cb877afcdd0c01fb@@Base-0x3780>
   1ba76:	movlps QWORD PTR [rip+0x4d73],xmm0        # 207f0 <dlopen@plt+0x41e0>
   1ba7d:	xor    BYTE PTR [rip+0x4d74],0xb4        # 207f8 <dlopen@plt+0x41e8>
   1ba84:	xor    BYTE PTR [rip+0x4d6e],0xb4        # 207f9 <dlopen@plt+0x41e9>
   1ba8b:	xor    BYTE PTR [rip+0x4d68],0xb4        # 207fa <dlopen@plt+0x41ea>
   1ba92:	xor    BYTE PTR [rip+0x4d62],0xb4        # 207fb <dlopen@plt+0x41eb>
   1ba99:	xor    BYTE PTR [rip+0x4d5c],0xb4        # 207fc <dlopen@plt+0x41ec>
   1baa0:	xor    BYTE PTR [rip+0x4d56],0xb4        # 207fd <dlopen@plt+0x41ed>
   1baa7:	ret
   1baa8:	int3
   1baa9:	int3
   1baaa:	int3
   1baab:	int3
   1baac:	int3
   1baad:	int3
   1baae:	int3
   1baaf:	int3

000000000001bab0 <decrypt.6d28d14fb742f6ae@@Base>:
   1bab0:	xor    BYTE PTR [rip+0x4d00],0x23        # 207b7 <dlopen@plt+0x41a7>
   1bab7:	xor    BYTE PTR [rip+0x4cfa],0x23        # 207b8 <dlopen@plt+0x41a8>
   1babe:	xor    BYTE PTR [rip+0x4cf4],0x23        # 207b9 <dlopen@plt+0x41a9>
   1bac5:	xor    BYTE PTR [rip+0x4cee],0x23        # 207ba <dlopen@plt+0x41aa>
   1bacc:	xor    BYTE PTR [rip+0x4ce8],0x23        # 207bb <dlopen@plt+0x41ab>
   1bad3:	ret
   1bad4:	int3
   1bad5:	int3
   1bad6:	int3
   1bad7:	int3
   1bad8:	int3
   1bad9:	int3
   1bada:	int3
   1badb:	int3
   1badc:	int3
   1badd:	int3
   1bade:	int3
   1badf:	int3

000000000001bae0 <decrypt.5b48dacfc7dc8993@@Base>:
   1bae0:	movaps xmm0,XMMWORD PTR [rip+0x4cb9]        # 207a0 <dlopen@plt+0x4190>
   1bae7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb672]        # 7160 <decrypt.cb877afcdd0c01fb@@Base-0x3770>
   1baee:	movaps XMMWORD PTR [rip+0x4cab],xmm0        # 207a0 <dlopen@plt+0x4190>
   1baf5:	xor    BYTE PTR [rip+0x4cb4],0x42        # 207b0 <dlopen@plt+0x41a0>
   1bafc:	xor    BYTE PTR [rip+0x4cae],0x42        # 207b1 <dlopen@plt+0x41a1>
   1bb03:	xor    BYTE PTR [rip+0x4ca8],0x42        # 207b2 <dlopen@plt+0x41a2>
   1bb0a:	xor    BYTE PTR [rip+0x4ca2],0x42        # 207b3 <dlopen@plt+0x41a3>
   1bb11:	xor    BYTE PTR [rip+0x4c9c],0x42        # 207b4 <dlopen@plt+0x41a4>
   1bb18:	xor    BYTE PTR [rip+0x4c96],0x42        # 207b5 <dlopen@plt+0x41a5>
   1bb1f:	xor    BYTE PTR [rip+0x4c90],0x42        # 207b6 <dlopen@plt+0x41a6>
   1bb26:	ret
   1bb27:	int3
   1bb28:	int3
   1bb29:	int3
   1bb2a:	int3
   1bb2b:	int3
   1bb2c:	int3
   1bb2d:	int3
   1bb2e:	int3
   1bb2f:	int3

000000000001bb30 <decrypt.1f97188271082645@@Base>:
   1bb30:	movaps xmm0,XMMWORD PTR [rip+0x4c49]        # 20780 <dlopen@plt+0x4170>
   1bb37:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb2c2]        # 6e00 <decrypt.cb877afcdd0c01fb@@Base-0x3ad0>
   1bb3e:	movaps XMMWORD PTR [rip+0x4c3b],xmm0        # 20780 <dlopen@plt+0x4170>
   1bb45:	xor    BYTE PTR [rip+0x4c44],0x9b        # 20790 <dlopen@plt+0x4180>
   1bb4c:	xor    BYTE PTR [rip+0x4c3e],0x9b        # 20791 <dlopen@plt+0x4181>
   1bb53:	xor    BYTE PTR [rip+0x4c38],0x9b        # 20792 <dlopen@plt+0x4182>
   1bb5a:	xor    BYTE PTR [rip+0x4c32],0x9b        # 20793 <dlopen@plt+0x4183>
   1bb61:	xor    BYTE PTR [rip+0x4c2c],0x9b        # 20794 <dlopen@plt+0x4184>
   1bb68:	xor    BYTE PTR [rip+0x4c26],0x9b        # 20795 <dlopen@plt+0x4185>
   1bb6f:	xor    BYTE PTR [rip+0x4c20],0x9b        # 20796 <dlopen@plt+0x4186>
   1bb76:	xor    BYTE PTR [rip+0x4c1a],0x9b        # 20797 <dlopen@plt+0x4187>
   1bb7d:	xor    BYTE PTR [rip+0x4c14],0x9b        # 20798 <dlopen@plt+0x4188>
   1bb84:	xor    BYTE PTR [rip+0x4c0e],0x9b        # 20799 <dlopen@plt+0x4189>
   1bb8b:	xor    BYTE PTR [rip+0x4c08],0x9b        # 2079a <dlopen@plt+0x418a>
   1bb92:	ret
   1bb93:	int3
   1bb94:	int3
   1bb95:	int3
   1bb96:	int3
   1bb97:	int3
   1bb98:	int3
   1bb99:	int3
   1bb9a:	int3
   1bb9b:	int3
   1bb9c:	int3
   1bb9d:	int3
   1bb9e:	int3
   1bb9f:	int3

000000000001bba0 <decrypt.c2934b43cd8b3294@@Base>:
   1bba0:	movaps xmm0,XMMWORD PTR [rip+0x4bb9]        # 20760 <dlopen@plt+0x4150>
   1bba7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb182]        # 6d30 <decrypt.cb877afcdd0c01fb@@Base-0x3ba0>
   1bbae:	movaps XMMWORD PTR [rip+0x4bab],xmm0        # 20760 <dlopen@plt+0x4150>
   1bbb5:	xor    BYTE PTR [rip+0x4bb4],0xb7        # 20770 <dlopen@plt+0x4160>
   1bbbc:	ret
   1bbbd:	int3
   1bbbe:	int3
   1bbbf:	int3

000000000001bbc0 <decrypt.dab8436a077f4b09@@Base>:
   1bbc0:	movaps xmm0,XMMWORD PTR [rip+0x4b79]        # 20740 <dlopen@plt+0x4130>
   1bbc7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb332]        # 6f00 <decrypt.cb877afcdd0c01fb@@Base-0x39d0>
   1bbce:	movaps XMMWORD PTR [rip+0x4b6b],xmm0        # 20740 <dlopen@plt+0x4130>
   1bbd5:	xor    BYTE PTR [rip+0x4b74],0xb0        # 20750 <dlopen@plt+0x4140>
   1bbdc:	xor    BYTE PTR [rip+0x4b6e],0xb0        # 20751 <dlopen@plt+0x4141>
   1bbe3:	ret
   1bbe4:	int3
   1bbe5:	int3
   1bbe6:	int3
   1bbe7:	int3
   1bbe8:	int3
   1bbe9:	int3
   1bbea:	int3
   1bbeb:	int3
   1bbec:	int3
   1bbed:	int3
   1bbee:	int3
   1bbef:	int3

000000000001bbf0 <decrypt.caf0bee9cc13e6d5@@Base>:
   1bbf0:	movaps xmm0,XMMWORD PTR [rip+0x4b29]        # 20720 <dlopen@plt+0x4110>
   1bbf7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb5f2]        # 71f0 <decrypt.cb877afcdd0c01fb@@Base-0x36e0>
   1bbfe:	movaps XMMWORD PTR [rip+0x4b1b],xmm0        # 20720 <dlopen@plt+0x4110>
   1bc05:	xor    BYTE PTR [rip+0x4b24],0xb        # 20730 <dlopen@plt+0x4120>
   1bc0c:	xor    BYTE PTR [rip+0x4b1e],0xb        # 20731 <dlopen@plt+0x4121>
   1bc13:	xor    BYTE PTR [rip+0x4b18],0xb        # 20732 <dlopen@plt+0x4122>
   1bc1a:	xor    BYTE PTR [rip+0x4b12],0xb        # 20733 <dlopen@plt+0x4123>
   1bc21:	xor    BYTE PTR [rip+0x4b0c],0xb        # 20734 <dlopen@plt+0x4124>
   1bc28:	xor    BYTE PTR [rip+0x4b06],0xb        # 20735 <dlopen@plt+0x4125>
   1bc2f:	xor    BYTE PTR [rip+0x4b00],0xb        # 20736 <dlopen@plt+0x4126>
   1bc36:	xor    BYTE PTR [rip+0x4afa],0xb        # 20737 <dlopen@plt+0x4127>
   1bc3d:	xor    BYTE PTR [rip+0x4af4],0xb        # 20738 <dlopen@plt+0x4128>
   1bc44:	xor    BYTE PTR [rip+0x4aee],0xb        # 20739 <dlopen@plt+0x4129>
   1bc4b:	xor    BYTE PTR [rip+0x4ae8],0xb        # 2073a <dlopen@plt+0x412a>
   1bc52:	ret
   1bc53:	int3
   1bc54:	int3
   1bc55:	int3
   1bc56:	int3
   1bc57:	int3
   1bc58:	int3
   1bc59:	int3
   1bc5a:	int3
   1bc5b:	int3
   1bc5c:	int3
   1bc5d:	int3
   1bc5e:	int3
   1bc5f:	int3
   1bc60:	sub    rsp,0xd8
   1bc67:	test   al,al
   1bc69:	je     1bca2 <decrypt.caf0bee9cc13e6d5@@Base+0xb2>
   1bc6b:	movaps XMMWORD PTR [rsp+0x50],xmm0
   1bc70:	movaps XMMWORD PTR [rsp+0x60],xmm1
   1bc75:	movaps XMMWORD PTR [rsp+0x70],xmm2
   1bc7a:	movaps XMMWORD PTR [rsp+0x80],xmm3
   1bc82:	movaps XMMWORD PTR [rsp+0x90],xmm4
   1bc8a:	movaps XMMWORD PTR [rsp+0xa0],xmm5
   1bc92:	movaps XMMWORD PTR [rsp+0xb0],xmm6
   1bc9a:	movaps XMMWORD PTR [rsp+0xc0],xmm7
   1bca2:	mov    QWORD PTR [rsp+0x38],rcx
   1bca7:	mov    QWORD PTR [rsp+0x40],r8
   1bcac:	mov    QWORD PTR [rsp+0x48],r9
   1bcb1:	lea    rax,[rsp+0x20]
   1bcb6:	mov    QWORD PTR [rsp+0x10],rax
   1bcbb:	lea    rax,[rsp+0xe0]
   1bcc3:	mov    QWORD PTR [rsp+0x8],rax
   1bcc8:	movabs rax,0x3000000018
   1bcd2:	mov    QWORD PTR [rsp],rax
   1bcd6:	lea    rcx,[rip+0x4a63]        # 20740 <dlopen@plt+0x4130>
   1bcdd:	mov    r8,rsp
   1bce0:	mov    edx,0x40
   1bce5:	xor    esi,esi
   1bce7:	call   1c360 <__vsprintf_chk@plt>
   1bcec:	add    rsp,0xd8
   1bcf3:	ret
   1bcf4:	int3
   1bcf5:	int3
   1bcf6:	int3
   1bcf7:	int3
   1bcf8:	int3
   1bcf9:	int3
   1bcfa:	int3
   1bcfb:	int3
   1bcfc:	int3
   1bcfd:	int3
   1bcfe:	int3
   1bcff:	int3

000000000001bd00 <decrypt.90d143878542a026@@Base>:
   1bd00:	movaps xmm0,XMMWORD PTR [rip+0x4c69]        # 20970 <dlopen@plt+0x4360>
   1bd07:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb362]        # 7070 <decrypt.cb877afcdd0c01fb@@Base-0x3860>
   1bd0e:	movaps XMMWORD PTR [rip+0x4c5b],xmm0        # 20970 <dlopen@plt+0x4360>
   1bd15:	xor    BYTE PTR [rip+0x4c64],0x83        # 20980 <dlopen@plt+0x4370>
   1bd1c:	xor    BYTE PTR [rip+0x4c5e],0x83        # 20981 <dlopen@plt+0x4371>
   1bd23:	xor    BYTE PTR [rip+0x4c58],0x83        # 20982 <dlopen@plt+0x4372>
   1bd2a:	xor    BYTE PTR [rip+0x4c52],0x83        # 20983 <dlopen@plt+0x4373>
   1bd31:	xor    BYTE PTR [rip+0x4c4c],0x83        # 20984 <dlopen@plt+0x4374>
   1bd38:	xor    BYTE PTR [rip+0x4c46],0x83        # 20985 <dlopen@plt+0x4375>
   1bd3f:	ret

000000000001bd40 <decrypt.4e5458c192a9edbf@@Base>:
   1bd40:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffeb449]        # 7190 <decrypt.cb877afcdd0c01fb@@Base-0x3740>
   1bd47:	movaps xmm1,XMMWORD PTR [rip+0x4bf2]        # 20940 <dlopen@plt+0x4330>
   1bd4e:	xorps  xmm1,xmm0
   1bd51:	movaps XMMWORD PTR [rip+0x4be8],xmm1        # 20940 <dlopen@plt+0x4330>
   1bd58:	xorps  xmm0,XMMWORD PTR [rip+0x4bf1]        # 20950 <dlopen@plt+0x4340>
   1bd5f:	movaps XMMWORD PTR [rip+0x4bea],xmm0        # 20950 <dlopen@plt+0x4340>
   1bd66:	movsd  xmm0,QWORD PTR [rip+0x4bf2]        # 20960 <dlopen@plt+0x4350>
   1bd6e:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb3fb]        # 7170 <decrypt.cb877afcdd0c01fb@@Base-0x3760>
   1bd75:	movlps QWORD PTR [rip+0x4be4],xmm0        # 20960 <dlopen@plt+0x4350>
   1bd7c:	xor    BYTE PTR [rip+0x4be5],0xd6        # 20968 <dlopen@plt+0x4358>
   1bd83:	xor    BYTE PTR [rip+0x4bdf],0xd6        # 20969 <dlopen@plt+0x4359>
   1bd8a:	xor    BYTE PTR [rip+0x4bd9],0xd6        # 2096a <dlopen@plt+0x435a>
   1bd91:	ret
   1bd92:	int3
   1bd93:	int3
   1bd94:	int3
   1bd95:	int3
   1bd96:	int3
   1bd97:	int3
   1bd98:	int3
   1bd99:	int3
   1bd9a:	int3
   1bd9b:	int3
   1bd9c:	int3
   1bd9d:	int3
   1bd9e:	int3
   1bd9f:	int3

000000000001bda0 <decrypt.2060e67bb68a4627@@Base>:
   1bda0:	movaps xmm0,XMMWORD PTR [rip+0xfffffffffffeb149]        # 6ef0 <decrypt.cb877afcdd0c01fb@@Base-0x39e0>
   1bda7:	movaps xmm1,XMMWORD PTR [rip+0x4b62]        # 20910 <dlopen@plt+0x4300>
   1bdae:	xorps  xmm1,xmm0
   1bdb1:	movaps XMMWORD PTR [rip+0x4b58],xmm1        # 20910 <dlopen@plt+0x4300>
   1bdb8:	xorps  xmm0,XMMWORD PTR [rip+0x4b61]        # 20920 <dlopen@plt+0x4310>
   1bdbf:	movaps XMMWORD PTR [rip+0x4b5a],xmm0        # 20920 <dlopen@plt+0x4310>
   1bdc6:	movsd  xmm0,QWORD PTR [rip+0x4b62]        # 20930 <dlopen@plt+0x4320>
   1bdce:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb14b]        # 6f20 <decrypt.cb877afcdd0c01fb@@Base-0x39b0>
   1bdd5:	movlps QWORD PTR [rip+0x4b54],xmm0        # 20930 <dlopen@plt+0x4320>
   1bddc:	xor    BYTE PTR [rip+0x4b55],0x3b        # 20938 <dlopen@plt+0x4328>
   1bde3:	xor    BYTE PTR [rip+0x4b4f],0x3b        # 20939 <dlopen@plt+0x4329>
   1bdea:	ret
   1bdeb:	int3
   1bdec:	int3
   1bded:	int3
   1bdee:	int3
   1bdef:	int3

000000000001bdf0 <decrypt.b349ffd9d3528d2e@@Base>:
   1bdf0:	movaps xmm0,XMMWORD PTR [rip+0x4af9]        # 208f0 <dlopen@plt+0x42e0>
   1bdf7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb382]        # 7180 <decrypt.cb877afcdd0c01fb@@Base-0x3750>
   1bdfe:	movaps XMMWORD PTR [rip+0x4aeb],xmm0        # 208f0 <dlopen@plt+0x42e0>
   1be05:	xor    BYTE PTR [rip+0x4af4],0xd7        # 20900 <dlopen@plt+0x42f0>
   1be0c:	xor    BYTE PTR [rip+0x4aee],0xd7        # 20901 <dlopen@plt+0x42f1>
   1be13:	xor    BYTE PTR [rip+0x4ae8],0xd7        # 20902 <dlopen@plt+0x42f2>
   1be1a:	xor    BYTE PTR [rip+0x4ae2],0xd7        # 20903 <dlopen@plt+0x42f3>
   1be21:	xor    BYTE PTR [rip+0x4adc],0xd7        # 20904 <dlopen@plt+0x42f4>
   1be28:	xor    BYTE PTR [rip+0x4ad6],0xd7        # 20905 <dlopen@plt+0x42f5>
   1be2f:	xor    BYTE PTR [rip+0x4ad0],0xd7        # 20906 <dlopen@plt+0x42f6>
   1be36:	xor    BYTE PTR [rip+0x4aca],0xd7        # 20907 <dlopen@plt+0x42f7>
   1be3d:	xor    BYTE PTR [rip+0x4ac4],0xd7        # 20908 <dlopen@plt+0x42f8>
   1be44:	xor    BYTE PTR [rip+0x4abe],0xd7        # 20909 <dlopen@plt+0x42f9>
   1be4b:	xor    BYTE PTR [rip+0x4ab8],0xd7        # 2090a <dlopen@plt+0x42fa>
   1be52:	ret
   1be53:	int3
   1be54:	int3
   1be55:	int3
   1be56:	int3
   1be57:	int3
   1be58:	int3
   1be59:	int3
   1be5a:	int3
   1be5b:	int3
   1be5c:	int3
   1be5d:	int3
   1be5e:	int3
   1be5f:	int3

000000000001be60 <decrypt.df6bba0e8076703c@@Base>:
   1be60:	movaps xmm0,XMMWORD PTR [rip+0x4a69]        # 208d0 <dlopen@plt+0x42c0>
   1be67:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb542]        # 73b0 <decrypt.cb877afcdd0c01fb@@Base-0x3520>
   1be6e:	movaps XMMWORD PTR [rip+0x4a5b],xmm0        # 208d0 <dlopen@plt+0x42c0>
   1be75:	xor    BYTE PTR [rip+0x4a64],0x29        # 208e0 <dlopen@plt+0x42d0>
   1be7c:	xor    BYTE PTR [rip+0x4a5e],0x29        # 208e1 <dlopen@plt+0x42d1>
   1be83:	xor    BYTE PTR [rip+0x4a58],0x29        # 208e2 <dlopen@plt+0x42d2>
   1be8a:	xor    BYTE PTR [rip+0x4a52],0x29        # 208e3 <dlopen@plt+0x42d3>
   1be91:	xor    BYTE PTR [rip+0x4a4c],0x29        # 208e4 <dlopen@plt+0x42d4>
   1be98:	ret
   1be99:	int3
   1be9a:	int3
   1be9b:	int3
   1be9c:	int3
   1be9d:	int3
   1be9e:	int3
   1be9f:	int3

000000000001bea0 <decrypt.b4878c0300a5f7c@@Base>:
   1bea0:	movaps xmm0,XMMWORD PTR [rip+0x4a09]        # 208b0 <dlopen@plt+0x42a0>
   1bea7:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb2e2]        # 7190 <decrypt.cb877afcdd0c01fb@@Base-0x3740>
   1beae:	movaps XMMWORD PTR [rip+0x49fb],xmm0        # 208b0 <dlopen@plt+0x42a0>
   1beb5:	xor    BYTE PTR [rip+0x4a04],0xd6        # 208c0 <dlopen@plt+0x42b0>
   1bebc:	xor    BYTE PTR [rip+0x49fe],0xd6        # 208c1 <dlopen@plt+0x42b1>
   1bec3:	xor    BYTE PTR [rip+0x49f8],0xd6        # 208c2 <dlopen@plt+0x42b2>
   1beca:	xor    BYTE PTR [rip+0x49f2],0xd6        # 208c3 <dlopen@plt+0x42b3>
   1bed1:	xor    BYTE PTR [rip+0x49ec],0xd6        # 208c4 <dlopen@plt+0x42b4>
   1bed8:	xor    BYTE PTR [rip+0x49e6],0xd6        # 208c5 <dlopen@plt+0x42b5>
   1bedf:	xor    BYTE PTR [rip+0x49e0],0xd6        # 208c6 <dlopen@plt+0x42b6>
   1bee6:	ret
   1bee7:	int3
   1bee8:	int3
   1bee9:	int3
   1beea:	int3
   1beeb:	int3
   1beec:	int3
   1beed:	int3
   1beee:	int3
   1beef:	int3
   1bef0:	push   rbp
   1bef1:	push   r15
   1bef3:	push   r14
   1bef5:	push   r12
   1bef7:	push   rbx
   1bef8:	sub    rsp,0x10
   1befc:	mov    al,BYTE PTR [rip+0x555e]        # 21460 <dlopen@plt+0x4e50>
   1bf02:	mov    BYTE PTR [rsp+0x7],al
   1bf06:	mov    eax,0x12e94483
   1bf0b:	lea    r14,[rip+0x49be]        # 208d0 <dlopen@plt+0x42c0>
   1bf12:	lea    r15,[rip+0x4997]        # 208b0 <dlopen@plt+0x42a0>
   1bf19:	lea    r12,[rip+0x49d0]        # 208f0 <dlopen@plt+0x42e0>
   1bf20:	mov    ebp,0x31ff897c
   1bf25:	mov    ebx,0xe33ee755
   1bf2a:	nop    WORD PTR [rax+rax*1+0x0]
   1bf30:	cmp    eax,0x12e94482
   1bf35:	jle    1bf60 <decrypt.b4878c0300a5f7c@@Base+0xc0>
   1bf37:	cmp    eax,0x6f421a9d
   1bf3c:	je     1bf9d <decrypt.b4878c0300a5f7c@@Base+0xfd>
   1bf3e:	cmp    eax,0x31ff897c
   1bf43:	je     1bfbf <decrypt.b4878c0300a5f7c@@Base+0x11f>
   1bf45:	cmp    eax,0x12e94483
   1bf4a:	jne    1bf30 <decrypt.b4878c0300a5f7c@@Base+0x90>
   1bf4c:	cmp    BYTE PTR [rsp+0x7],0x0
   1bf51:	mov    eax,0x6f421a9d
   1bf56:	cmovne eax,ebx
   1bf59:	jmp    1bf30 <decrypt.b4878c0300a5f7c@@Base+0x90>
   1bf5e:	xchg   ax,ax
   1bf60:	cmp    eax,0xe33ee755
   1bf65:	je     1bfd0 <decrypt.b4878c0300a5f7c@@Base+0x130>
   1bf67:	cmp    eax,0xfa015038
   1bf6c:	jne    1bf30 <decrypt.b4878c0300a5f7c@@Base+0x90>
   1bf6e:	mov    rdi,QWORD PTR [rsp+0x8]
   1bf73:	mov    rsi,r14
   1bf76:	call   1c600 <dlsym@plt>
   1bf7b:	mov    QWORD PTR [rip+0x54d6],rax        # 21458 <dlopen@plt+0x4e48>
   1bf82:	mov    rdi,QWORD PTR [rsp+0x8]
   1bf87:	mov    rsi,r15
   1bf8a:	call   1c600 <dlsym@plt>
   1bf8f:	mov    QWORD PTR [rip+0x54d2],rax        # 21468 <dlopen@plt+0x4e58>
   1bf96:	mov    eax,0x31ff897c
   1bf9b:	jmp    1bf30 <decrypt.b4878c0300a5f7c@@Base+0x90>
   1bf9d:	mov    rdi,r12
   1bfa0:	xor    esi,esi
   1bfa2:	call   1c610 <dlopen@plt>
   1bfa7:	mov    QWORD PTR [rsp+0x8],rax
   1bfac:	cmp    QWORD PTR [rsp+0x8],0x0
   1bfb2:	mov    eax,0xfa015038
   1bfb7:	cmove  eax,ebp
   1bfba:	jmp    1bf30 <decrypt.b4878c0300a5f7c@@Base+0x90>
   1bfbf:	mov    BYTE PTR [rip+0x549a],0x1        # 21460 <dlopen@plt+0x4e50>
   1bfc6:	mov    eax,0xe33ee755
   1bfcb:	jmp    1bf30 <decrypt.b4878c0300a5f7c@@Base+0x90>
   1bfd0:	add    rsp,0x10
   1bfd4:	pop    rbx
   1bfd5:	pop    r12
   1bfd7:	pop    r14
   1bfd9:	pop    r15
   1bfdb:	pop    rbp
   1bfdc:	ret
   1bfdd:	int3
   1bfde:	int3
   1bfdf:	int3

000000000001bfe0 <decrypt.3a344cef30efdcf2@@Base>:
   1bfe0:	xor    BYTE PTR [rip+0x49f9],0xf5        # 209e0 <dlopen@plt+0x43d0>
   1bfe7:	xor    BYTE PTR [rip+0x49f3],0xf5        # 209e1 <dlopen@plt+0x43d1>
   1bfee:	xor    BYTE PTR [rip+0x49ed],0xf5        # 209e2 <dlopen@plt+0x43d2>
   1bff5:	xor    BYTE PTR [rip+0x49e7],0xf5        # 209e3 <dlopen@plt+0x43d3>
   1bffc:	xor    BYTE PTR [rip+0x49e1],0xf5        # 209e4 <dlopen@plt+0x43d4>
   1c003:	xor    BYTE PTR [rip+0x49db],0xf5        # 209e5 <dlopen@plt+0x43d5>
   1c00a:	xor    BYTE PTR [rip+0x49d5],0xf5        # 209e6 <dlopen@plt+0x43d6>
   1c011:	xor    BYTE PTR [rip+0x49cf],0xf5        # 209e7 <dlopen@plt+0x43d7>
   1c018:	xor    BYTE PTR [rip+0x49c9],0xf5        # 209e8 <dlopen@plt+0x43d8>
   1c01f:	xor    BYTE PTR [rip+0x49c3],0xf5        # 209e9 <dlopen@plt+0x43d9>
   1c026:	xor    BYTE PTR [rip+0x49bd],0xf5        # 209ea <dlopen@plt+0x43da>
   1c02d:	xor    BYTE PTR [rip+0x49b7],0xf5        # 209eb <dlopen@plt+0x43db>
   1c034:	xor    BYTE PTR [rip+0x49b1],0xf5        # 209ec <dlopen@plt+0x43dc>
   1c03b:	xor    BYTE PTR [rip+0x49ab],0xf5        # 209ed <dlopen@plt+0x43dd>
   1c042:	xor    BYTE PTR [rip+0x49a5],0xf5        # 209ee <dlopen@plt+0x43de>
   1c049:	ret
   1c04a:	int3
   1c04b:	int3
   1c04c:	int3
   1c04d:	int3
   1c04e:	int3
   1c04f:	int3

000000000001c050 <decrypt.ebea80b8f06e70c7@@Base>:
   1c050:	movaps xmm0,XMMWORD PTR [rip+0x4959]        # 209b0 <dlopen@plt+0x43a0>
   1c057:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeac52]        # 6cb0 <decrypt.cb877afcdd0c01fb@@Base-0x3c20>
   1c05e:	movaps XMMWORD PTR [rip+0x494b],xmm0        # 209b0 <dlopen@plt+0x43a0>
   1c065:	xor    BYTE PTR [rip+0x4954],0xca        # 209c0 <dlopen@plt+0x43b0>
   1c06c:	xor    BYTE PTR [rip+0x494e],0xca        # 209c1 <dlopen@plt+0x43b1>
   1c073:	xor    BYTE PTR [rip+0x4948],0xca        # 209c2 <dlopen@plt+0x43b2>
   1c07a:	xor    BYTE PTR [rip+0x4942],0xca        # 209c3 <dlopen@plt+0x43b3>
   1c081:	xor    BYTE PTR [rip+0x493c],0xca        # 209c4 <dlopen@plt+0x43b4>
   1c088:	xor    BYTE PTR [rip+0x4936],0xca        # 209c5 <dlopen@plt+0x43b5>
   1c08f:	ret

000000000001c090 <decrypt.c5e6f908a4c8cf81@@Base>:
   1c090:	movaps xmm0,XMMWORD PTR [rip+0x48f9]        # 20990 <dlopen@plt+0x4380>
   1c097:	xorps  xmm0,XMMWORD PTR [rip+0xfffffffffffeb062]        # 7100 <decrypt.cb877afcdd0c01fb@@Base-0x37d0>
   1c09e:	movaps XMMWORD PTR [rip+0x48eb],xmm0        # 20990 <dlopen@plt+0x4380>
   1c0a5:	xor    BYTE PTR [rip+0x48f4],0xd9        # 209a0 <dlopen@plt+0x4390>
   1c0ac:	xor    BYTE PTR [rip+0x48ee],0xd9        # 209a1 <dlopen@plt+0x4391>
   1c0b3:	xor    BYTE PTR [rip+0x48e8],0xd9        # 209a2 <dlopen@plt+0x4392>
   1c0ba:	xor    BYTE PTR [rip+0x48e2],0xd9        # 209a3 <dlopen@plt+0x4393>
   1c0c1:	xor    BYTE PTR [rip+0x48dc],0xd9        # 209a4 <dlopen@plt+0x4394>
   1c0c8:	xor    BYTE PTR [rip+0x48d6],0xd9        # 209a5 <dlopen@plt+0x4395>
   1c0cf:	xor    BYTE PTR [rip+0x48d0],0xd9        # 209a6 <dlopen@plt+0x4396>
   1c0d6:	xor    BYTE PTR [rip+0x48ca],0xd9        # 209a7 <dlopen@plt+0x4397>
   1c0dd:	xor    BYTE PTR [rip+0x48c4],0xd9        # 209a8 <dlopen@plt+0x4398>
   1c0e4:	xor    BYTE PTR [rip+0x48be],0xd9        # 209a9 <dlopen@plt+0x4399>
   1c0eb:	xor    BYTE PTR [rip+0x48b8],0xd9        # 209aa <dlopen@plt+0x439a>
   1c0f2:	xor    BYTE PTR [rip+0x48b2],0xd9        # 209ab <dlopen@plt+0x439b>
   1c0f9:	ret
   1c0fa:	int3
   1c0fb:	int3
   1c0fc:	int3
   1c0fd:	int3
   1c0fe:	int3
   1c0ff:	int3

000000000001c100 <decrypt.126c7a5ab72cdd8d@@Base>:
   1c100:	xor    BYTE PTR [rip+0x48d2],0x73        # 209d9 <dlopen@plt+0x43c9>
   1c107:	xor    BYTE PTR [rip+0x48cc],0x73        # 209da <dlopen@plt+0x43ca>
   1c10e:	xor    BYTE PTR [rip+0x48c6],0x73        # 209db <dlopen@plt+0x43cb>
   1c115:	xor    BYTE PTR [rip+0x48c0],0x73        # 209dc <dlopen@plt+0x43cc>
   1c11c:	xor    BYTE PTR [rip+0x534d],0x73        # 21470 <dlopen@plt+0x4e60>
   1c123:	xor    BYTE PTR [rip+0x48b3],0x73        # 209dd <dlopen@plt+0x43cd>
   1c12a:	xor    BYTE PTR [rip+0x5340],0x73        # 21471 <dlopen@plt+0x4e61>
   1c131:	xor    BYTE PTR [rip+0x48a6],0x73        # 209de <dlopen@plt+0x43ce>
   1c138:	xor    BYTE PTR [rip+0x48a0],0x73        # 209df <dlopen@plt+0x43cf>
   1c13f:	ret

Disassembly of section .plt:

000000000001c140 <__cxa_finalize@plt-0x10>:
   1c140:	push   QWORD PTR [rip+0x1dba]        # 1df00 <dlopen@plt+0x18f0>
   1c146:	jmp    QWORD PTR [rip+0x1dbc]        # 1df08 <dlopen@plt+0x18f8>
   1c14c:	nop    DWORD PTR [rax+0x0]

000000000001c150 <__cxa_finalize@plt>:
   1c150:	jmp    QWORD PTR [rip+0x1dba]        # 1df10 <dlopen@plt+0x1900>
   1c156:	push   0x0
   1c15b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c160 <__cxa_atexit@plt>:
   1c160:	jmp    QWORD PTR [rip+0x1db2]        # 1df18 <dlopen@plt+0x1908>
   1c166:	push   0x1
   1c16b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c170 <__register_atfork@plt>:
   1c170:	jmp    QWORD PTR [rip+0x1daa]        # 1df20 <dlopen@plt+0x1910>
   1c176:	push   0x2
   1c17b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c180 <__android_log_print@plt>:
   1c180:	jmp    QWORD PTR [rip+0x1da2]        # 1df28 <dlopen@plt+0x1918>
   1c186:	push   0x3
   1c18b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c190 <regcomp@plt>:
   1c190:	jmp    QWORD PTR [rip+0x1d9a]        # 1df30 <dlopen@plt+0x1920>
   1c196:	push   0x4
   1c19b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c1a0 <malloc@plt>:
   1c1a0:	jmp    QWORD PTR [rip+0x1d92]        # 1df38 <dlopen@plt+0x1928>
   1c1a6:	push   0x5
   1c1ab:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c1b0 <strdup@plt>:
   1c1b0:	jmp    QWORD PTR [rip+0x1d8a]        # 1df40 <dlopen@plt+0x1930>
   1c1b6:	push   0x6
   1c1bb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c1c0 <pthread_mutex_lock@plt>:
   1c1c0:	jmp    QWORD PTR [rip+0x1d82]        # 1df48 <dlopen@plt+0x1938>
   1c1c6:	push   0x7
   1c1cb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c1d0 <pthread_mutex_unlock@plt>:
   1c1d0:	jmp    QWORD PTR [rip+0x1d7a]        # 1df50 <dlopen@plt+0x1940>
   1c1d6:	push   0x8
   1c1db:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c1e0 <free@plt>:
   1c1e0:	jmp    QWORD PTR [rip+0x1d72]        # 1df58 <dlopen@plt+0x1948>
   1c1e6:	push   0x9
   1c1eb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c1f0 <__stack_chk_fail@plt>:
   1c1f0:	jmp    QWORD PTR [rip+0x1d6a]        # 1df60 <dlopen@plt+0x1950>
   1c1f6:	push   0xa
   1c1fb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c200 <sigemptyset@plt>:
   1c200:	jmp    QWORD PTR [rip+0x1d62]        # 1df68 <dlopen@plt+0x1958>
   1c206:	push   0xb
   1c20b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c210 <sigaction@plt>:
   1c210:	jmp    QWORD PTR [rip+0x1d5a]        # 1df70 <dlopen@plt+0x1960>
   1c216:	push   0xc
   1c21b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c220 <pthread_create@plt>:
   1c220:	jmp    QWORD PTR [rip+0x1d52]        # 1df78 <dlopen@plt+0x1968>
   1c226:	push   0xd
   1c22b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c230 <pthread_cond_signal@plt>:
   1c230:	jmp    QWORD PTR [rip+0x1d4a]        # 1df80 <dlopen@plt+0x1970>
   1c236:	push   0xe
   1c23b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c240 <pthread_join@plt>:
   1c240:	jmp    QWORD PTR [rip+0x1d42]        # 1df88 <dlopen@plt+0x1978>
   1c246:	push   0xf
   1c24b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c250 <regfree@plt>:
   1c250:	jmp    QWORD PTR [rip+0x1d3a]        # 1df90 <dlopen@plt+0x1980>
   1c256:	push   0x10
   1c25b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c260 <siglongjmp@plt>:
   1c260:	jmp    QWORD PTR [rip+0x1d32]        # 1df98 <dlopen@plt+0x1988>
   1c266:	push   0x11
   1c26b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c270 <pthread_self@plt>:
   1c270:	jmp    QWORD PTR [rip+0x1d2a]        # 1dfa0 <dlopen@plt+0x1990>
   1c276:	push   0x12
   1c27b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c280 <pthread_setname_np@plt>:
   1c280:	jmp    QWORD PTR [rip+0x1d22]        # 1dfa8 <dlopen@plt+0x1998>
   1c286:	push   0x13
   1c28b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c290 <pthread_cond_wait@plt>:
   1c290:	jmp    QWORD PTR [rip+0x1d1a]        # 1dfb0 <dlopen@plt+0x19a0>
   1c296:	push   0x14
   1c29b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c2a0 <fopen@plt>:
   1c2a0:	jmp    QWORD PTR [rip+0x1d12]        # 1dfb8 <dlopen@plt+0x19a8>
   1c2a6:	push   0x15
   1c2ab:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c2b0 <fgets@plt>:
   1c2b0:	jmp    QWORD PTR [rip+0x1d0a]        # 1dfc0 <dlopen@plt+0x19b0>
   1c2b6:	push   0x16
   1c2bb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c2c0 <sscanf@plt>:
   1c2c0:	jmp    QWORD PTR [rip+0x1d02]        # 1dfc8 <dlopen@plt+0x19b8>
   1c2c6:	push   0x17
   1c2cb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c2d0 <isspace@plt>:
   1c2d0:	jmp    QWORD PTR [rip+0x1cfa]        # 1dfd0 <dlopen@plt+0x19c0>
   1c2d6:	push   0x18
   1c2db:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c2e0 <strlen@plt>:
   1c2e0:	jmp    QWORD PTR [rip+0x1cf2]        # 1dfd8 <dlopen@plt+0x19c8>
   1c2e6:	push   0x19
   1c2eb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c2f0 <regexec@plt>:
   1c2f0:	jmp    QWORD PTR [rip+0x1cea]        # 1dfe0 <dlopen@plt+0x19d0>
   1c2f6:	push   0x1a
   1c2fb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c300 <strcmp@plt>:
   1c300:	jmp    QWORD PTR [rip+0x1ce2]        # 1dfe8 <dlopen@plt+0x19d8>
   1c306:	push   0x1b
   1c30b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c310 <fclose@plt>:
   1c310:	jmp    QWORD PTR [rip+0x1cda]        # 1dff0 <dlopen@plt+0x19e0>
   1c316:	push   0x1c
   1c31b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c320 <sigsetjmp@plt>:
   1c320:	jmp    QWORD PTR [rip+0x1cd2]        # 1dff8 <dlopen@plt+0x19e8>
   1c326:	push   0x1d
   1c32b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c330 <strstr@plt>:
   1c330:	jmp    QWORD PTR [rip+0x1cca]        # 1e000 <dlopen@plt+0x19f0>
   1c336:	push   0x1e
   1c33b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c340 <mprotect@plt>:
   1c340:	jmp    QWORD PTR [rip+0x1cc2]        # 1e008 <dlopen@plt+0x19f8>
   1c346:	push   0x1f
   1c34b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c350 <__errno@plt>:
   1c350:	jmp    QWORD PTR [rip+0x1cba]        # 1e010 <dlopen@plt+0x1a00>
   1c356:	push   0x20
   1c35b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c360 <__vsprintf_chk@plt>:
   1c360:	jmp    QWORD PTR [rip+0x1cb2]        # 1e018 <dlopen@plt+0x1a08>
   1c366:	push   0x21
   1c36b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c370 <close@plt>:
   1c370:	jmp    QWORD PTR [rip+0x1caa]        # 1e020 <dlopen@plt+0x1a10>
   1c376:	push   0x22
   1c37b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c380 <__open_2@plt>:
   1c380:	jmp    QWORD PTR [rip+0x1ca2]        # 1e028 <dlopen@plt+0x1a18>
   1c386:	push   0x23
   1c38b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c390 <strerror@plt>:
   1c390:	jmp    QWORD PTR [rip+0x1c9a]        # 1e030 <dlopen@plt+0x1a20>
   1c396:	push   0x24
   1c39b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c3a0 <mmap@plt>:
   1c3a0:	jmp    QWORD PTR [rip+0x1c92]        # 1e038 <dlopen@plt+0x1a28>
   1c3a6:	push   0x25
   1c3ab:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c3b0 <lseek@plt>:
   1c3b0:	jmp    QWORD PTR [rip+0x1c8a]        # 1e040 <dlopen@plt+0x1a30>
   1c3b6:	push   0x26
   1c3bb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c3c0 <munmap@plt>:
   1c3c0:	jmp    QWORD PTR [rip+0x1c82]        # 1e048 <dlopen@plt+0x1a38>
   1c3c6:	push   0x27
   1c3cb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c3d0 <access@plt>:
   1c3d0:	jmp    QWORD PTR [rip+0x1c7a]        # 1e050 <dlopen@plt+0x1a40>
   1c3d6:	push   0x28
   1c3db:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c3e0 <memset@plt>:
   1c3e0:	jmp    QWORD PTR [rip+0x1c72]        # 1e058 <dlopen@plt+0x1a48>
   1c3e6:	push   0x29
   1c3eb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c3f0 <__memset_chk@plt>:
   1c3f0:	jmp    QWORD PTR [rip+0x1c6a]        # 1e060 <dlopen@plt+0x1a50>
   1c3f6:	push   0x2a
   1c3fb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c400 <memcpy@plt>:
   1c400:	jmp    QWORD PTR [rip+0x1c62]        # 1e068 <dlopen@plt+0x1a58>
   1c406:	push   0x2b
   1c40b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c410 <__system_property_find@plt>:
   1c410:	jmp    QWORD PTR [rip+0x1c5a]        # 1e070 <dlopen@plt+0x1a60>
   1c416:	push   0x2c
   1c41b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c420 <dl_iterate_phdr@plt>:
   1c420:	jmp    QWORD PTR [rip+0x1c52]        # 1e078 <dlopen@plt+0x1a68>
   1c426:	push   0x2d
   1c42b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c430 <recvmsg@plt>:
   1c430:	jmp    QWORD PTR [rip+0x1c4a]        # 1e080 <dlopen@plt+0x1a70>
   1c436:	push   0x2e
   1c43b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c440 <vsnprintf@plt>:
   1c440:	jmp    QWORD PTR [rip+0x1c42]        # 1e088 <dlopen@plt+0x1a78>
   1c446:	push   0x2f
   1c44b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c450 <__system_property_get@plt>:
   1c450:	jmp    QWORD PTR [rip+0x1c3a]        # 1e090 <dlopen@plt+0x1a80>
   1c456:	push   0x30
   1c45b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c460 <atoi@plt>:
   1c460:	jmp    QWORD PTR [rip+0x1c32]        # 1e098 <dlopen@plt+0x1a88>
   1c466:	push   0x31
   1c46b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c470 <__openat_2@plt>:
   1c470:	jmp    QWORD PTR [rip+0x1c2a]        # 1e0a0 <dlopen@plt+0x1a90>
   1c476:	push   0x32
   1c47b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c480 <unlink@plt>:
   1c480:	jmp    QWORD PTR [rip+0x1c22]        # 1e0a8 <dlopen@plt+0x1a98>
   1c486:	push   0x33
   1c48b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c490 <fstat@plt>:
   1c490:	jmp    QWORD PTR [rip+0x1c1a]        # 1e0b0 <dlopen@plt+0x1aa0>
   1c496:	push   0x34
   1c49b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c4a0 <sendfile@plt>:
   1c4a0:	jmp    QWORD PTR [rip+0x1c12]        # 1e0b8 <dlopen@plt+0x1aa8>
   1c4a6:	push   0x35
   1c4ab:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c4b0 <openat@plt>:
   1c4b0:	jmp    QWORD PTR [rip+0x1c0a]        # 1e0c0 <dlopen@plt+0x1ab0>
   1c4b6:	push   0x36
   1c4bb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c4c0 <read@plt>:
   1c4c0:	jmp    QWORD PTR [rip+0x1c02]        # 1e0c8 <dlopen@plt+0x1ab8>
   1c4c6:	push   0x37
   1c4cb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c4d0 <__read_chk@plt>:
   1c4d0:	jmp    QWORD PTR [rip+0x1bfa]        # 1e0d0 <dlopen@plt+0x1ac0>
   1c4d6:	push   0x38
   1c4db:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c4e0 <write@plt>:
   1c4e0:	jmp    QWORD PTR [rip+0x1bf2]        # 1e0d8 <dlopen@plt+0x1ac8>
   1c4e6:	push   0x39
   1c4eb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c4f0 <dirname@plt>:
   1c4f0:	jmp    QWORD PTR [rip+0x1bea]        # 1e0e0 <dlopen@plt+0x1ad0>
   1c4f6:	push   0x3a
   1c4fb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c500 <mkdir@plt>:
   1c500:	jmp    QWORD PTR [rip+0x1be2]        # 1e0e8 <dlopen@plt+0x1ad8>
   1c506:	push   0x3b
   1c50b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c510 <open@plt>:
   1c510:	jmp    QWORD PTR [rip+0x1bda]        # 1e0f0 <dlopen@plt+0x1ae0>
   1c516:	push   0x3c
   1c51b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c520 <usleep@plt>:
   1c520:	jmp    QWORD PTR [rip+0x1bd2]        # 1e0f8 <dlopen@plt+0x1ae8>
   1c526:	push   0x3d
   1c52b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c530 <creat@plt>:
   1c530:	jmp    QWORD PTR [rip+0x1bca]        # 1e100 <dlopen@plt+0x1af0>
   1c536:	push   0x3e
   1c53b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c540 <creat64@plt>:
   1c540:	jmp    QWORD PTR [rip+0x1bc2]        # 1e108 <dlopen@plt+0x1af8>
   1c546:	push   0x3f
   1c54b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c550 <mkdirat@plt>:
   1c550:	jmp    QWORD PTR [rip+0x1bba]        # 1e110 <dlopen@plt+0x1b00>
   1c556:	push   0x40
   1c55b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c560 <rename@plt>:
   1c560:	jmp    QWORD PTR [rip+0x1bb2]        # 1e118 <dlopen@plt+0x1b08>
   1c566:	push   0x41
   1c56b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c570 <__strlen_chk@plt>:
   1c570:	jmp    QWORD PTR [rip+0x1baa]        # 1e120 <dlopen@plt+0x1b10>
   1c576:	push   0x42
   1c57b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c580 <strncmp@plt>:
   1c580:	jmp    QWORD PTR [rip+0x1ba2]        # 1e128 <dlopen@plt+0x1b18>
   1c586:	push   0x43
   1c58b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c590 <unlinkat@plt>:
   1c590:	jmp    QWORD PTR [rip+0x1b9a]        # 1e130 <dlopen@plt+0x1b20>
   1c596:	push   0x44
   1c59b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c5a0 <renameat@plt>:
   1c5a0:	jmp    QWORD PTR [rip+0x1b92]        # 1e138 <dlopen@plt+0x1b28>
   1c5a6:	push   0x45
   1c5ab:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c5b0 <sendmsg@plt>:
   1c5b0:	jmp    QWORD PTR [rip+0x1b8a]        # 1e140 <dlopen@plt+0x1b30>
   1c5b6:	push   0x46
   1c5bb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c5c0 <strrchr@plt>:
   1c5c0:	jmp    QWORD PTR [rip+0x1b82]        # 1e148 <dlopen@plt+0x1b38>
   1c5c6:	push   0x47
   1c5cb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c5d0 <__strrchr_chk@plt>:
   1c5d0:	jmp    QWORD PTR [rip+0x1b7a]        # 1e150 <dlopen@plt+0x1b40>
   1c5d6:	push   0x48
   1c5db:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c5e0 <realloc@plt>:
   1c5e0:	jmp    QWORD PTR [rip+0x1b72]        # 1e158 <dlopen@plt+0x1b48>
   1c5e6:	push   0x49
   1c5eb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c5f0 <calloc@plt>:
   1c5f0:	jmp    QWORD PTR [rip+0x1b6a]        # 1e160 <dlopen@plt+0x1b50>
   1c5f6:	push   0x4a
   1c5fb:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c600 <dlsym@plt>:
   1c600:	jmp    QWORD PTR [rip+0x1b62]        # 1e168 <dlopen@plt+0x1b58>
   1c606:	push   0x4b
   1c60b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>

000000000001c610 <dlopen@plt>:
   1c610:	jmp    QWORD PTR [rip+0x1b5a]        # 1e170 <dlopen@plt+0x1b60>
   1c616:	push   0x4c
   1c61b:	jmp    1c140 <decrypt.126c7a5ab72cdd8d@@Base+0x40>
