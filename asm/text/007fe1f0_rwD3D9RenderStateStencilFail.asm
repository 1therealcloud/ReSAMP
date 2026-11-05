.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9StencilOpConvTable:byte
extern unk_c98b40:byte
extern unk_c99378:byte
extern unk_c9937c:byte
extern unk_c9a4cc:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateStencilFail
public loc_7fe232
public loc_7fe238
.text segment byte public use32 'CODE'
__rwD3D9RenderStateStencilFail:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4cc]
cmp ecx, eax
je short loc_7fe238
mov eax, dword ptr [ecx*4 + __RwD3D9StencilOpConvTable]
mov dword ptr ds:[unk_c99378], eax
mov eax, dword ptr ds:[unk_c9937c]
test eax, eax
jne short loc_7fe232
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9937c], 1
mov dword ptr [eax*4 + unk_c98b40], 035h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe232:
mov dword ptr ds:[unk_c9a4cc], ecx
loc_7fe238:
mov eax, 1
ret
db 090h,090h
.text ends
end
