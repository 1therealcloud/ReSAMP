.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c3e0:byte
extern unk_c0984c:byte
public sub_850ed0
.text segment byte public use32 'CODE'
sub_850ed0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c3e0]
fstp dword ptr ds:[unk_c0984c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
