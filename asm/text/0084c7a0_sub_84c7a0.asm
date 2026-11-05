.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8ae5f8:byte
extern unk_8ae5fc:byte
extern unk_b613a8:byte
public sub_84c7a0
.text segment byte public use32 'CODE'
sub_84c7a0:
fld dword ptr ds:[unk_8ae5fc]
fsub dword ptr ds:[unk_8ae5f8]
fstp dword ptr ds:[unk_b613a8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
