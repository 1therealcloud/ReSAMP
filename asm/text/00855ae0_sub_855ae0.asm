.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872c0c:byte
extern unk_c8967c:byte
public sub_855ae0
.text segment byte public use32 'CODE'
sub_855ae0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872c0c]
fstp dword ptr ds:[unk_c8967c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
