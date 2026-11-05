.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f180:byte
extern unk_b61370:byte
public sub_84c620
.text segment byte public use32 'CODE'
sub_84c620:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85f180]
fstp dword ptr ds:[unk_b61370]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
