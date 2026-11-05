.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_96a8c8:byte
extern unk_96a8cc:byte
public sub_849ca0
.text segment byte public use32 'CODE'
sub_849ca0:
fld dword ptr ds:[unk_96a8c8]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_96a8cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
