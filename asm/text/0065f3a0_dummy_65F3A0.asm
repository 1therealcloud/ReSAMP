.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_65F3A0
.text segment byte public use32 'CODE'
dummy_65F3A0:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 020h], eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
