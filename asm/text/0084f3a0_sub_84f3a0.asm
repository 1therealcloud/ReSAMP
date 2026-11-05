.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866d10:byte
extern unk_baf5fc:byte
public sub_84f3a0
.text segment byte public use32 'CODE'
sub_84f3a0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_866d10]
fstp dword ptr ds:[unk_baf5fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
