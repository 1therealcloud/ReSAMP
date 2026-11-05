.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c925a4:byte
public _WorldRemoveClumpCamera
public loc_75165b
.text segment byte public use32 'CODE'
_WorldRemoveClumpCamera:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c925a4]
add ecx, eax
xor edx, edx
cmp ecx, edx
push esi
je short loc_75165b
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [ecx + 0Ch]
cmp esi, edi
pop edi
jne short loc_75165b
cmp dword ptr [ecx + 0Ch], edx
je short loc_75165b
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 8], edx
loc_75165b:
pop esi
ret
db 090h,090h,090h
.text ends
end
