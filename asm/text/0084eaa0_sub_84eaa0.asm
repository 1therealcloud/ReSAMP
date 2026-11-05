.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_864ff4:byte
extern unk_b9b7dc:byte
public sub_84eaa0
.text segment byte public use32 'CODE'
sub_84eaa0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_864ff4]
fstp dword ptr ds:[unk_b9b7dc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
