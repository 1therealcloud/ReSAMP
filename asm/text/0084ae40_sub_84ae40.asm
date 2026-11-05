.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_859f5c:byte
extern unk_a957a0:byte
public sub_84ae40
.text segment byte public use32 'CODE'
sub_84ae40:
fld dword ptr ds:[unk_859f5c]
fmul dword ptr ds:[unk_859f5c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_a957a0]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
