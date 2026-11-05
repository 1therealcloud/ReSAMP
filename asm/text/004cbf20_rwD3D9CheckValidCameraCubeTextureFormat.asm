.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DAdapterIndex:byte
extern __RwD3DAdapterType:byte
extern __RwDirect3DObject:byte
extern unk_c9bef0:byte
extern unk_c9c068:byte
public __rwD3D9CheckValidCameraCubeTextureFormat
public loc_4cbf71
.text segment byte public use32 'CODE'
__rwD3D9CheckValidCameraCubeTextureFormat:
mov edx, dword ptr ds:[__RwD3DAdapterType]
mov eax, dword ptr ds:[__RwDirect3DObject]
mov ecx, dword ptr [eax]
push esi
mov esi, dword ptr ds:[unk_c9bef0]
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
push 5
push 1
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 028h]
test eax, eax
jl short loc_4cbf71
mov edx, dword ptr ds:[unk_c9c068]
mov eax, dword ptr ds:[__RwDirect3DObject]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterType]
push edi
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 030h]
loc_4cbf71:
xor ecx, ecx
test eax, eax
setge cl
pop edi
pop esi
mov eax, ecx
ret
db 090h,090h,090h
.text ends
end
