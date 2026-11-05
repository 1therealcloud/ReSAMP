.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_5F6410
.text segment byte public use32 'CODE'
dummy_5F6410:
mov eax, 6
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
