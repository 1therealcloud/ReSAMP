.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85f358:byte
extern unk_b61cf4:byte
public sub_84ca70
.text segment byte public use32 'CODE'
sub_84ca70:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85f358]
fstp dword ptr ds:[unk_b61cf4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
