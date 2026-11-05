.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c900c8:byte
public _sub_5536E0
.text segment byte public use32 'CODE'
_sub_5536E0:
mov eax, offset unk_c900c8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
