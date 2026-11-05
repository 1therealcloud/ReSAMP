.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86f0f0:byte
extern unk_c18c2c:byte
public sub_852300
.text segment byte public use32 'CODE'
sub_852300:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86f0f0]
fstp dword ptr ds:[unk_c18c2c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
