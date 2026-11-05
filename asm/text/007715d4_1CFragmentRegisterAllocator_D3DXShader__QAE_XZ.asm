.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_GCRegisterEntryNode@D3DXShader@@QAEPAXI@Z:near
public ??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ
public loc_7715da
public loc_7715e8
.text segment byte public use32 'CODE'
??1CFragmentRegisterAllocator@D3DXShader@@QAE@XZ:
push esi
push edi
mov edi, ecx
xor esi, esi
loc_7715da:
mov ecx, dword ptr [edi + esi*4]
test ecx, ecx
je short loc_7715e8
push 1
call near ptr ??_GCRegisterEntryNode@D3DXShader@@QAEPAXI@Z
loc_7715e8:
inc esi
cmp esi, 7
jb short loc_7715da
pop edi
pop esi
ret
.text ends
end
