.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gfLaRiotsLightMult:byte
extern unk_b7c4bc:byte
public _ZN10CTimeCycle31GetAmbientBlue_BeforeBrightnessEv
.text segment byte public use32 'CODE'
_ZN10CTimeCycle31GetAmbientBlue_BeforeBrightnessEv:
fld dword ptr ds:[gfLaRiotsLightMult]
fmul dword ptr ds:[unk_b7c4bc]
ret
db 090h,090h,090h
.text ends
end
