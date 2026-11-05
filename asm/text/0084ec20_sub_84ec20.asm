.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_865048:byte
extern unk_ba1774:byte
public sub_84ec20
.text segment byte public use32 'CODE'
sub_84ec20:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_865048]
fstp dword ptr ds:[unk_ba1774]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
