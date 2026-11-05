.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c170c4:byte
extern unk_c170c8:byte
public sub_851ef0
.text segment byte public use32 'CODE'
sub_851ef0:
fld dword ptr ds:[unk_c170c4]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c170c8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
