.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c926b0:byte
public __rpD3D9LightCopy
public loc_755d12
.text segment byte public use32 'CODE'
__rpD3D9LightCopy:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
test edx, edx
je short loc_755d12
test eax, eax
je short loc_755d12
mov ecx, dword ptr ds:[unk_c926b0]
push esi
add edx, ecx
add ecx, eax
mov esi, dword ptr [edx]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [edx + 8]
mov dword ptr [ecx + 8], esi
pop esi
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 0Ch], edx
loc_755d12:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
