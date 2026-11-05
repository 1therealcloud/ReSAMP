.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c18cc0:byte
extern unk_c18cc4:byte
public sub_852580
.text segment byte public use32 'CODE'
sub_852580:
fld dword ptr ds:[unk_c18cc0]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c18cc4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
