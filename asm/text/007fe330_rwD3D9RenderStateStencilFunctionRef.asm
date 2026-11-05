.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98b40:byte
extern unk_c99398:byte
extern unk_c9939c:byte
extern unk_c9a4dc:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateStencilFunctionRef
public loc_7fe36c
public loc_7fe372
.text segment byte public use32 'CODE'
__rwD3D9RenderStateStencilFunctionRef:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4dc]
cmp ecx, eax
je short loc_7fe372
mov eax, dword ptr ds:[unk_c9939c]
mov dword ptr ds:[unk_c99398], ecx
test eax, eax
jne short loc_7fe36c
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9939c], 1
mov dword ptr [eax*4 + unk_c98b40], 039h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe36c:
mov dword ptr ds:[unk_c9a4dc], ecx
loc_7fe372:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
