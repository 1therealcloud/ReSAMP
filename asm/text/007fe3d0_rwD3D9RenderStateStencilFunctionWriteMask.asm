.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98b40:byte
extern unk_c993a8:byte
extern unk_c993ac:byte
extern unk_c9a4e4:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateStencilFunctionWriteMask
public loc_7fe40c
public loc_7fe412
.text segment byte public use32 'CODE'
__rwD3D9RenderStateStencilFunctionWriteMask:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4e4]
cmp ecx, eax
je short loc_7fe412
mov eax, dword ptr ds:[unk_c993ac]
mov dword ptr ds:[unk_c993a8], ecx
test eax, eax
jne short loc_7fe40c
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c993ac], 1
mov dword ptr [eax*4 + unk_c98b40], 03Bh
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe40c:
mov dword ptr ds:[unk_c9a4e4], ecx
loc_7fe412:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
