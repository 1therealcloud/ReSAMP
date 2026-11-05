.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CMBlur9DrunknessE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
public _ZN6CMBlur14ClearDrunkBlurEv
.text segment byte public use32 'CODE'
_ZN6CMBlur14ClearDrunkBlurEv:
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
mov dword ptr ds:[_ZN6CMBlur9DrunknessE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
