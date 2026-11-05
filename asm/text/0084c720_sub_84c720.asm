.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85f1d4:byte
extern unk_b61398:byte
public sub_84c720
.text segment byte public use32 'CODE'
sub_84c720:
fld dword ptr ds:[unk_85f1d4]
fmul dword ptr ds:[unk_85f1d4]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_b61398]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
