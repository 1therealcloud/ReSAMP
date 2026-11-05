.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ:near
extern sub_7ad12b:near
extern unk_8819f0:byte
public sub_7aafc8
.text segment byte public use32 'CODE'
sub_7aafc8:
push esi
mov esi, ecx
lea ecx, [esi + 012Ch]
mov dword ptr [esi], offset unk_8819f0
call near ptr ??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ
lea ecx, [esi + 010Ch]
call near ptr ??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ
mov ecx, esi
pop esi
jmp near ptr sub_7ad12b
.text ends
end
