.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9StencilOpConvTable:byte
extern unk_c98b40:byte
extern unk_c99388:byte
extern unk_c9938c:byte
extern unk_c9a4d4:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateStencilPass
public loc_7fe2d2
public loc_7fe2d8
.text segment byte public use32 'CODE'
__rwD3D9RenderStateStencilPass:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4d4]
cmp ecx, eax
je short loc_7fe2d8
mov eax, dword ptr [ecx*4 + __RwD3D9StencilOpConvTable]
mov dword ptr ds:[unk_c99388], eax
mov eax, dword ptr ds:[unk_c9938c]
test eax, eax
jne short loc_7fe2d2
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9938c], 1
mov dword ptr [eax*4 + unk_c98b40], 037h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe2d2:
mov dword ptr ds:[unk_c9a4d4], ecx
loc_7fe2d8:
mov eax, 1
ret
db 090h,090h
.text ends
end
