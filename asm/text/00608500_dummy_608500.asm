.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_608500
.text segment byte public use32 'CODE'
dummy_608500:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 010h], 0
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
