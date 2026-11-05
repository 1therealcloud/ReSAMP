.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb2e0
public loc_5eb2f5
public loc_5eb304
public loc_5eb30d
.text segment byte public use32 'CODE'
sub_5eb2e0:
mov eax, dword ptr [esp + 8]
test eax, eax
jbe short loc_5eb30d
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
mov edx, eax
mov eax, dword ptr [esp + 0Ch]
push edi
loc_5eb2f5:
test eax, eax
je short loc_5eb304
mov ecx, 5
mov esi, ebx
mov edi, eax
rep movsd
loc_5eb304:
add eax, 014h
dec edx
jne short loc_5eb2f5
pop edi
pop esi
pop ebx
loc_5eb30d:
ret
db 090h,090h
.text ends
end
