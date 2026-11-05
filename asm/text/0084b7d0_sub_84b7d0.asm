.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85aaa0:byte
extern unk_a9af68:byte
public sub_84b7d0
.text segment byte public use32 'CODE'
sub_84b7d0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85aaa0]
fstp dword ptr ds:[unk_a9af68]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
