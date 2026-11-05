.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eac50
public loc_5eac63
public loc_5eac82
.text segment byte public use32 'CODE'
sub_5eac50:
mov eax, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp ebx, eax
je short loc_5eac82
mov edx, dword ptr [esp + 014h]
push esi
push edi
loc_5eac63:
sub eax, 014h
sub edx, 014h
cmp eax, ebx
mov ecx, 5
mov esi, eax
mov edi, edx
rep movsd
jne short loc_5eac63
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr [eax], edx
pop ebx
ret
loc_5eac82:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax], ecx
pop ebx
ret
db 090h,090h
.text ends
end
