.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cc028:byte
extern unk_8cc02c:byte
extern unk_b6bab4:byte
public sub_84d2d0
.text segment byte public use32 'CODE'
sub_84d2d0:
fld dword ptr ds:[unk_8cc02c]
fsub dword ptr ds:[unk_8cc028]
fstp dword ptr ds:[unk_b6bab4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
