.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c09c:byte
extern unk_c09184:byte
public sub_850a00
.text segment byte public use32 'CODE'
sub_850a00:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c09c]
fstp dword ptr ds:[unk_c09184]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
