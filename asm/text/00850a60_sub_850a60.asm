.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c0a0:byte
extern unk_c09190:byte
public sub_850a60
.text segment byte public use32 'CODE'
sub_850a60:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c0a0]
fstp dword ptr ds:[unk_c09190]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
