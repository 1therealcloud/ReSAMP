.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_870a5c:byte
extern unk_c196c0:byte
public sub_852dd0
.text segment byte public use32 'CODE'
sub_852dd0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_870a5c]
fstp dword ptr ds:[unk_c196c0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
