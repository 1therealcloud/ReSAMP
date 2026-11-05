.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c18c30:byte
extern unk_c18c34:byte
public sub_852340
.text segment byte public use32 'CODE'
sub_852340:
fld dword ptr ds:[unk_c18c30]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c18c34]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
