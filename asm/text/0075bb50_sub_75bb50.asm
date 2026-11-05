.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_75bb50
public loc_75bb62
public loc_75bb6c
public loc_75bb74
.text segment byte public use32 'CODE'
sub_75bb50:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov edx, dword ptr [ecx + 018h]
test edx, edx
jbe short loc_75bb74
push esi
add ecx, 01Ch
push edi
loc_75bb62:
mov esi, dword ptr [ecx]
mov edi, dword ptr [esi + 01Ch]
test edi, edi
je short loc_75bb6c
inc eax
loc_75bb6c:
add ecx, 4
dec edx
jne short loc_75bb62
pop edi
pop esi
loc_75bb74:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
