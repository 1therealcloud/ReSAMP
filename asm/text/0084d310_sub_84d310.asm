.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cc038:byte
extern unk_8cc03c:byte
extern unk_b6babc:byte
public sub_84d310
.text segment byte public use32 'CODE'
sub_84d310:
fld dword ptr ds:[unk_8cc03c]
fsub dword ptr ds:[unk_8cc038]
fstp dword ptr ds:[unk_b6babc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
