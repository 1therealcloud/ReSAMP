.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN21CAEVehicleAudioEntityD2Ev:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN5CRope6RemoveEv:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN6CRopes6aRopesE:byte
extern _ZN6CRopes8FindRopeEj:near
extern _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei:near
extern _ZN7CReplay20RecordVehicleDeletedEP8CVehicle:near
extern _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh:near
extern _ZN8CCarCtrl19NumAmbulancesOnDutyE:byte
extern _ZN8CCarCtrl19NumFireTrucksOnDutyE:byte
extern _ZN8CVehicle14DeleteRwObjectEv:near
extern _ZN8CVehicle20m_aSpecialColVehicleE:byte
extern _ZN9CPhysicalD2Ev:near
extern _ZTV8CVehicle:byte
extern _eh_handler_6e2b40:near
extern g_fxMan:byte
extern unk_859f80:byte
public _ZN8CVehicleD2Ev
public loc_6e2bc9
public loc_6e2be0
public loc_6e2bf3
public loc_6e2c01
public loc_6e2c16
public loc_6e2c38
public loc_6e2c4e
public loc_6e2c69
public loc_6e2c84
public loc_6e2c9f
public loc_6e2cba
public loc_6e2cd3
public loc_6e2cf6
public loc_6e2d1c
.text segment byte public use32 'CODE'
_ZN8CVehicleD2Ev:
push -1
push offset _eh_handler_6e2b40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esi], offset _ZTV8CVehicle
push esi
mov dword ptr [esp + 01Ch], 1
call near ptr _ZN7CReplay20RecordVehicleDeletedEP8CVehicle
xor ebx, ebx
add esp, 4
mov ecx, esi
mov word ptr [esi + 045Ch], bx
call near ptr _ZN8CVehicle14DeleteRwObjectEv
mov edi, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 06572EC3h
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
push eax
push 1
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
mov ecx, dword ptr [esi + 0460h]
add esp, 8
cmp ecx, ebx
je short loc_6e2bc9
mov edx, dword ptr [ecx]
call dword ptr [edx + 054h]
loc_6e2bc9:
mov al, byte ptr [esi + 0488h]
xor edi, edi
db 03Ah,0C3h ; cmp al, bl
jbe short loc_6e2c01
jmp short loc_6e2be0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_6e2be0:
movzx eax, di
mov ecx, dword ptr [esi + eax*4 + 0464h]
cmp ecx, ebx
je short loc_6e2bf3
mov edx, dword ptr [ecx]
call dword ptr [edx + 054h]
loc_6e2bf3:
movzx ax, byte ptr [esi + 0488h]
inc edi
cmp di, ax
jb short loc_6e2be0
loc_6e2c01:
mov ecx, dword ptr [esi + 0490h]
cmp ecx, ebx
je short loc_6e2c16
call near ptr _ZN5CFire10ExtinguishEv
mov dword ptr [esi + 0490h], ebx
loc_6e2c16:
push 1
push esi
call near ptr _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh
mov al, byte ptr [esi + 0428h]
add esp, 8
test al, 2
je short loc_6e2c38
dec dword ptr ds:[_ZN8CCarCtrl19NumAmbulancesOnDutyE]
and byte ptr [esi + 0428h], 0FDh
loc_6e2c38:
test byte ptr [esi + 0428h], 4
je short loc_6e2c4e
dec dword ptr ds:[_ZN8CCarCtrl19NumFireTrucksOnDutyE]
and byte ptr [esi + 0428h], 0FBh
loc_6e2c4e:
mov al, byte ptr [esi + 048Bh]
cmp al, 0FFh
jle short loc_6e2c69
movsx ecx, al
mov dword ptr [ecx*4 + _ZN8CVehicle20m_aSpecialColVehicleE], ebx
mov byte ptr [esi + 048Bh], 0FFh
loc_6e2c69:
mov eax, dword ptr [esi + 0578h]
cmp eax, ebx
je short loc_6e2c84
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [esi + 0578h], ebx
loc_6e2c84:
mov eax, dword ptr [esi + 057Ch]
cmp eax, ebx
je short loc_6e2c9f
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [esi + 057Ch], ebx
loc_6e2c9f:
mov eax, dword ptr [esi + 0580h]
cmp eax, ebx
je short loc_6e2cba
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
mov dword ptr [esi + 0580h], ebx
loc_6e2cba:
mov eax, dword ptr [esi + 0588h]
cmp eax, ebx
je short loc_6e2cd3
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi + 0588h], ebx
loc_6e2cd3:
lea edx, [esi + 01Dh]
push edx
call near ptr _ZN6CRopes8FindRopeEj
add esp, 4
cmp eax, ebx
jl short loc_6e2cf6
mov ecx, eax
imul ecx, ecx, 0328h
add ecx, offset _ZN6CRopes6aRopesE
call near ptr _ZN5CRope6RemoveEv
loc_6e2cf6:
test dword ptr [esi + 040h], 020000000h
jne short loc_6e2d1c
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_6e2d1c
push ebx
push esi
call near ptr _ZN7CDarkel26RegisterCarBlownUpByPlayerEP8CVehiclei
add esp, 8
loc_6e2d1c:
lea ecx, [esi + 0138h]
mov byte ptr [esp + 018h], bl
call near ptr _ZN21CAEVehicleAudioEntityD2Ev
mov ecx, esi
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN9CPhysicalD2Ev
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
