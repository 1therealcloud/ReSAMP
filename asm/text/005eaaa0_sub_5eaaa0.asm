.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eaaa0
public loc_5eaab1
public loc_5eaabd
.text segment byte public use32 'CODE'
sub_5eaaa0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
cmp eax, ecx
je short loc_5eaabd
mov edx, dword ptr [esp + 0Ch]
push esi
loc_5eaab1:
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
add eax, 4
cmp eax, ecx
jne short loc_5eaab1
pop esi
loc_5eaabd:
ret
db 090h,090h
.text ends
end
