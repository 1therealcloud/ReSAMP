.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86ec28:byte
extern unk_c18c10:byte
public sub_852240
.text segment byte public use32 'CODE'
sub_852240:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86ec28]
fstp dword ptr ds:[unk_c18c10]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
