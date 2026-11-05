.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_c9808c:byte
public __rwD3D9SetDepthStencilSurface
public loc_7f5f13
.text segment byte public use32 'CODE'
__rwD3D9SetDepthStencilSurface:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9808c]
cmp ecx, eax
je short loc_7f5f13
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c9808c], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 09Ch]
loc_7f5f13:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
