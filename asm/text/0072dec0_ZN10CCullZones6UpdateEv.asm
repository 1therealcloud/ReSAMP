.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _ZN10CCullZones19CurrentFlags_CameraE:byte
extern _ZN10CCullZones19CurrentFlags_PlayerE:byte
extern _ZN10CCullZones22FindAttributesForCoorsE7CVector:near
extern _ZN10CCullZones22bMilitaryZonesDisabledE:byte
extern _ZN10CPlayerPed20SetWantedLevelNoDropEi:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN7CCamera18GetGameCamPositionEv:near
extern _ZNK4CPed7IsAliveEv:near
public _ZN10CCullZones6UpdateEv
public loc_72df40
public loc_72df6c
.text segment byte public use32 'CODE'
_ZN10CCullZones6UpdateEv:
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and eax, 7
sub esp, 0Ch
sub eax, 2
je short loc_72df40
sub eax, 4
jne near ptr loc_72df6c
db 08Dh,044h,024h,00h ; lea eax, [esp]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax]
push ecx
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN10CCullZones22FindAttributesForCoorsE7CVector
mov cl, byte ptr ds:[_ZN10CCullZones22bMilitaryZonesDisabledE]
add esp, 0Ch
test cl, cl
mov dword ptr ds:[_ZN10CCullZones19CurrentFlags_PlayerE], eax
jne short loc_72df6c
test ah, 010h
je short loc_72df6c
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_72df6c
push 5
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed20SetWantedLevelNoDropEi
add esp, 0Ch
ret
loc_72df40:
mov ecx, offset TheCamera
call near ptr _ZN7CCamera18GetGameCamPositionEv
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN10CCullZones22FindAttributesForCoorsE7CVector
add esp, 0Ch
mov dword ptr ds:[_ZN10CCullZones19CurrentFlags_CameraE], eax
loc_72df6c:
add esp, 0Ch
ret
.text ends
end
