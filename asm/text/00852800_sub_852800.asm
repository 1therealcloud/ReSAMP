.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c18d3c:byte
extern unk_c18d40:byte
public sub_852800
.text segment byte public use32 'CODE'
sub_852800:
fld dword ptr ds:[unk_c18d3c]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c18d40]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
