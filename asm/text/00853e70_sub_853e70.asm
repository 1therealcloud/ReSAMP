.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871fe8:byte
extern unk_c1df1c:byte
public sub_853e70
.text segment byte public use32 'CODE'
sub_853e70:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_871fe8]
fstp dword ptr ds:[unk_c1df1c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
