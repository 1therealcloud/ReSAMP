.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_865058:byte
extern unk_ba18e8:byte
public sub_84ed00
.text segment byte public use32 'CODE'
sub_84ed00:
fld dword ptr ds:[unk_865058]
fmul dword ptr ds:[unk_865058]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_ba18e8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
