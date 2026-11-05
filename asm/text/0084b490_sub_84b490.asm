.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_85a5b0:byte
extern unk_a9ada0:byte
public sub_84b490
.text segment byte public use32 'CODE'
sub_84b490:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_85a5b0]
fstp dword ptr ds:[unk_a9ada0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
