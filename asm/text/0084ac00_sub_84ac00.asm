.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859f18:byte
extern unk_a951d0:byte
public sub_84ac00
.text segment byte public use32 'CODE'
sub_84ac00:
fld dword ptr ds:[unk_859f18]
fmul dword ptr ds:[unk_859f18]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a951d0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
