.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871d90:byte
extern unk_c1cc68:byte
public sub_853d60
.text segment byte public use32 'CODE'
sub_853d60:
fld dword ptr ds:[unk_871d90]
fmul dword ptr ds:[unk_871d90]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1cc68]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
