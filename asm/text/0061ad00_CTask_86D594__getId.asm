.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86D594__getId
.text segment byte public use32 'CODE'
CTask_86D594__getId:
movzx eax, word ptr [ecx + 06Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
