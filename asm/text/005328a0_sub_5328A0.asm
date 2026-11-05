.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22ms_fTimeStepNonClippedE:byte
extern unk_858b38:byte
public _sub_5328A0
.text segment byte public use32 'CODE'
_sub_5328A0:
fld dword ptr ds:[_ZN6CTimer22ms_fTimeStepNonClippedE]
fmul dword ptr ds:[unk_858b38]
ret
db 090h,090h,090h
.text ends
end
