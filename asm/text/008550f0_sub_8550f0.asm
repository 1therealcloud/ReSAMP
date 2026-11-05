.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_87298c:byte
extern unk_c799b4:byte
public sub_8550f0
.text segment byte public use32 'CODE'
sub_8550f0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_87298c]
fstp dword ptr ds:[unk_c799b4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
