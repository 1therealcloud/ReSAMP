.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN6CStats12StatTypesIntE:byte
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats20PedsKilledOfThisTypeE:byte
extern _ZN6CStats21LastMissionPassedNameE:byte
extern _ZN6CStats21TimesMissionAttemptedE:byte
extern _ZN6CStats24FavoriteRadioStationListE:byte
extern unk_b78202:byte
public _ZN6CStats4LoadEv
public loc_5d3c53
.text segment byte public use32 'CODE'
_ZN6CStats4LoadEv:
push esi
push edi
push 0148h
push offset _ZN6CStats14StatTypesFloatE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 037Ch
push offset _ZN6CStats12StatTypesIntE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 080h
push offset _ZN6CStats20PedsKilledOfThisTypeE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 8
push offset _ZN6CStats21LastMissionPassedNameE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 038h
push offset _ZN6CStats24FavoriteRadioStationListE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 0190h
push offset _ZN6CStats21TimesMissionAttemptedE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 030h
mov esi, offset unk_b78202
mov edi, 080h
loc_5d3c53:
push 1
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add esi, 010h
dec edi
jne short loc_5d3c53
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
