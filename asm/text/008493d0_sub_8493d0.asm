.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858c30:byte
extern unk_9689ec:byte
public sub_8493d0
.text segment byte public use32 'CODE'
sub_8493d0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_858c30]
fstp dword ptr ds:[unk_9689ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
