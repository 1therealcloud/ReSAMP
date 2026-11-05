.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_5FF8E0
.text segment byte public use32 'CODE'
dummy_5FF8E0:
mov eax, 045h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
