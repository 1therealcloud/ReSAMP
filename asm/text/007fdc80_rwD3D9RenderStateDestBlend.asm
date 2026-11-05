.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9BlendConvTable:byte
extern unk_c98b40:byte
extern unk_c99270:byte
extern unk_c99274:byte
extern unk_c9a5cc:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateDestBlend
public loc_7fdcc2
public loc_7fdcc8
.text segment byte public use32 'CODE'
__rwD3D9RenderStateDestBlend:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a5cc]
cmp ecx, eax
je short loc_7fdcc8
mov eax, dword ptr [ecx*4 + __RwD3D9BlendConvTable]
mov dword ptr ds:[unk_c99270], eax
mov eax, dword ptr ds:[unk_c99274]
test eax, eax
jne short loc_7fdcc2
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99274], 1
mov dword ptr [eax*4 + unk_c98b40], 014h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fdcc2:
mov dword ptr ds:[unk_c9a5cc], ecx
loc_7fdcc8:
mov eax, 1
ret
db 090h,090h
.text ends
end
