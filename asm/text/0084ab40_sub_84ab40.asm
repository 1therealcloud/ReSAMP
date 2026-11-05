.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859f0c:byte
extern unk_a951b8:byte
public sub_84ab40
.text segment byte public use32 'CODE'
sub_84ab40:
fld dword ptr ds:[unk_859f0c]
fmul dword ptr ds:[unk_859f0c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a951b8]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
