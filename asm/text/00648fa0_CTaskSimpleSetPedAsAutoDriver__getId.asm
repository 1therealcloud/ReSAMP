.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskSimpleSetPedAsAutoDriver__getId
.text segment byte public use32 'CODE'
CTaskSimpleSetPedAsAutoDriver__getId:
mov eax, 033Bh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
