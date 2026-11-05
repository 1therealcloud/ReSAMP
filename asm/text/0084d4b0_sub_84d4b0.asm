.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_862e28:byte
extern unk_b6bb14:byte
public sub_84d4b0
.text segment byte public use32 'CODE'
sub_84d4b0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_862e28]
fstp dword ptr ds:[unk_b6bb14]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
