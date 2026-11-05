.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_860ae8:byte
extern unk_b6ba0c:byte
public sub_84cd90
.text segment byte public use32 'CODE'
sub_84cd90:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_860ae8]
fstp dword ptr ds:[unk_b6ba0c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
