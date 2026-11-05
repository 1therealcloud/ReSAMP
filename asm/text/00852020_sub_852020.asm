.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86db18:byte
extern unk_c178d8:byte
public sub_852020
.text segment byte public use32 'CODE'
sub_852020:
fld dword ptr ds:[unk_86db18]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c178d8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
