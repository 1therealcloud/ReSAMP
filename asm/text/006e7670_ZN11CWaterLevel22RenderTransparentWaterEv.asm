.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CGame23CanSeeWaterFromCurrAreaEv:near
public _ZN11CWaterLevel22RenderTransparentWaterEv
.text segment byte public use32 'CODE'
_ZN11CWaterLevel22RenderTransparentWaterEv:
jmp near ptr _ZN5CGame23CanSeeWaterFromCurrAreaEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
