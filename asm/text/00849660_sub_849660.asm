.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_858c40:byte
extern unk_969008:byte
public sub_849660
.text segment byte public use32 'CODE'
sub_849660:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_858c40]
fstp dword ptr ds:[unk_969008]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
