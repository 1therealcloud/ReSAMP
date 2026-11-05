.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN8CCarCtrl20ChooseCarModelToLoadEi:near
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern _ZN9CPopCycle27PickARandomGroupOfOtherPedsEv:near
extern _ZN9CTheZones11GetZoneInfoEPK7CVectorPP5CZone:near
public _sub_40B4B0
public loc_40b4e2
.text segment byte public use32 'CODE'
_sub_40B4B0:
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
test eax, eax
je short loc_40b4e2
mov eax, dword ptr [esp + 4]
push 0
push eax
call near ptr _ZN9CTheZones11GetZoneInfoEPK7CVectorPP5CZone
call near ptr _ZN9CPopCycle27PickARandomGroupOfOtherPedsEv
push eax
call near ptr _ZN8CCarCtrl20ChooseCarModelToLoadEi
add esp, 0Ch
test eax, eax
jl short loc_40b4e2
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_40b4e2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
