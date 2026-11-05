.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f068:byte
extern unk_b5f8a0:byte
public sub_84c1d0
.text segment byte public use32 'CODE'
sub_84c1d0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85f068]
fstp dword ptr ds:[unk_b5f8a0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
