.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats12SetStatValueEtf:near
extern _ZN6CStats12StatTypesIntE:byte
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats20PedsKilledOfThisTypeE:byte
extern _ZN6CStats21LastMissionPassedNameE:byte
extern _ZN6CStats21TimesMissionAttemptedE:byte
extern _ZN6CStats24FavoriteRadioStationListE:byte
extern _ZN6CStats32PopulateFavoriteRadioStationListEv:near
extern unk_b78202:byte
public _ZN6CStats4SaveEv
public loc_5d3bd0
.text segment byte public use32 'CODE'
_ZN6CStats4SaveEv:
push esi
push edi
push 0B0h
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp]
push 0B1h
call near ptr _ZN6CStats13IncrementStatEtf
push 0
push 0B0h
call near ptr _ZN6CStats12SetStatValueEtf
push 0148h
push offset _ZN6CStats14StatTypesFloatE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 037Ch
push offset _ZN6CStats12StatTypesIntE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 080h
push offset _ZN6CStats20PedsKilledOfThisTypeE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 8
push offset _ZN6CStats21LastMissionPassedNameE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
call near ptr _ZN6CStats32PopulateFavoriteRadioStationListEv
push 038h
push offset _ZN6CStats24FavoriteRadioStationListE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 0190h
push offset _ZN6CStats21TimesMissionAttemptedE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 040h
mov esi, offset unk_b78202
mov edi, 080h
jmp short loc_5d3bd0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d3bd0:
push 1
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add esi, 010h
dec edi
jne short loc_5d3bd0
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
