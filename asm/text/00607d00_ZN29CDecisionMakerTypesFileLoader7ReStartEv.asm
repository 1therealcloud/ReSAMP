.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern _ZN19CDecisionMakerTypes19RemoveDecisionMakerEi:near
public _ZN29CDecisionMakerTypesFileLoader7ReStartEv
public loc_607d10
.text segment byte public use32 'CODE'
_ZN29CDecisionMakerTypesFileLoader7ReStartEv:
push esi
mov esi, 0Ah
push edi
mov edi, esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_607d10:
push esi
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov ecx, eax
call near ptr _ZN19CDecisionMakerTypes19RemoveDecisionMakerEi
inc esi
dec edi
jne short loc_607d10
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
