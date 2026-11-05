.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_5F68F0
.text segment byte public use32 'CODE'
dummy_5F68F0:
mov eax, 0Ah
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
