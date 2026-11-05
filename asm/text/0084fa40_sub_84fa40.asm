.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866e58:byte
extern unk_bb4230:byte
public sub_84fa40
.text segment byte public use32 'CODE'
sub_84fa40:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866e58]
fstp dword ptr ds:[unk_bb4230]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
