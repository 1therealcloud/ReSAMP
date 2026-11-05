.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858cc4:byte
extern unk_b6ba34:byte
extern unk_b6ba38:byte
public sub_84cef0
.text segment byte public use32 'CODE'
sub_84cef0:
fld dword ptr ds:[unk_b6ba34]
fmul dword ptr ds:[unk_858cc4]
fstp dword ptr ds:[unk_b6ba38]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
