.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9AddressConvTable:byte
extern __RwD3DDevice:byte
extern unk_c98940:byte
extern unk_c9a510:byte
public __rwD3D9RenderStateTextureAddressV
public loc_7fdb73
.text segment byte public use32 'CODE'
__rwD3D9RenderStateTextureAddressV:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9a510]
cmp eax, ecx
je short loc_7fdb73
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c9a510], eax
mov eax, dword ptr [eax*4 + __RwD3D9AddressConvTable]
push eax
mov dword ptr ds:[unk_c98940], eax
mov edx, dword ptr [ecx]
push 2
push 0
push ecx
call dword ptr [edx + 0114h]
loc_7fdb73:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
