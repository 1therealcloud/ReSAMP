.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_871c0c:byte
extern unk_c1cb24:byte
public sub_853c00
.text segment byte public use32 'CODE'
sub_853c00:
fld dword ptr ds:[unk_871c0c]
fmul dword ptr ds:[unk_871c0c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c1cb24]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
