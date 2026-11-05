.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85a0c8:byte
extern unk_a957cc:byte
public sub_84afa0
.text segment byte public use32 'CODE'
sub_84afa0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85a0c8]
fstp dword ptr ds:[unk_a957cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
