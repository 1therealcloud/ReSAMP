.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbf04:byte
extern unk_8cbf08:byte
extern unk_b6ba78:byte
public sub_84d0d0
.text segment byte public use32 'CODE'
sub_84d0d0:
fld dword ptr ds:[unk_8cbf04]
fsub dword ptr ds:[unk_8cbf08]
fstp dword ptr ds:[unk_b6ba78]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
