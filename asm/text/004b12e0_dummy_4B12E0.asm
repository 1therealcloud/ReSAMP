.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4B12E0
.text segment byte public use32 'CODE'
dummy_4B12E0:
mov eax, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
