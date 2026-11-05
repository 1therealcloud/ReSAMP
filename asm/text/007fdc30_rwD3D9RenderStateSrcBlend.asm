.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9BlendConvTable:byte
extern unk_c98b40:byte
extern unk_c99268:byte
extern unk_c9926c:byte
extern unk_c9a5c8:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateSrcBlend
public loc_7fdc72
public loc_7fdc78
.text segment byte public use32 'CODE'
__rwD3D9RenderStateSrcBlend:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a5c8]
cmp ecx, eax
je short loc_7fdc78
mov eax, dword ptr [ecx*4 + __RwD3D9BlendConvTable]
mov dword ptr ds:[unk_c99268], eax
mov eax, dword ptr ds:[unk_c9926c]
test eax, eax
jne short loc_7fdc72
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9926c], 1
mov dword ptr [eax*4 + unk_c98b40], 013h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fdc72:
mov dword ptr ds:[unk_c9a5c8], ecx
loc_7fdc78:
mov eax, 1
ret
db 090h,090h
.text ends
end
