.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_b717f8:byte
extern unk_b717fc:byte
public sub_84db30
.text segment byte public use32 'CODE'
sub_84db30:
fld dword ptr ds:[unk_b717f8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_b717fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
