.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_969064:byte
extern unk_969068:byte
public sub_849820
.text segment byte public use32 'CODE'
sub_849820:
fld dword ptr ds:[unk_969064]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_969068]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
