.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98b40:byte
extern unk_c99370:byte
extern unk_c99374:byte
extern unk_c9a4c8:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateStencilEnable
public loc_7fe1dc
public loc_7fe1e2
.text segment byte public use32 'CODE'
__rwD3D9RenderStateStencilEnable:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4c8]
cmp ecx, eax
je short loc_7fe1e2
mov eax, dword ptr ds:[unk_c99374]
mov dword ptr ds:[unk_c99370], ecx
test eax, eax
jne short loc_7fe1dc
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99374], 1
mov dword ptr [eax*4 + unk_c98b40], 034h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe1dc:
mov dword ptr ds:[unk_c9a4c8], ecx
loc_7fe1e2:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
