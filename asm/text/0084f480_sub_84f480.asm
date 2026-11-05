.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_866d1c:byte
extern unk_baf618:byte
public sub_84f480
.text segment byte public use32 'CODE'
sub_84f480:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_866d1c]
fstp dword ptr ds:[unk_baf618]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
