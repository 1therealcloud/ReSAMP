.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_608520
.text segment byte public use32 'CODE'
dummy_608520:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 4], 0
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 010h], 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
