.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DAdapterIndex:byte
extern __RwD3DAdapterType:byte
extern __RwDirect3DObject:byte
extern unk_c9bef0:byte
public _RwD3D9DeviceSupportsDXTTexture
public loc_7f9d17
public loc_7f9d1e
.text segment byte public use32 'CODE'
_RwD3D9DeviceSupportsDXTTexture:
mov edx, dword ptr ds:[unk_c9bef0]
mov eax, dword ptr ds:[__RwDirect3DObject]
push esi
xor esi, esi
push 031545844h
mov ecx, dword ptr [eax]
push 3
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterType]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 028h]
test eax, eax
jge near ptr loc_7f9d17
mov edx, dword ptr ds:[unk_c9bef0]
mov eax, dword ptr ds:[__RwDirect3DObject]
push 032545844h
push 3
mov ecx, dword ptr [eax]
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterType]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 028h]
test eax, eax
jge near ptr loc_7f9d17
mov edx, dword ptr ds:[unk_c9bef0]
mov eax, dword ptr ds:[__RwDirect3DObject]
push 033545844h
push 3
mov ecx, dword ptr [eax]
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterType]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 028h]
test eax, eax
jge short loc_7f9d17
mov edx, dword ptr ds:[unk_c9bef0]
mov eax, dword ptr ds:[__RwDirect3DObject]
push 034545844h
push 3
mov ecx, dword ptr [eax]
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterType]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 028h]
test eax, eax
jge short loc_7f9d17
mov edx, dword ptr ds:[unk_c9bef0]
mov eax, dword ptr ds:[__RwDirect3DObject]
push 035545844h
push 3
mov ecx, dword ptr [eax]
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterType]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 028h]
test eax, eax
jl short loc_7f9d1e
loc_7f9d17:
mov eax, 1
pop esi
ret
loc_7f9d1e:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
