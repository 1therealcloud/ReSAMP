.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859f4c:byte
extern unk_a95788:byte
public sub_84ad80
.text segment byte public use32 'CODE'
sub_84ad80:
fld dword ptr ds:[unk_859f4c]
fmul dword ptr ds:[unk_859f4c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a95788]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
