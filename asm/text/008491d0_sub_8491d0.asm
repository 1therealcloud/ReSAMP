.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_965548:byte
extern unk_96554c:byte
public sub_8491d0
.text segment byte public use32 'CODE'
sub_8491d0:
fld dword ptr ds:[unk_965548]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_96554c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
