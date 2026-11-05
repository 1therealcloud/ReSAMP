.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4B85B0
public loc_4b85c1
.text segment byte public use32 'CODE'
dummy_4B85B0:
mov eax, dword ptr [ecx + 4]
test eax, eax
jne short loc_4b85c1
mov eax, dword ptr [ecx + 8]
test eax, eax
jne short loc_4b85c1
mov eax, dword ptr [ecx + 0Ch]
loc_4b85c1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
