.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866ed8:byte
extern unk_bb4a6c:byte
public sub_84fc00
.text segment byte public use32 'CODE'
sub_84fc00:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866ed8]
fstp dword ptr ds:[unk_bb4a6c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
