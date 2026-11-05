.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_870e00:byte
extern unk_c1978c:byte
public sub_853030
.text segment byte public use32 'CODE'
sub_853030:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_870e00]
fstp dword ptr ds:[unk_c1978c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
