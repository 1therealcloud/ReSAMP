.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_87274c:byte
extern unk_c6a160:byte
public sub_854a80
.text segment byte public use32 'CODE'
sub_854a80:
fld dword ptr ds:[unk_87274c]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c6a160]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
