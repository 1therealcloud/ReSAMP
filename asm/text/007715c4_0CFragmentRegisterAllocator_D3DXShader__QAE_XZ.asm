.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CFragmentRegisterAllocator@D3DXShader@@QAE@XZ
.text segment byte public use32 'CODE'
??0CFragmentRegisterAllocator@D3DXShader@@QAE@XZ:
push edi
mov edx, ecx
push 7
pop ecx
xor eax, eax
mov edi, edx
rep stosd
mov eax, edx
pop edi
ret
.text ends
end
