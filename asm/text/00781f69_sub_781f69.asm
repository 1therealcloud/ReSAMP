.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_781f69
public loc_781f77
public loc_781f7a
public loc_781f8c
.text segment byte public use32 'CODE'
sub_781f69:
push ebp
mov ebp, esp
cmp dword ptr [ebp + 8], 0
jne short loc_781f77
mov eax, dword ptr [ebp + 0Ch]
jmp short loc_781f8c
loc_781f77:
lea eax, [ebp + 8]
loc_781f7a:
mov eax, dword ptr [eax]
add eax, 0Ch
cmp dword ptr [eax], 0
jne short loc_781f7a
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax], ecx
mov eax, dword ptr [ebp + 8]
loc_781f8c:
pop ebp
ret 8
.text ends
end
