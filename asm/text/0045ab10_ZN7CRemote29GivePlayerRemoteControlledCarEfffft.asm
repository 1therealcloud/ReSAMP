.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo11IsHeliModelEi:near
extern _ZN10CModelInfo12IsPlaneModelEi:near
extern _ZN11CAutomobileC2Eihh:near
extern _ZN5CHeliC2Eih:near
extern _ZN6CPlaneC2Eih:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CCamera11TakeControlEP7CEntityssi:near
extern _ZN7CCamera27SetZoomValueCamStringScriptEs:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
extern _ZN8CVehiclenwEj:near
extern _eh_handler_45ab10:near
extern unk_858ca0:byte
extern unk_b7ce48:byte
public _ZN7CRemote29GivePlayerRemoteControlledCarEfffft
public loc_45ab61
public loc_45ab99
public loc_45abc6
public loc_45abc8
public loc_45ac3c
public loc_45ac51
public loc_45acb5
public loc_45acb7
public loc_45ace9
.text segment byte public use32 'CODE'
_ZN7CRemote29GivePlayerRemoteControlledCarEfffft:
push -1
push offset _eh_handler_45ab10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
movzx esi, word ptr [esp + 02Ch]
push esi
call near ptr _ZN10CModelInfo11IsHeliModelEi
add esp, 4
test al, al
je short loc_45ab61
push 0A18h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 8], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 014h], ebx
je short loc_45abc6
push 2
push esi
mov ecx, eax
call near ptr _ZN5CHeliC2Eih
jmp short loc_45abc8
loc_45ab61:
push esi
call near ptr _ZN10CModelInfo12IsPlaneModelEi
add esp, 4
test al, al
je short loc_45ab99
push 0A04h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 8], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 014h], 1
je short loc_45abc6
push 2
push esi
mov ecx, eax
call near ptr _ZN6CPlaneC2Eih
jmp short loc_45abc8
loc_45ab99:
push 0988h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 8], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 014h], 2
je short loc_45abc6
push 1
push 2
push esi
mov ecx, eax
call near ptr _ZN11CAutomobileC2Eihh
jmp short loc_45abc8
loc_45abc6:
xor eax, eax
loc_45abc8:
fld dword ptr [esp + 024h]
mov edx, dword ptr [esp + 01Ch]
fadd dword ptr ds:[unk_858ca0]
push ebx
mov esi, eax
lea eax, [esp + 030h]
push eax
push ecx
mov ecx, dword ptr [esp + 02Ch]
fstp dword ptr [esp]
push ecx
push edx
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN6CWorld21FindGroundZFor3DCoordEfffPbPP7CEntity
fstp dword ptr [esp + 038h]
add esp, 014h
mov ecx, esi
call near ptr _ZN7CEntity40GetDistanceFromCentreOfMassToBaseOfModelEv
fadd dword ptr [esp + 024h]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esi + 014h]
push eax
fstp dword ptr [esp + 028h]
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_45ac3c
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 020h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 038h], edx
jmp short loc_45ac51
loc_45ac3c:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], edx
loc_45ac51:
mov al, byte ptr [esi + 036h]
and al, 7
or al, 040h
mov byte ptr [esi + 036h], al
mov al, byte ptr [esi + 0428h]
or al, 8
push esi
mov byte ptr [esi + 0428h], al
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov al, byte ptr [esi + 042Dh]
add esp, 4
test al, 2
mov al, byte ptr [esi + 0428h]
mov byte ptr [esi + 03BAh], bl
mov byte ptr [esi + 03BBh], bl
mov byte ptr [esi + 03B9h], bl
mov dword ptr [esi + 03C8h], 041100000h
mov byte ptr [esi + 03D0h], 9
mov byte ptr [esi + 03B7h], bl
mov byte ptr [esi + 03B8h], bl
jne short loc_45acb5
or al, 010h
jmp short loc_45acb7
loc_45acb5:
and al, 0EFh
loc_45acb7:
push esi
mov byte ptr [esi + 0428h], al
call near ptr _ZN6CWorld3AddEP7CEntity
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 0Ch
test eax, eax
je short loc_45ace9
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
mov cl, byte ptr [eax + 036h]
and cl, 7
add esp, 8
or cl, 048h
mov byte ptr [eax + 036h], cl
loc_45ace9:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
lea eax, [eax + unk_b7ce48]
push eax
mov ecx, esi
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
push 1
push 1
push 012h
push esi
mov ecx, offset TheCamera
call near ptr _ZN7CCamera11TakeControlEP7CEntityssi
push 1
mov ecx, offset TheCamera
call near ptr _ZN7CCamera27SetZoomValueCamStringScriptEs
mov ecx, dword ptr [esp + 0Ch]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
