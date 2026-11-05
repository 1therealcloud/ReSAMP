.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4241B0
.text segment byte public use32 'CODE'
dummy_4241B0:
mov eax, ecx
mov word ptr [eax], 0FFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
