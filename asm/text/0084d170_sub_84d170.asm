.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbf74:byte
extern unk_8cbf78:byte
extern unk_b6ba8c:byte
public sub_84d170
.text segment byte public use32 'CODE'
sub_84d170:
fld dword ptr ds:[unk_8cbf78]
fsub dword ptr ds:[unk_8cbf74]
fstp dword ptr ds:[unk_b6ba8c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
