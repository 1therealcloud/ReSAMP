.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86ab90:byte
extern unk_bd014c:byte
public sub_850520
.text segment byte public use32 'CODE'
sub_850520:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86ab90]
fstp dword ptr ds:[unk_bd014c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
