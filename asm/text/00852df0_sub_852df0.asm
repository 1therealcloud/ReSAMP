.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_870a60:byte
extern unk_c196c4:byte
public sub_852df0
.text segment byte public use32 'CODE'
sub_852df0:
fld dword ptr ds:[unk_870a60]
fmul dword ptr ds:[unk_870a60]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_c196c4]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
