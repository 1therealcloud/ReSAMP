.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CStreaming15StreamOneNewCarEv:near
extern _ZN10CStreaming20ReclassifyLoadedCarsEv:near
extern _ZN10CStreaming22StreamZoneModels_GangsERK7CVector:near
extern _ZN11CPopulation23m_AppropriateLoadedCarsE:byte
extern _ZN15CLoadedCarGroup12CountMembersEv:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern unk_858b1c:byte
extern unk_96552c:byte
public _ZN10CStreaming28StreamVehiclesAndPeds_AlwaysERK7CVector
public loc_40b697
public loc_40b6b4
public loc_40b6f3
.text segment byte public use32 'CODE'
_ZN10CStreaming28StreamVehiclesAndPeds_AlwaysERK7CVector:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_40b697
mov ecx, dword ptr [eax + 0594h]
cmp ecx, 4
je near ptr loc_40b6f3
cmp ecx, 3
jne short loc_40b697
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
je short loc_40b6f3
loc_40b697:
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 03Fh
jne short loc_40b6b4
mov ecx, offset _ZN11CPopulation23m_AppropriateLoadedCarsE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, 3
jge short loc_40b6b4
call near ptr _ZN10CStreaming15StreamOneNewCarEv
loc_40b6b4:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN10CStreaming22StreamZoneModels_GangsERK7CVector
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
add esp, 4
test eax, eax
je short loc_40b6f3
xor ecx, ecx
mov cl, byte ptr [eax + 0Fh]
mov eax, dword ptr ds:[unk_96552c]
and ecx, 01Fh
cmp ecx, eax
je short loc_40b6f3
call near ptr _ZN10CStreaming20ReclassifyLoadedCarsEv
mov edx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
xor eax, eax
mov al, byte ptr [edx + 0Fh]
and eax, 01Fh
mov dword ptr ds:[unk_96552c], eax
loc_40b6f3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
