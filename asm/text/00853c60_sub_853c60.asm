.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871d48:byte
extern unk_c1cb44:byte
public sub_853c60
.text segment byte public use32 'CODE'
sub_853c60:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_871d48]
fstp dword ptr ds:[unk_c1cb44]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
