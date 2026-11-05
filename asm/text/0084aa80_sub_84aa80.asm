.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859ef0:byte
extern unk_a951a0:byte
public sub_84aa80
.text segment byte public use32 'CODE'
sub_84aa80:
fld dword ptr ds:[unk_859ef0]
fmul dword ptr ds:[unk_859ef0]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a951a0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
