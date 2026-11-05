.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_872180:byte
extern unk_c279c8:byte
public sub_854090
.text segment byte public use32 'CODE'
sub_854090:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_872180]
fstp dword ptr ds:[unk_c279c8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
