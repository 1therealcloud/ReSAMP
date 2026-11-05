.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7c4ac:byte
public _ZN10CTimeCycle17GetAmbientRed_ObjEv
.text segment byte public use32 'CODE'
_ZN10CTimeCycle17GetAmbientRed_ObjEv:
fld dword ptr ds:[unk_b7c4ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
