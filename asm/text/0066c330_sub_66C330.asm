.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_66C330
public loc_66c347
.text segment byte public use32 'CODE'
_sub_66C330:
cmp dword ptr [esp + 8], 2
jne short loc_66c347
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
mov dword ptr [esp + 8], 2
jmp dword ptr [eax + 018h]
loc_66c347:
xor al, al
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
