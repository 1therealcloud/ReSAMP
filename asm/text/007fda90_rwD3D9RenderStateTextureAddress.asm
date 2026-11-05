.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9AddressConvTable:byte
extern __RwD3DDevice:byte
extern unk_c9893c:byte
extern unk_c98940:byte
extern unk_c9a50c:byte
extern unk_c9a510:byte
public __rwD3D9RenderStateTextureAddress
public loc_7fdac4
public loc_7fdaf2
.text segment byte public use32 'CODE'
__rwD3D9RenderStateTextureAddress:
mov eax, dword ptr ds:[unk_c9a50c]
push esi
mov esi, dword ptr [esp + 8]
cmp esi, eax
je short loc_7fdac4
mov eax, dword ptr [esi*4 + __RwD3D9AddressConvTable]
mov ecx, dword ptr ds:[__RwD3DDevice]
push eax
mov dword ptr ds:[unk_c9a50c], esi
mov dword ptr ds:[unk_c9893c], eax
mov edx, dword ptr [ecx]
push 1
push 0
push ecx
call dword ptr [edx + 0114h]
loc_7fdac4:
cmp esi, dword ptr ds:[unk_c9a510]
je short loc_7fdaf2
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c9a510], esi
mov esi, dword ptr [esi*4 + __RwD3D9AddressConvTable]
push esi
mov dword ptr ds:[unk_c98940], esi
mov ecx, dword ptr [eax]
push 2
push 0
push eax
call dword ptr [ecx + 0114h]
loc_7fdaf2:
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
