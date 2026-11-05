.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DAdapterIndex:byte
extern __RwD3DAdapterType:byte
extern __RwDirect3DObject:byte
extern unk_c9bef0:byte
extern unk_c9bf0c:byte
public __rwD3D9CheckAutoMipmapGenCameraCubeTextureFormat
public loc_4cc0ae
.text segment byte public use32 'CODE'
__rwD3D9CheckAutoMipmapGenCameraCubeTextureFormat:
test dword ptr ds:[unk_c9bf0c], 040000000h
je short loc_4cc0ae
mov eax, dword ptr ds:[unk_c9bef0]
mov ecx, dword ptr ds:[__RwDirect3DObject]
mov edx, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 8]
push esi
push 5
push 0401h
push eax
mov eax, dword ptr ds:[__RwD3DAdapterType]
push eax
mov eax, dword ptr ds:[__RwD3DAdapterIndex]
push eax
push ecx
call dword ptr [edx + 028h]
neg eax
sbb eax, eax
inc eax
pop esi
ret
loc_4cc0ae:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
