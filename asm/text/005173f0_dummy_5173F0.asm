.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_50e180:near
public dummy_5173F0
.text segment byte public use32 'CODE'
dummy_5173F0:
call near ptr sub_50e180
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
