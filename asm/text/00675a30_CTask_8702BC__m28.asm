.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_8702BC__m28
public loc_675a3c
.text segment byte public use32 'CODE'
CTask_8702BC__m28:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_675a3c
xor eax, eax
ret 4
loc_675a3c:
mov eax, dword ptr [ecx + 8]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
