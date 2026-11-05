.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858cc8:byte
extern unk_8cbed0:byte
extern unk_b6ba74:byte
public sub_84d0b0
.text segment byte public use32 'CODE'
sub_84d0b0:
fld dword ptr ds:[unk_8cbed0]
fsub dword ptr ds:[unk_858cc8]
fstp dword ptr ds:[unk_b6ba74]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
