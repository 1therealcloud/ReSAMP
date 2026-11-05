.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98b40:byte
extern unk_c993a0:byte
extern unk_c993a4:byte
extern unk_c9a4e0:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateStencilFunctionMask
public loc_7fe3bc
public loc_7fe3c2
.text segment byte public use32 'CODE'
__rwD3D9RenderStateStencilFunctionMask:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4e0]
cmp ecx, eax
je short loc_7fe3c2
mov eax, dword ptr ds:[unk_c993a4]
mov dword ptr ds:[unk_c993a0], ecx
test eax, eax
jne short loc_7fe3bc
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c993a4], 1
mov dword ptr [eax*4 + unk_c98b40], 03Ah
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe3bc:
mov dword ptr ds:[unk_c9a4e0], ecx
loc_7fe3c2:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
