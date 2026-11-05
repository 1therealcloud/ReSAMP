.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870d20:byte
extern unk_c1976c:byte
public sub_852f30
.text segment byte public use32 'CODE'
sub_852f30:
fld dword ptr ds:[unk_870d20]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c1976c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
