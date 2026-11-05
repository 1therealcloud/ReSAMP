.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_96c038:byte
extern unk_96c03c:byte
public sub_849e50
.text segment byte public use32 'CODE'
sub_849e50:
fld dword ptr ds:[unk_96c038]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_96c03c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
