.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871d48:byte
extern unk_c1cb4c:byte
public sub_853ca0
.text segment byte public use32 'CODE'
sub_853ca0:
fld dword ptr ds:[unk_871d48]
fmul dword ptr ds:[unk_871d48]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1cb4c]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
