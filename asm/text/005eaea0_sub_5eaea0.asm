.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eaea0
public loc_5eaeb3
public loc_5eaecb
public loc_5eaed8
.text segment byte public use32 'CODE'
sub_5eaea0:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
cmp ecx, edx
mov eax, dword ptr [esp + 0Ch]
je short loc_5eaed8
push ebx
push esi
push edi
loc_5eaeb3:
test eax, eax
je short loc_5eaecb
mov esi, ecx
mov ebx, dword ptr [esi]
mov edi, eax
mov dword ptr [edi], ebx
mov ebx, dword ptr [esi + 4]
mov dword ptr [edi + 4], ebx
mov esi, dword ptr [esi + 8]
mov dword ptr [edi + 8], esi
loc_5eaecb:
add ecx, 0Ch
add eax, 0Ch
cmp ecx, edx
jne short loc_5eaeb3
pop edi
pop esi
pop ebx
loc_5eaed8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
