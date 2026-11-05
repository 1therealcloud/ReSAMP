.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eab80
public loc_5eab93
public loc_5eabb2
.text segment byte public use32 'CODE'
sub_5eab80:
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [esp + 010h]
cmp eax, ebx
je short loc_5eabb2
mov edx, dword ptr [esp + 014h]
push esi
push edi
loc_5eab93:
mov esi, eax
mov edi, edx
add eax, 014h
mov ecx, 5
add edx, 014h
cmp eax, ebx
rep movsd
jne short loc_5eab93
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr [eax], edx
pop ebx
ret
loc_5eabb2:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax], ecx
pop ebx
ret
db 090h,090h
.text ends
end
