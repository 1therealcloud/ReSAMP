.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_633C70
.text segment byte public use32 'CODE'
dummy_633C70:
mov eax, dword ptr [ecx + 010h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
