.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbcb0:byte
extern unk_8cbcb4:byte
extern unk_b6ba68:byte
public sub_84d050
.text segment byte public use32 'CODE'
sub_84d050:
fld dword ptr ds:[unk_8cbcb4]
fsub dword ptr ds:[unk_8cbcb0]
fstp dword ptr ds:[unk_b6ba68]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
