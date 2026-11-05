.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859a88:byte
extern unk_96f038:byte
public sub_849fa0
.text segment byte public use32 'CODE'
sub_849fa0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_859a88]
fstp dword ptr ds:[unk_96f038]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
