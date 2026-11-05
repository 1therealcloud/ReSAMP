.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_87019c:byte
extern unk_c18f64:byte
public sub_8528d0
.text segment byte public use32 'CODE'
sub_8528d0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_87019c]
fstp dword ptr ds:[unk_c18f64]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
