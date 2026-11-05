.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4B1CA0
public loc_4b1cae
.text segment byte public use32 'CODE'
dummy_4B1CA0:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4b1cae
mov eax, dword ptr [eax + 0460h]
ret
loc_4b1cae:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
