.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming20GetDefaultMedicModelEv:near
extern _ZN10CStreaming22GetDefaultFiremanModelEv:near
extern _ZN11CPopulation14UpdatePedCountEP4CPedh:near
extern _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc:near
extern _ZN11CPopulation34ChooseCivilianOccupationForVehicleEbP8CVehicle:near
extern _ZN11CPopulation35FindSpecificDriverModelForCar_ToUseEi:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN13CCarEnterExit17SetPedInCarDirectEP4CPedP8CVehicleib:near
extern _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei:near
extern _ZN6CGangs18ChooseGangPedModelEs:near
extern unk_8e4cd0:byte
extern unk_a9b0e4:byte
public _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb
public loc_613a27
public loc_613a2a
public loc_613a68
public loc_613a8a
public loc_613a96
public loc_613aa5
public loc_613ab4
public loc_613ac3
public loc_613ad2
public loc_613ade
public loc_613aea
public loc_613b0b
public loc_613b2c
public loc_613b3e
public loc_613b43
public loc_613b4d
public loc_613b56
public loc_613b76
public loc_613b95
public loc_613b9f
public loc_613bd4
public loc_613be0
public loc_613c04
.text segment byte public use32 'CODE'
_ZN11CPopulation11AddPedInCarEP8CVehiclebiibb:
sub esp, 018h
push ebx
push esi
push edi
lea eax, [esp + 018h]
push -1
push eax
mov bl, 1
call near ptr _Z15FindPlayerCoorsi
mov edi, dword ptr [esp + 030h]
mov eax, dword ptr [edi + 014h]
add esp, 8
test eax, eax
je short loc_613a27
add eax, 030h
jmp short loc_613a2a
loc_613a27:
lea eax, [edi + 4]
loc_613a2a:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
movsx ecx, word ptr [edi + 022h]
push ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
call near ptr _ZN11CPopulation35FindSpecificDriverModelForCar_ToUseEi
mov cl, byte ptr [esp + 030h]
add esp, 4
test cl, cl
je short loc_613a68
test eax, eax
jl short loc_613a68
lea edx, [eax + eax*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
db 0Fh,084h,0DBh,00h,00h,00h ; je 0x613b43
loc_613a68:
movsx eax, word ptr [edi + 022h]
add eax, 0FFFFFE69h
cmp eax, 0C0h
db 0Fh,087h,08Fh,00h,00h,00h ; ja 0x613b0b
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x613c04]
dd offset loc_613c04
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x613be0]
dd offset loc_613be0
loc_613a8a:
mov esi, 6
xor eax, eax
jmp near ptr loc_613b76
loc_613a96:
mov esi, 6
mov eax, 1
jmp near ptr loc_613b76
loc_613aa5:
mov esi, 6
mov eax, 2
jmp near ptr loc_613b76
loc_613ab4:
mov esi, 6
mov eax, 4
jmp near ptr loc_613b76
loc_613ac3:
mov esi, 6
mov eax, 5
jmp near ptr loc_613b76
loc_613ad2:
mov esi, 012h
call near ptr _ZN10CStreaming20GetDefaultMedicModelEv
jmp short loc_613b4d
loc_613ade:
mov esi, 013h
call near ptr _ZN10CStreaming22GetDefaultFiremanModelEv
jmp short loc_613b4d
loc_613aea:
push 0
push 0
push 1
push 0
push -1
push -1
push -1
push 0
push 0
call near ptr _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc
add esp, 024h
cmp eax, -1
jne short loc_613b43
jmp short loc_613b3e
loc_613b0b:
mov eax, dword ptr [esp + 030h]
xor bl, bl
cmp eax, 0Eh
jl short loc_613b2c
cmp eax, 017h
jg short loc_613b2c
lea esi, [eax - 7]
add eax, -0Eh
push eax
call near ptr _ZN6CGangs18ChooseGangPedModelEs
add esp, 4
jmp short loc_613b4d
loc_613b2c:
mov edx, dword ptr [esp + 038h]
push edi
push edx
call near ptr _ZN11CPopulation34ChooseCivilianOccupationForVehicleEbP8CVehicle
add esp, 8
test eax, eax
jge short loc_613b43
loc_613b3e:
mov eax, 7
loc_613b43:
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov esi, dword ptr [ecx + 028h]
loc_613b4d:
test eax, eax
jge short loc_613b56
mov eax, 7
loc_613b56:
test bl, bl
jne short loc_613b76
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [edx + 01Ch]
test ecx, ecx
jne short loc_613b76
mov ecx, dword ptr ds:[unk_a9b0e4]
mov esi, dword ptr [ecx + 028h]
mov eax, 7
loc_613b76:
push 0
lea edx, [esp + 010h]
push edx
push eax
push esi
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
mov esi, eax
mov eax, dword ptr [esp + 044h]
add esp, 010h
test eax, eax
jge short loc_613b95
xor eax, eax
jmp short loc_613b9f
loc_613b95:
push eax
push edi
call near ptr _ZN13CCarEnterExit35ComputeTargetDoorToEnterAsPassengerERK8CVehiclei
add esp, 8
loc_613b9f:
mov ecx, dword ptr [esp + 02Ch]
push ecx
push eax
push edi
push esi
call near ptr _ZN13CCarEnterExit17SetPedInCarDirectEP4CPedP8CVehicleib
mov al, byte ptr [esp + 04Ch]
add esp, 010h
test al, al
je short loc_613bd4
push 1
push esi
call near ptr _ZN11CPopulation14UpdatePedCountEP4CPedh
push 0
push esi
mov dword ptr [esi + 0598h], 014h
call near ptr _ZN11CPopulation14UpdatePedCountEP4CPedh
add esp, 010h
loc_613bd4:
pop edi
mov eax, esi
pop esi
pop ebx
add esp, 018h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_613be0:
dd offset loc_613ade
dd offset loc_613ad2
dd offset loc_613aa5
dd offset loc_613a8a
dd offset loc_613ac3
dd offset loc_613ab4
dd offset loc_613a96
dd offset loc_613aea
dd offset loc_613b0b
loc_613c04:
db 00h,08h,08h,08h,08h,08h,08h,08h,08h,01h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,02h,08h,08h,03h,08h,04h,04h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,05h,08h,08h,08h,08h,08h,08h,03h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,06h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,07h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,03h,03h,03h
db 03h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
