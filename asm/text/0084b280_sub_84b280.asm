.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85a4d8:byte
extern unk_a9a808:byte
public sub_84b280
.text segment byte public use32 'CODE'
sub_84b280:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85a4d8]
fstp dword ptr ds:[unk_a9a808]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
