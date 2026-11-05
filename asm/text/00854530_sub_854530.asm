.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872518:byte
extern unk_c3a1ec:byte
public sub_854530
.text segment byte public use32 'CODE'
sub_854530:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872518]
fstp dword ptr ds:[unk_c3a1ec]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
