.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871d90:byte
extern unk_c1cc60:byte
public sub_853d20
.text segment byte public use32 'CODE'
sub_853d20:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_871d90]
fstp dword ptr ds:[unk_c1cc60]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
