.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9StencilOpConvTable:byte
extern unk_c98b40:byte
extern unk_c99380:byte
extern unk_c99384:byte
extern unk_c9a4d0:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateStencilZFail
public loc_7fe282
public loc_7fe288
.text segment byte public use32 'CODE'
__rwD3D9RenderStateStencilZFail:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4d0]
cmp ecx, eax
je short loc_7fe288
mov eax, dword ptr [ecx*4 + __RwD3D9StencilOpConvTable]
mov dword ptr ds:[unk_c99380], eax
mov eax, dword ptr ds:[unk_c99384]
test eax, eax
jne short loc_7fe282
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99384], 1
mov dword ptr [eax*4 + unk_c98b40], 036h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe282:
mov dword ptr ds:[unk_c9a4d0], ecx
loc_7fe288:
mov eax, 1
ret
db 090h,090h
.text ends
end
