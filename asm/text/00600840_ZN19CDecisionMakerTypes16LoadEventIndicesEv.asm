.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CDecisionMakerTypes16LoadEventIndicesEPiPKc:near
extern aPedevent_txt:byte
public _ZN19CDecisionMakerTypes16LoadEventIndicesEv
.text segment byte public use32 'CODE'
_ZN19CDecisionMakerTypes16LoadEventIndicesEv:
push offset aPedevent_txt
lea eax, [ecx + 0C034h]
push eax
call near ptr _ZN19CDecisionMakerTypes16LoadEventIndicesEPiPKc
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
