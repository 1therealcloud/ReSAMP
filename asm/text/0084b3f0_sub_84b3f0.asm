.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85a598:byte
extern unk_a9ad88:byte
public sub_84b3f0
.text segment byte public use32 'CODE'
sub_84b3f0:
fld dword ptr ds:[unk_85a598]
fmul dword ptr ds:[unk_85a598]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a9ad88]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
