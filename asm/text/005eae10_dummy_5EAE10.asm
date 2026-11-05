.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_5EAE10
public loc_5eae21
public loc_5eae29
public loc_5eae34
.text segment byte public use32 'CODE'
dummy_5EAE10:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
cmp ecx, edx
mov eax, dword ptr [esp + 0Ch]
je short loc_5eae34
push esi
loc_5eae21:
test eax, eax
je short loc_5eae29
mov esi, dword ptr [ecx]
mov dword ptr [eax], esi
loc_5eae29:
add ecx, 4
add eax, 4
cmp ecx, edx
jne short loc_5eae21
pop esi
loc_5eae34:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
