.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c8e0e0:byte
public _sub_5536D0
.text segment byte public use32 'CODE'
_sub_5536D0:
mov eax, offset unk_c8e0e0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
