.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_63AB70
public loc_63ab85
.text segment byte public use32 'CODE'
dummy_63AB70:
mov dl, byte ptr [ecx + 010h]
xor eax, eax
test dl, 1
je short loc_63ab85
cmp dword ptr [ecx + 014h], 8
jne short loc_63ab85
mov eax, 0Ah
loc_63ab85:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
