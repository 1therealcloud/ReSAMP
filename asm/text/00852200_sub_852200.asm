.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86ec24:byte
extern unk_c18c08:byte
public sub_852200
.text segment byte public use32 'CODE'
sub_852200:
fld dword ptr ds:[unk_86ec24]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18c08]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
