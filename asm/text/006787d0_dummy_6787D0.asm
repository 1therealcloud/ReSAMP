.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6787D0
public loc_6787e9
.text segment byte public use32 'CODE'
dummy_6787D0:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
je short loc_6787e9
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CFh
jne short loc_6787e9
mov eax, 1
ret
loc_6787e9:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
