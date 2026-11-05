.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8639a0:byte
extern unk_b71838:byte
public sub_84dcd0
.text segment byte public use32 'CODE'
sub_84dcd0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8639a0]
fstp dword ptr ds:[unk_b71838]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
