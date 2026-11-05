.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_867184:byte
extern unk_bc1c68:byte
public sub_84feb0
.text segment byte public use32 'CODE'
sub_84feb0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_867184]
fstp dword ptr ds:[unk_bc1c68]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
