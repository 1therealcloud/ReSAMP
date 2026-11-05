.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_5FF6B0
.text segment byte public use32 'CODE'
dummy_5FF6B0:
mov eax, 033h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
