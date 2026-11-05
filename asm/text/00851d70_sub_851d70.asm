.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_85862c:byte
extern unk_c17094:byte
extern unk_c17098:byte
public sub_851d70
.text segment byte public use32 'CODE'
sub_851d70:
fld dword ptr ds:[unk_c17094]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr ds:[unk_c17098]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
