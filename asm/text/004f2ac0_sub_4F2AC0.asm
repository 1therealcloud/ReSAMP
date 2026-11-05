.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F2AC0
public loc_4f2ad7
.text segment byte public use32 'CODE'
_sub_4F2AC0:
mov eax, dword ptr [ecx + 0A0h]
test eax, eax
jne short loc_4f2ad7
mov eax, dword ptr [ecx + 0A4h]
test eax, eax
jne short loc_4f2ad7
xor al, al
ret
loc_4f2ad7:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
