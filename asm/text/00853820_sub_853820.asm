.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871650:byte
extern unk_c1c884:byte
public sub_853820
.text segment byte public use32 'CODE'
sub_853820:
fld dword ptr ds:[unk_871650]
fmul dword ptr ds:[unk_871650]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1c884]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
