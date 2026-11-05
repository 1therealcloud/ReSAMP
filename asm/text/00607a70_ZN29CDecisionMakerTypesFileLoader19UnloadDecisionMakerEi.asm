.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern _ZN19CDecisionMakerTypes19RemoveDecisionMakerEi:near
public _ZN29CDecisionMakerTypesFileLoader19UnloadDecisionMakerEi
.text segment byte public use32 'CODE'
_ZN29CDecisionMakerTypesFileLoader19UnloadDecisionMakerEi:
mov eax, dword ptr [esp + 4]
push eax
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov ecx, eax
call near ptr _ZN19CDecisionMakerTypes19RemoveDecisionMakerEi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
