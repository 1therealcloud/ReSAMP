.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_53e8d0
public loc_53e8e0
public loc_53e90d
.text segment byte public use32 'CODE'
sub_53e8d0:
mov eax, dword ptr [ecx + 8]
push esi
lea esi, [ecx + 0Ch]
cmp eax, esi
je short loc_53e90d
push ebx
lea edx, [ecx + 018h]
push edi
loc_53e8e0:
mov edi, dword ptr [eax + 8]
mov ebx, dword ptr [eax + 4]
mov dword ptr [edi + 4], ebx
mov edi, dword ptr [eax + 4]
mov ebx, dword ptr [eax + 8]
mov dword ptr [edi + 8], ebx
mov edi, dword ptr [edx + 8]
mov dword ptr [eax + 8], edi
mov edi, dword ptr [edx + 8]
mov dword ptr [edi + 4], eax
mov dword ptr [eax + 4], edx
mov dword ptr [edx + 8], eax
mov eax, dword ptr [ecx + 8]
cmp eax, esi
jne short loc_53e8e0
pop edi
pop ebx
loc_53e90d:
pop esi
ret
db 090h
.text ends
end
