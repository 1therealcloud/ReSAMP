.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86bea0:byte
extern unk_c02d34:byte
public sub_8507e0
.text segment byte public use32 'CODE'
sub_8507e0:
fld dword ptr ds:[unk_86bea0]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c02d34]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
