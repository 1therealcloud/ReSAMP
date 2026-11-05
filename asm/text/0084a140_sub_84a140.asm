.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859ad4:byte
extern unk_977bb4:byte
public sub_84a140
.text segment byte public use32 'CODE'
sub_84a140:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859ad4]
fstp dword ptr ds:[unk_977bb4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
