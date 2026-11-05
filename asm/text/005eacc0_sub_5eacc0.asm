.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eacc0
public loc_5eacd3
public loc_5eacf4
.text segment byte public use32 'CODE'
sub_5eacc0:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
cmp edx, eax
mov ecx, dword ptr [esp + 010h]
je short loc_5eacf4
push ebx
push esi
push edi
loc_5eacd3:
sub eax, 0Ch
sub ecx, 0Ch
cmp eax, edx
mov esi, eax
mov ebx, dword ptr [esi]
mov edi, ecx
mov dword ptr [edi], ebx
mov ebx, dword ptr [esi + 4]
mov dword ptr [edi + 4], ebx
mov esi, dword ptr [esi + 8]
mov dword ptr [edi + 8], esi
jne short loc_5eacd3
pop edi
pop esi
pop ebx
loc_5eacf4:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
