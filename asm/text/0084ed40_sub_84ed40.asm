.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_865058:byte
extern unk_ba18f0:byte
public sub_84ed40
.text segment byte public use32 'CODE'
sub_84ed40:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_865058]
fstp dword ptr ds:[unk_ba18f0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
