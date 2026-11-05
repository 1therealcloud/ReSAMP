.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb1e0
public loc_5eb1f3
public loc_5eb211
.text segment byte public use32 'CODE'
sub_5eb1e0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
cmp eax, ecx
je short loc_5eb211
mov edx, dword ptr [esp + 0Ch]
push ebx
push esi
push edi
loc_5eb1f3:
mov esi, edx
mov ebx, dword ptr [esi]
mov edi, eax
mov dword ptr [edi], ebx
mov ebx, dword ptr [esi + 4]
mov dword ptr [edi + 4], ebx
mov esi, dword ptr [esi + 8]
add eax, 0Ch
cmp eax, ecx
mov dword ptr [edi + 8], esi
jne short loc_5eb1f3
pop edi
pop esi
pop ebx
loc_5eb211:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
