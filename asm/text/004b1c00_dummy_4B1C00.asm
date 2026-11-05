.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4B1C00
.text segment byte public use32 'CODE'
dummy_4B1C00:
mov eax, 025h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
