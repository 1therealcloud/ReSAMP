.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859f28:byte
extern unk_a951e0:byte
public sub_84ac80
.text segment byte public use32 'CODE'
sub_84ac80:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859f28]
fstp dword ptr ds:[unk_a951e0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
