.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6D1C60
public loc_6d1c79
.text segment byte public use32 'CODE'
_sub_6D1C60:
mov eax, dword ptr [ecx + 0460h]
test eax, eax
je short loc_6d1c79
movsx eax, word ptr [eax + 022h]
cmp eax, dword ptr [esp + 4]
jne short loc_6d1c79
mov al, 1
ret 4
loc_6d1c79:
xor al, al
ret 4
db 090h,090h
.text ends
end
