.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86e66c:byte
extern unk_c18bf0:byte
public sub_852140
.text segment byte public use32 'CODE'
sub_852140:
fld dword ptr ds:[unk_86e66c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18bf0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
