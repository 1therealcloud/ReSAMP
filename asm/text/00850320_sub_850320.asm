.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86a418:byte
extern unk_bd0108:byte
public sub_850320
.text segment byte public use32 'CODE'
sub_850320:
fld dword ptr ds:[unk_86a418]
fmul dword ptr ds:[unk_86a418]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_bd0108]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
