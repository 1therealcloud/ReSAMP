.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c098fc:byte
extern unk_c09900:byte
public sub_851230
.text segment byte public use32 'CODE'
sub_851230:
fld dword ptr ds:[unk_c098fc]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c09900]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
