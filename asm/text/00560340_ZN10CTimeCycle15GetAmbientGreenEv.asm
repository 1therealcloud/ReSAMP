.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gfLaRiotsLightMult:byte
extern unk_b7c4a4:byte
public _ZN10CTimeCycle15GetAmbientGreenEv
.text segment byte public use32 'CODE'
_ZN10CTimeCycle15GetAmbientGreenEv:
fld dword ptr ds:[gfLaRiotsLightMult]
fmul dword ptr ds:[unk_b7c4a4]
ret
db 090h,090h,090h
.text ends
end
