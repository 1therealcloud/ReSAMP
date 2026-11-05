.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_883320:byte
public sub_7e1090
.text segment byte public use32 'CODE'
sub_7e1090:
mov eax, offset unk_883320
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
