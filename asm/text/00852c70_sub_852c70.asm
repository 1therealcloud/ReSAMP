.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870868:byte
extern unk_c19694:byte
public sub_852c70
.text segment byte public use32 'CODE'
sub_852c70:
fld dword ptr ds:[unk_870868]
fmul dword ptr ds:[unk_870868]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c19694]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
