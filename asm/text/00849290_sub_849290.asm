.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_965574:byte
extern unk_965578:byte
public sub_849290
.text segment byte public use32 'CODE'
sub_849290:
fld dword ptr ds:[unk_965574]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_965578]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
