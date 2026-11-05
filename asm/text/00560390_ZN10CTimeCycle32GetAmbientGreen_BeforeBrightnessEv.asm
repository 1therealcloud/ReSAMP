.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gfLaRiotsLightMult:byte
extern unk_b7c4b8:byte
public _ZN10CTimeCycle32GetAmbientGreen_BeforeBrightnessEv
.text segment byte public use32 'CODE'
_ZN10CTimeCycle32GetAmbientGreen_BeforeBrightnessEv:
fld dword ptr ds:[gfLaRiotsLightMult]
fmul dword ptr ds:[unk_b7c4b8]
ret
db 090h,090h,090h
.text ends
end
