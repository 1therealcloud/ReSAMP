.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cc020:byte
extern unk_8cc024:byte
extern unk_b6bab0:byte
public sub_84d2b0
.text segment byte public use32 'CODE'
sub_84d2b0:
fld dword ptr ds:[unk_8cc024]
fsub dword ptr ds:[unk_8cc020]
fstp dword ptr ds:[unk_b6bab0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
