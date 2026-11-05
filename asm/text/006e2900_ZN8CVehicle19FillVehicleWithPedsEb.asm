.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN13CCarEnterExit17SetPedInCarDirectEP4CPedP8CVehicleib:near
extern _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei:near
extern _ZN15CPedClothesDesc8SetModelEPKci:near
extern _ZN6CStats12SetStatValueEtf:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
extern aAfro:byte
extern unk_8e4cd0:byte
public _ZN8CVehicle19FillVehicleWithPedsEb
public loc_6e294b
public loc_6e2950
public loc_6e2965
public loc_6e2970
public loc_6e2987
public loc_6e29a1
public loc_6e29ad
public loc_6e29b0
public loc_6e29d5
public loc_6e29e5
public loc_6e29f6
public loc_6e2a0a
public loc_6e2a1a
.text segment byte public use32 'CODE'
_ZN8CVehicle19FillVehicleWithPedsEb:
push ecx
mov al, byte ptr [esp + 8]
test al, al
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN6CWorld7PlayersE]
mov esi, ecx
mov dword ptr [esp + 010h], edi
je short loc_6e294b
push 0447A0000h
push 015h
xor ebx, ebx
call near ptr _ZN6CStats12SetStatValueEtf
mov eax, dword ptr [edi + 0480h]
mov ecx, dword ptr [eax + 4]
add esp, 8
push 1
push offset aAfro
call near ptr _ZN15CPedClothesDesc8SetModelEPKci
push ebx
push edi
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
jmp short loc_6e2950
loc_6e294b:
mov ebx, 05Fh
loc_6e2950:
movzx ecx, byte ptr [esi + 0488h]
or ebp, 0FFFFFFFFh
cmp ecx, -1
jle near ptr loc_6e2a1a
jmp short loc_6e2970
loc_6e2965:
mov edi, dword ptr [esp + 010h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6e2970:
cmp ebp, -1
jne short loc_6e2987
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_6e2987
cmp eax, edi
je near ptr loc_6e2a0a
loc_6e2987:
lea edx, [ebx + ebx*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
je short loc_6e29a1
push 8
push ebx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_6e2a0a
loc_6e29a1:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6e29ad
add eax, 030h
jmp short loc_6e29b0
loc_6e29ad:
lea eax, [esi + 4]
loc_6e29b0:
push 0
push eax
push ebx
push 5
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
add esp, 010h
cmp ebp, -1
mov edi, eax
jne short loc_6e29e5
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
je short loc_6e29d5
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_6e29d5:
push 1
push 0
push esi
push edi
call near ptr _ZN13CCarEnterExit17SetPedInCarDirectEP4CPedP8CVehicleib
add esp, 010h
jmp short loc_6e2a0a
loc_6e29e5:
mov ecx, dword ptr [esi + ebp*4 + 0464h]
test ecx, ecx
je short loc_6e29f6
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_6e29f6:
push ebp
push esi
call near ptr _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei
push 0
push eax
push esi
push edi
call near ptr _ZN13CCarEnterExit17SetPedInCarDirectEP4CPedP8CVehicleib
add esp, 018h
loc_6e2a0a:
movzx eax, byte ptr [esi + 0488h]
inc ebp
cmp ebp, eax
jl near ptr loc_6e2965
loc_6e2a1a:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
