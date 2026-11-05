.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbfac:byte
extern unk_8cbfb0:byte
extern unk_b6ba90:byte
public sub_84d1b0
.text segment byte public use32 'CODE'
sub_84d1b0:
fld dword ptr ds:[unk_8cbfb0]
fsub dword ptr ds:[unk_8cbfac]
fstp dword ptr ds:[unk_b6ba90]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
