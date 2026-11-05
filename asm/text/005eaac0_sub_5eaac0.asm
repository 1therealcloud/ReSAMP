.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eaac0
public loc_5eaad3
public loc_5eaae8
.text segment byte public use32 'CODE'
sub_5eaac0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
cmp eax, edx
je short loc_5eaae8
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
push edi
loc_5eaad3:
mov edi, eax
add eax, 014h
cmp eax, edx
mov ecx, 5
mov esi, ebx
rep movsd
jne short loc_5eaad3
pop edi
pop esi
pop ebx
loc_5eaae8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
