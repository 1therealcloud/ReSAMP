.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming17ms_vehiclesLoadedE:byte
extern _ZN11CPopulation13m_LoadedBoatsE:byte
extern _ZN11CPopulation13m_bIsHospitalE:byte
extern _ZN11CPopulation16m_LoadedGangCarsE:byte
extern _ZN11CPopulation23m_AppropriateLoadedCarsE:byte
extern _ZN11CPopulation25m_InAppropriateLoadedCarsE:byte
extern _ZN11CPopulation32RemoveSpecificDriverModelsForCarEi:near
extern _ZN15CLoadedCarGroup12RemoveMemberEi:near
public _ZN10CStreaming14RemoveCarModelEi
public loc_40811f
.text segment byte public use32 'CODE'
_ZN10CStreaming14RemoveCarModelEi:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup12RemoveMemberEi
push edi
mov ecx, offset _ZN11CPopulation25m_InAppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup12RemoveMemberEi
push edi
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
call near ptr _ZN15CLoadedCarGroup12RemoveMemberEi
mov esi, offset _ZN11CPopulation16m_LoadedGangCarsE
lea esp, [esp]
loc_40811f:
push edi
mov ecx, esi
call near ptr _ZN15CLoadedCarGroup12RemoveMemberEi
add esi, 02Eh
cmp esi, offset _ZN11CPopulation13m_bIsHospitalE
jl short loc_40811f
push edi
mov ecx, offset _ZN10CStreaming17ms_vehiclesLoadedE
call near ptr _ZN15CLoadedCarGroup12RemoveMemberEi
push edi
call near ptr _ZN11CPopulation32RemoveSpecificDriverModelsForCarEi
add esp, 4
pop edi
pop esi
ret
db 024h,090h,090h,090h,090h,090h,090h
.text ends
end
