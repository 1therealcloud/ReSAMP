.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859bc8:byte
extern unk_97f648:byte
public sub_84a3a0
.text segment byte public use32 'CODE'
sub_84a3a0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859bc8]
fstp dword ptr ds:[unk_97f648]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
