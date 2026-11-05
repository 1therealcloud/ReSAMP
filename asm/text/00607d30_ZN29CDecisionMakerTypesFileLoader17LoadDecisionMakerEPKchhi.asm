.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern _ZN19CDecisionMakerTypes16AddDecisionMakerERK14CDecisionMakerhhi:near
extern _ZN19CDecisionMakerTypesC2Ev:near
extern _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker:near
public _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
.text segment byte public use32 'CODE'
_ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi:
sub esp, 099Ch
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
call near ptr _ZN19CDecisionMakerTypesC2Ev
mov ecx, dword ptr [esp + 09A0h]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push ecx
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker
mov edx, dword ptr [esp + 09B0h]
mov eax, dword ptr [esp + 09ACh]
add esp, 8
push edx
push eax
lea ecx, [esp + 8]
push ecx
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov ecx, eax
call near ptr _ZN19CDecisionMakerTypes16AddDecisionMakerERK14CDecisionMakerhhi
add esp, 099Ch
ret
db 090h,090h,090h,090h
.text ends
end
