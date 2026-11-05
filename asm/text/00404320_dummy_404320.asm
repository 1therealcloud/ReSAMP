.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_404320
.text segment byte public use32 'CODE'
dummy_404320:
mov eax, 0100h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
