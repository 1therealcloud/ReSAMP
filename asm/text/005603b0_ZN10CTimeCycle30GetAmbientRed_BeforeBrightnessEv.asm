.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gfLaRiotsLightMult:byte
extern unk_b7c4c0:byte
public _ZN10CTimeCycle30GetAmbientRed_BeforeBrightnessEv
.text segment byte public use32 'CODE'
_ZN10CTimeCycle30GetAmbientRed_BeforeBrightnessEv:
fld dword ptr ds:[gfLaRiotsLightMult]
fmul dword ptr ds:[unk_b7c4c0]
ret
db 090h,090h,090h
.text ends
end
