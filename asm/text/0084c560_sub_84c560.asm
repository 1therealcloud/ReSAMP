.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f110:byte
extern unk_b61304:byte
public sub_84c560
.text segment byte public use32 'CODE'
sub_84c560:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85f110]
fstp dword ptr ds:[unk_b61304]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
