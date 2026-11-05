.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_96a714:byte
extern unk_96a718:byte
public sub_849b20
.text segment byte public use32 'CODE'
sub_849b20:
fld dword ptr ds:[unk_96a714]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_96a718]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
