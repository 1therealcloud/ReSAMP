.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb340
public loc_5eb355
public loc_5eb36d
public loc_5eb376
.text segment byte public use32 'CODE'
sub_5eb340:
mov eax, dword ptr [esp + 8]
test eax, eax
jbe short loc_5eb376
mov edx, dword ptr [esp + 0Ch]
push ebx
push esi
mov ecx, eax
mov eax, dword ptr [esp + 0Ch]
push edi
loc_5eb355:
test eax, eax
je short loc_5eb36d
mov esi, edx
mov ebx, dword ptr [esi]
mov edi, eax
mov dword ptr [edi], ebx
mov ebx, dword ptr [esi + 4]
mov dword ptr [edi + 4], ebx
mov esi, dword ptr [esi + 8]
mov dword ptr [edi + 8], esi
loc_5eb36d:
add eax, 0Ch
dec ecx
jne short loc_5eb355
pop edi
pop esi
pop ebx
loc_5eb376:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
