.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86F044__m18
public loc_6492f7
.text segment byte public use32 'CODE'
CTask_86F044__m18:
cmp dword ptr [esp + 8], 2
jne short loc_6492f7
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
mov dword ptr [esp + 8], 2
jmp dword ptr [eax + 018h]
loc_6492f7:
xor al, al
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
