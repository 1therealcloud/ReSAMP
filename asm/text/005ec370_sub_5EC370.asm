.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EC370
public loc_5ec385
public loc_5ec391
.text segment byte public use32 'CODE'
_sub_5EC370:
mov edx, dword ptr [ecx + 8]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea eax, [edi + 4]
cmp eax, edx
je short loc_5ec391
mov esi, edi
sub esi, eax
loc_5ec385:
mov ebx, dword ptr [eax]
mov dword ptr [esi + eax*1], ebx
add eax, 4
cmp eax, edx
jne short loc_5ec385
loc_5ec391:
add dword ptr [ecx + 8], -4
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], edi
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
