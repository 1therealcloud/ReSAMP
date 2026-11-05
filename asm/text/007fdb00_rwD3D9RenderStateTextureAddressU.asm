.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9AddressConvTable:byte
extern __RwD3DDevice:byte
extern unk_c9893c:byte
extern unk_c9a50c:byte
public __rwD3D9RenderStateTextureAddressU
public loc_7fdb33
.text segment byte public use32 'CODE'
__rwD3D9RenderStateTextureAddressU:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9a50c]
cmp eax, ecx
je short loc_7fdb33
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c9a50c], eax
mov eax, dword ptr [eax*4 + __RwD3D9AddressConvTable]
push eax
mov dword ptr ds:[unk_c9893c], eax
mov edx, dword ptr [ecx]
push 1
push 0
push ecx
call dword ptr [edx + 0114h]
loc_7fdb33:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
