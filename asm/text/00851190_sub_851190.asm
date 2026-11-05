.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86c694:byte
extern unk_c098cc:byte
public sub_851190
.text segment byte public use32 'CODE'
sub_851190:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86c694]
fstp dword ptr ds:[unk_c098cc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
