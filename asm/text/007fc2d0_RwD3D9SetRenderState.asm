.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98b40:byte
extern unk_c991d0:byte
extern unk_c991d4:byte
extern unk_c9a5ec:byte
public _RwD3D9SetRenderState
public loc_7fc312
.text segment byte public use32 'CODE'
_RwD3D9SetRenderState:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
cmp dword ptr [eax*8 + unk_c991d0], ecx
je short loc_7fc312
mov dword ptr [eax*8 + unk_c991d0], ecx
mov ecx, dword ptr [eax*8 + unk_c991d4]
test ecx, ecx
jne short loc_7fc312
mov ecx, dword ptr ds:[unk_c9a5ec]
mov dword ptr [eax*8 + unk_c991d4], 1
mov dword ptr [ecx*4 + unk_c98b40], eax
inc ecx
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fc312:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
