.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ:near
public ??1CFragmentInfo@D3DXShader@@QAE@XZ
.text segment byte public use32 'CODE'
??1CFragmentInfo@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
lea ecx, [esi + 038h]
call near ptr ??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ
lea ecx, [esi + 01Ch]
call near ptr ??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ
mov ecx, esi
pop esi
jmp near ptr ??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ
.text ends
end
