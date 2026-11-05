.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle16m_CurrentColoursE:byte
extern gfLaRiotsLightMult:byte
public _ZN10CTimeCycle13GetAmbientRedEv
.text segment byte public use32 'CODE'
_ZN10CTimeCycle13GetAmbientRedEv:
fld dword ptr ds:[gfLaRiotsLightMult]
fmul dword ptr ds:[_ZN10CTimeCycle16m_CurrentColoursE]
ret
db 090h,090h,090h
.text ends
end
