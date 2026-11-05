.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbfb4:byte
extern unk_8cbfb8:byte
extern unk_b6ba94:byte
public sub_84d1d0
.text segment byte public use32 'CODE'
sub_84d1d0:
fld dword ptr ds:[unk_8cbfb8]
fsub dword ptr ds:[unk_8cbfb4]
fstp dword ptr ds:[unk_b6ba94]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
