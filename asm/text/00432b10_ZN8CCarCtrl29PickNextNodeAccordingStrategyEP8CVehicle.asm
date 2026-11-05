.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN8CCarCtrl20PickNextNodeRandomlyEP8CVehicle:near
extern _ZN8CCarCtrl22PickNextNodeToChaseCarEP8CVehiclefffS1_:near
extern _ZN8CCarCtrl24PickNextNodeToFollowPathEP8CVehicle:near
extern unk_96f854:byte
public _ZN8CCarCtrl29PickNextNodeAccordingStrategyEP8CVehicle
public loc_432b73
public loc_432b94
public loc_432be7
public loc_432bfa
public loc_432c07
public loc_432c13
public loc_432c16
public loc_432c31
public loc_432c40
public loc_432c54
public loc_432c64
.text segment byte public use32 'CODE'
_ZN8CCarCtrl29PickNextNodeAccordingStrategyEP8CVehicle:
sub esp, 024h
push esi
mov esi, dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 0394h]
mov edx, eax
shr edx, 010h
imul edx, edx, 01Ch
movzx ecx, ax
mov ecx, dword ptr [ecx*4 + unk_96f854]
mov dl, byte ptr [ecx + edx*1 + 019h]
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 02Ch], eax
mov ecx, dword ptr [esp + 02Ch]
shr ecx, 010h
imul ecx, ecx, 01Ch
shr dl, 4
movzx eax, ax
and dl, 3
mov byte ptr [esi + 03D1h], dl
mov edx, dword ptr [eax*4 + unk_96f854]
mov al, byte ptr [edx + ecx*1 + 01Ah]
shr al, 4
cmp al, 8
push edi
jb short loc_432b73
cmp al, 9
ja short loc_432b73
mov byte ptr [esi + 03D1h], 0FFh
loc_432b73:
movsx eax, byte ptr [esi + 03BAh]
add eax, -2
cmp eax, 042h
db 0Fh,087h,0BAh,00h,00h,00h ; ja 0x432c40
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x432c64]
dd offset loc_432c64
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x432c54]
dd offset loc_432c54
loc_432b94:
lea ecx, [esp + 8]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
push 0
push -1
mov edi, eax
call near ptr _Z17FindPlayerVehicleib
add esp, 010h
push eax
lea edx, [esp + 018h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov eax, dword ptr [eax + 8]
add esp, 8
push eax
lea ecx, [esp + 028h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [edi]
add esp, 8
push edx
push eax
push esi
call near ptr _ZN8CCarCtrl22PickNextNodeToChaseCarEP8CVehiclefffS1_
add esp, 014h
pop edi
pop esi
add esp, 024h
ret
loc_432be7:
mov eax, dword ptr [esi + 041Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_432bfa
lea edi, [eax + 4]
loc_432bfa:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_432c07
lea edx, [eax + 4]
loc_432c07:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_432c13
add ecx, 030h
jmp short loc_432c16
loc_432c13:
lea ecx, [eax + 4]
loc_432c16:
mov edx, dword ptr [edx + 4]
push eax
mov eax, dword ptr [edi + 8]
push eax
mov eax, dword ptr [ecx]
push edx
push eax
push esi
call near ptr _ZN8CCarCtrl22PickNextNodeToChaseCarEP8CVehiclefffS1_
add esp, 014h
pop edi
pop esi
add esp, 024h
ret
loc_432c31:
push esi
call near ptr _ZN8CCarCtrl24PickNextNodeToFollowPathEP8CVehicle
add esp, 4
pop edi
pop esi
add esp, 024h
ret
loc_432c40:
push esi
call near ptr _ZN8CCarCtrl20PickNextNodeRandomlyEP8CVehicle
add esp, 4
pop edi
xor al, al
pop esi
add esp, 024h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_432c54:
dd offset loc_432b94
dd offset loc_432c31
dd offset loc_432be7
dd offset loc_432c40
loc_432c64:
db 00h,03h,00h,03h,03h,03h,01h,03h,03h,03h,01h,03h,03h,02h,03h,02h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,00h,03h,03h,03h,03h,03h,03h
db 03h,03h,02h,03h,02h,03h,03h,03h,03h,03h,03h,02h,03h,03h,03h,02h
db 02h,02h,02h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
