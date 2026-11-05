.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cc030:byte
extern unk_8cc034:byte
extern unk_b6bab8:byte
public sub_84d2f0
.text segment byte public use32 'CODE'
sub_84d2f0:
fld dword ptr ds:[unk_8cc034]
fsub dword ptr ds:[unk_8cc030]
fstp dword ptr ds:[unk_b6bab8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
