.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_96abb0:byte
extern unk_96abb4:byte
public sub_849d90
.text segment byte public use32 'CODE'
sub_849d90:
fld dword ptr ds:[unk_96abb0]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_96abb4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
