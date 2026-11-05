.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9CmpFuncConvTable:byte
extern unk_c98b40:byte
extern unk_c99390:byte
extern unk_c99394:byte
extern unk_c9a4d8:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateStencilFunction
public loc_7fe322
public loc_7fe328
.text segment byte public use32 'CODE'
__rwD3D9RenderStateStencilFunction:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9a4d8]
cmp ecx, eax
je short loc_7fe328
mov eax, dword ptr [ecx*4 + __RwD3D9CmpFuncConvTable]
mov dword ptr ds:[unk_c99390], eax
mov eax, dword ptr ds:[unk_c99394]
test eax, eax
jne short loc_7fe322
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99394], 1
mov dword ptr [eax*4 + unk_c98b40], 038h
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fe322:
mov dword ptr ds:[unk_c9a4d8], ecx
loc_7fe328:
mov eax, 1
ret
db 090h,090h
.text ends
end
