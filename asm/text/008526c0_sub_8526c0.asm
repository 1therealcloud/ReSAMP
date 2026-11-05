.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86f81c:byte
extern unk_c18d0c:byte
public sub_8526c0
.text segment byte public use32 'CODE'
sub_8526c0:
fld dword ptr ds:[unk_86f81c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18d0c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
