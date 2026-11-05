.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
public _sub_4633B0
.text segment byte public use32 'CODE'
_sub_4633B0:
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
