.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859ae8:byte
extern unk_977bd0:byte
public sub_84a180
.text segment byte public use32 'CODE'
sub_84a180:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859ae8]
fstp dword ptr ds:[unk_977bd0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
