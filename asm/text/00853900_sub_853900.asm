.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871670:byte
extern unk_c1c980:byte
public sub_853900
.text segment byte public use32 'CODE'
sub_853900:
fld dword ptr ds:[unk_871670]
fmul dword ptr ds:[unk_871670]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1c980]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
