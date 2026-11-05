.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86c690:byte
extern unk_c098c0:byte
public sub_851130
.text segment byte public use32 'CODE'
sub_851130:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86c690]
fstp dword ptr ds:[unk_c098c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
