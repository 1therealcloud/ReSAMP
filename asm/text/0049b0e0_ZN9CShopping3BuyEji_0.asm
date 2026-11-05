.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile7FixDoorEi6eDoors:near
extern _ZN11CAutomobile7FixTyreE7eWheels:near
extern _ZN11CAutomobile8FixPanelEi7ePanels:near
extern _ZN8CVehicle17AddVehicleUpgradeEi:near
public _ZN9CShopping3BuyEji_0
public loc_49b12c
public loc_49b13f
public loc_49b155
public loc_49b17d
public loc_49b18c
public loc_49b19b
public loc_49b1aa
public loc_49b1b5
public loc_49b1bc
public loc_49b1d4
.text segment byte public use32 'CODE'
_ZN9CShopping3BuyEji_0:
push ebx
push ebp
push esi
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ebp, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov esi, eax
movsx eax, word ptr [esi + 022h]
mov ebx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add esp, 8
push edi
mov ecx, esi
call near ptr _ZN8CVehicle17AddVehicleUpgradeEi
mov eax, dword ptr [esi + 0590h]
test eax, eax
db 0Fh,085h,09Ch,00h,00h,00h ; jne 0x49b1b5
xor eax, eax
mov ax, word ptr [ebp + 012h]
test ah, 1
je short loc_49b12c
shr eax, 0Ah
and eax, 01Fh
jmp short loc_49b13f
loc_49b12c:
mov ecx, dword ptr [ebx + 05Ch]
shr eax, 0Ah
and eax, 01Fh
shl eax, 5
mov eax, dword ptr [eax + ecx*1 + 0D0h]
loc_49b13f:
add eax, -2
cmp eax, 0Fh
db 077h,06Eh ; ja 0x49b1b5
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x49b1d4]
dd offset loc_49b1d4
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x49b1bc]
dd offset loc_49b1bc
loc_49b155:
push 0
mov ecx, esi
call near ptr _ZN11CAutomobile7FixTyreE7eWheels
push 2
mov ecx, esi
call near ptr _ZN11CAutomobile7FixTyreE7eWheels
push 1
mov ecx, esi
call near ptr _ZN11CAutomobile7FixTyreE7eWheels
push 3
mov ecx, esi
call near ptr _ZN11CAutomobile7FixTyreE7eWheels
pop esi
pop ebp
pop ebx
ret
loc_49b17d:
push 5
push 0Ch
mov ecx, esi
call near ptr _ZN11CAutomobile8FixPanelEi7ePanels
pop esi
pop ebp
pop ebx
ret
loc_49b18c:
push 6
push 0Dh
mov ecx, esi
call near ptr _ZN11CAutomobile8FixPanelEi7ePanels
pop esi
pop ebp
pop ebx
ret
loc_49b19b:
push 0
push 010h
mov ecx, esi
call near ptr _ZN11CAutomobile7FixDoorEi6eDoors
pop esi
pop ebp
pop ebx
ret
loc_49b1aa:
push 1
push 011h
mov ecx, esi
call near ptr _ZN11CAutomobile7FixDoorEi6eDoors
loc_49b1b5:
pop esi
pop ebp
pop ebx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_49b1bc:
dd offset loc_49b155
dd offset loc_49b17d
dd offset loc_49b18c
dd offset loc_49b19b
dd offset loc_49b1aa
dd offset loc_49b1b5
loc_49b1d4:
db 00h,05h,05h,05h,05h,05h,05h,05h,05h,05h,01h,02h,05h,05h,03h,04h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
