.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859a88:byte
extern unk_96f048:byte
public sub_84a020
.text segment byte public use32 'CODE'
sub_84a020:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859a88]
fstp dword ptr ds:[unk_96f048]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
