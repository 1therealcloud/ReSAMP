.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85f098:byte
extern unk_b612bc:byte
public sub_84c410
.text segment byte public use32 'CODE'
sub_84c410:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85f098]
fstp dword ptr ds:[unk_b612bc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
