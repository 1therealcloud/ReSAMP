.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9ShadeModeConvTable:byte
extern unk_c98b40:byte
extern unk_c99218:byte
extern unk_c9921c:byte
extern unk_c9a504:byte
extern unk_c9a5ec:byte
public _rwD3D9RenderStateShadeMode
public loc_7fecb2
public loc_7fecb8
.text segment byte public use32 'CODE'
_rwD3D9RenderStateShadeMode:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a504]
cmp ecx, eax
je short loc_7fecb8
mov eax, dword ptr [ecx*4 + __RwD3D9ShadeModeConvTable]
mov dword ptr ds:[unk_c99218], eax
mov eax, dword ptr ds:[unk_c9921c]
test eax, eax
jne short loc_7fecb2
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9921c], 1
mov dword ptr [eax*4 + unk_c98b40], 9
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fecb2:
mov dword ptr ds:[unk_c9a504], ecx
loc_7fecb8:
mov eax, 1
ret
db 090h,090h
.text ends
end
