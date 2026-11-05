.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F5C40
public loc_4f5c56
.text segment byte public use32 'CODE'
_sub_4F5C40:
mov eax, dword ptr [ecx + 4]
mov ax, word ptr [eax + 022h]
cmp ax, 01E7h
je short loc_4f5c56
cmp ax, 01E8h
je short loc_4f5c56
xor al, al
ret
loc_4f5c56:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
