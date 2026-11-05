.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86fc68:byte
extern unk_c18d30:byte
public sub_852780
.text segment byte public use32 'CODE'
sub_852780:
fld dword ptr ds:[unk_86fc68]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18d30]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
