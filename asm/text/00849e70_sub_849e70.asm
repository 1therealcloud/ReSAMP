.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_859984:byte
extern unk_96c040:byte
public sub_849e70
.text segment byte public use32 'CODE'
sub_849e70:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_859984]
fstp dword ptr ds:[unk_96c040]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
