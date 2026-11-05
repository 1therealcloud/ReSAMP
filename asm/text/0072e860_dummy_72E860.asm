.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_72E860
.text segment byte public use32 'CODE'
dummy_72E860:
mov eax, ecx
mov dword ptr [eax], 0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
