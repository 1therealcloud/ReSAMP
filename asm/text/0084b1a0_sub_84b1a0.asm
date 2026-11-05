.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85a424:byte
extern unk_a95814:byte
public sub_84b1a0
.text segment byte public use32 'CODE'
sub_84b1a0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85a424]
fstp dword ptr ds:[unk_a95814]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
