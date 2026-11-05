.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern _ZN19CDecisionMakerTypes16LoadEventIndicesEv:near
extern _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker:near
extern _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi:near
extern _ZN29CDecisionMakerTypesFileLoader19UnloadDecisionMakerEi:near
extern _ZN9CDecision10SetDefaultEv:near
extern _ZN9CDecision4FromERKS_:near
extern _ZN9CDecisionC2Ev:near
extern aCop_ped:byte
extern aFireman_ped:byte
extern aGangmbr_ped:byte
extern aIndoors_ped:byte
extern aM_empty_ped:byte
extern aM_norm_ped:byte
extern aM_plyr_ped:byte
extern aMission_grp:byte
extern aR_norm_ped:byte
extern aR_tough_ped:byte
extern aR_weak_ped:byte
extern aRandom2_grp:byte
extern aRandom_grp:byte
extern aRandom_ped:byte
public _ZN29CDecisionMakerTypesFileLoader24LoadDefaultDecisionMakerEv
public loc_5bf420
public loc_5bf436
public loc_5bf450
public loc_5bf466
public loc_5bf4a0
public loc_5bf4c0
public loc_5bf4f7
public loc_5bf511
public loc_5bf548
public loc_5bf562
public loc_5bf5a0
public loc_5bf5c0
public loc_5bf5f7
.text segment byte public use32 'CODE'
_ZN29CDecisionMakerTypesFileLoader24LoadDefaultDecisionMakerEv:
sub esp, 099Ch
push ebx
push esi
push edi
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov ecx, eax
call near ptr _ZN19CDecisionMakerTypes16LoadEventIndicesEv
xor esi, esi
mov edi, 014h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5bf420:
push esi
call near ptr _ZN29CDecisionMakerTypesFileLoader19UnloadDecisionMakerEi
add esp, 4
inc esi
dec edi
jne short loc_5bf420
lea esi, [esp + 0Ch]
mov edi, 029h
loc_5bf436:
mov ecx, esi
call near ptr _ZN9CDecisionC2Ev
add esi, 03Ch
dec edi
jne short loc_5bf436
lea esi, [esp + 0Ch]
mov edi, 029h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5bf450:
mov ecx, esi
call near ptr _ZN9CDecision10SetDefaultEv
add esi, 03Ch
dec edi
jne short loc_5bf450
lea esi, [esp + 0Ch]
mov edi, 029h
loc_5bf466:
mov ecx, esi
call near ptr _ZN9CDecision10SetDefaultEv
add esi, 03Ch
dec edi
jne short loc_5bf466
lea eax, [esp + 0Ch]
push eax
push offset aRandom_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker
add esp, 8
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov esi, eax
add esi, 0C1B4h
lea edi, [esp + 0Ch]
sub edi, esi
mov ebx, 029h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5bf4a0:
lea ecx, [edi + esi*1]
push ecx
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5bf4a0
lea esi, [esp + 0Ch]
mov edi, 029h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5bf4c0:
mov ecx, esi
call near ptr _ZN9CDecision10SetDefaultEv
add esi, 03Ch
dec edi
jne short loc_5bf4c0
lea edx, [esp + 0Ch]
push edx
push offset aM_norm_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker
add esp, 8
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov esi, eax
add esi, 0CB50h
lea edi, [esp + 0Ch]
sub edi, esi
mov ebx, 029h
loc_5bf4f7:
lea eax, [edi + esi*1]
push eax
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5bf4f7
lea esi, [esp + 0Ch]
mov edi, 029h
loc_5bf511:
mov ecx, esi
call near ptr _ZN9CDecision10SetDefaultEv
add esi, 03Ch
dec edi
jne short loc_5bf511
lea ecx, [esp + 0Ch]
push ecx
push offset aM_plyr_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker
add esp, 8
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov esi, eax
add esi, 0D4ECh
lea edi, [esp + 0Ch]
sub edi, esi
mov ebx, 029h
loc_5bf548:
lea edx, [edi + esi*1]
push edx
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5bf548
lea esi, [esp + 0Ch]
mov edi, 029h
loc_5bf562:
mov ecx, esi
call near ptr _ZN9CDecision10SetDefaultEv
add esi, 03Ch
dec edi
jne short loc_5bf562
lea eax, [esp + 0Ch]
push eax
push offset aRandom_grp
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker
add esp, 8
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov esi, eax
add esi, 0DE88h
lea edi, [esp + 0Ch]
sub edi, esi
mov ebx, 029h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5bf5a0:
lea ecx, [edi + esi*1]
push ecx
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5bf5a0
lea esi, [esp + 0Ch]
mov edi, 029h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5bf5c0:
mov ecx, esi
call near ptr _ZN9CDecision10SetDefaultEv
add esi, 03Ch
dec edi
jne short loc_5bf5c0
lea edx, [esp + 0Ch]
push edx
push offset aMission_grp
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKcR14CDecisionMaker
add esp, 8
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov esi, eax
add esi, 0E824h
lea edi, [esp + 0Ch]
sub edi, esi
mov ebx, 029h
loc_5bf5f7:
lea eax, [edi + esi*1]
push eax
mov ecx, esi
call near ptr _ZN9CDecision4FromERKS_
add esi, 03Ch
dec ebx
jne short loc_5bf5f7
push 0
push 0
push offset aGangmbr_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
push 0
push 0
push offset aCop_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
push 0
push 0
push offset aR_norm_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
push 0
push 0
push offset aR_tough_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
push 0
push 0
push offset aR_weak_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
push 0
push 0
push offset aFireman_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
add esp, 048h
push 0
push 0
push offset aM_empty_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
push 0
push 0
push offset aIndoors_ped
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
push 0
push 1
push offset aRandom_grp
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
push 0
push 1
push offset aRandom2_grp
call near ptr _ZN29CDecisionMakerTypesFileLoader17LoadDecisionMakerEPKchhi
add esp, 030h
pop edi
pop esi
pop ebx
add esp, 099Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
