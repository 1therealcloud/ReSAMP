.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CGameLogic43SetPlayerWantedLevelForForbiddenTerritoriesEb:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CStats12SetStatValueEtf:near
extern _ZN6CStats16SetNewRecordStatEtf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWanted17UpdateWantedLevelEv:near
extern _ZN8CWeather13WeatherRegionE:byte
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
extern _printf:near
extern aCoppursuitPoint:byte
extern aCoppursuitTotal:byte
extern sub_5625f0:near
extern sub_562760:near
extern unk_858c54:byte
public _ZN7CWanted6UpdateEv
public loc_562cb9
public loc_562cdf
public loc_562cf3
public loc_562d0e
public loc_562d22
public loc_562d3c
public loc_562d64
public loc_562d66
public loc_562d79
public loc_562dce
public loc_562dd9
public loc_562e22
public loc_562e23
public loc_562e42
public loc_562e60
public loc_562e72
public loc_562e74
public loc_562e8f
public loc_562eb0
public loc_562ed0
public loc_562ee4
public loc_562ee8
public loc_562eef
public loc_562efa
public loc_562f17
public loc_562f1c
public loc_562f41
public loc_562f4c
.text segment byte public use32 'CODE'
_ZN7CWanted6UpdateEv:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, ecx
cmp dword ptr [esi + 02Ch], 5
mov al, byte ptr [esi + 028h]
push edi
jl short loc_562cdf
test al, al
jne short loc_562cb9
mov dword ptr [esi + 020h], 0
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 024h], eax
mov byte ptr [esi + 028h], 1
loc_562cb9:
mov al, byte ptr [esi + 028h]
test al, al
je short loc_562d22
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, dword ptr [esi + 024h]
cmp ecx, 03E8h
jbe short loc_562d22
inc dword ptr [esi + 020h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 024h], edx
jmp short loc_562d22
loc_562cdf:
test al, al
je short loc_562d22
mov eax, dword ptr [esi + 020h]
fild dword ptr [esi + 020h]
test eax, eax
jge short loc_562cf3
fadd dword ptr ds:[unk_858c54]
loc_562cf3:
push ecx
fstp dword ptr [esp]
push 033h
call near ptr _ZN6CStats16SetNewRecordStatEtf
fild dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
jge short loc_562d0e
fadd dword ptr ds:[unk_858c54]
loc_562d0e:
add esp, 4
fstp dword ptr [esp]
push 034h
call near ptr _ZN6CStats12SetStatValueEtf
add esp, 8
mov byte ptr [esi + 028h], 0
loc_562d22:
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 04E20h
cmp eax, edx
jbe short loc_562d3c
xor eax, eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 030h], eax
loc_562d3c:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr [esi + 8]
cmp eax, 03E8h
jbe near ptr loc_562eef
mov ax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
test ax, ax
je short loc_562d64
db 066h,03Dh,04h,00h ; cmp ax, 4
je short loc_562d64
xor bl, bl
jmp short loc_562d66
loc_562d64:
mov bl, 1
loc_562d66:
cmp dword ptr [esi + 02Ch], 1
jle short loc_562d79
test bl, bl
je short loc_562dce
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_562dce
loc_562d79:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_562dd9
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov ecx, eax
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
jne short loc_562dce
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 4
je short loc_562dce
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 3
jne short loc_562dd9
loc_562dce:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 8], ecx
jmp short loc_562e42
loc_562dd9:
lea edx, [esp + 018h]
push -1
push edx
call near ptr _Z15FindPlayerCoorsi
mov edx, dword ptr [eax]
add esp, 8
push 041900000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr sub_5625f0
add esp, 010h
test eax, eax
jne short loc_562e42
test bl, bl
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esi]
mov dword ptr [esi + 8], ecx
je short loc_562e22
add eax, -2
jmp short loc_562e23
loc_562e22:
dec eax
loc_562e23:
xor edx, edx
test eax, eax
setl dl
mov dword ptr [esi], eax
mov ecx, esi
dec edx
and eax, edx
mov dword ptr [esi], eax
call near ptr _ZN7CWanted17UpdateWantedLevelEv
push 1
call near ptr _ZN10CGameLogic43SetPlayerWantedLevelForForbiddenTerritoriesEb
add esp, 4
loc_562e42:
mov ecx, esi
call near ptr sub_562760
xor bl, bl
xor cl, cl
mov byte ptr [esp + 013h], cl
lea eax, [esi + 01F4h]
mov edi, 0Ah
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_562e60:
cmp dword ptr [eax], 0
je short loc_562e72
inc bl
test cl, cl
je short loc_562e74
mov byte ptr [esp + 013h], 1
jmp short loc_562e74
loc_562e72:
mov cl, 1
loc_562e74:
add eax, 4
dec edi
jne short loc_562e60
cmp bl, byte ptr [esi + 018h]
je short loc_562e8f
push offset aCoppursuitTotal
call near ptr _printf
add esp, 4
mov byte ptr [esi + 018h], bl
loc_562e8f:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_562eef
push offset aCoppursuitPoint
call near ptr _printf
add esp, 4
mov bl, 1
xor dl, dl
jmp short loc_562eb0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_562eb0:
movzx eax, dl
lea ecx, [esi + eax*4 + 01F4h]
cmp dword ptr [ecx], 0
jne short loc_562ee8
cmp dl, 0Ah
mov al, dl
jae short loc_562ee4
jmp short loc_562ed0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_562ed0:
movzx edi, al
mov ebp, dword ptr [esi + edi*4 + 01F4h]
test ebp, ebp
jne short loc_562efa
inc al
cmp al, 0Ah
jb short loc_562ed0
loc_562ee4:
test bl, bl
jne short loc_562eef
loc_562ee8:
inc dl
cmp dl, 0Ah
jb short loc_562eb0
loc_562eef:
mov al, byte ptr [esi + 01Eh]
test al, 7
jne short loc_562f17
xor eax, eax
jmp short loc_562f1c
loc_562efa:
movzx eax, al
mov edi, dword ptr [esi + eax*4 + 01F4h]
lea eax, [esi + eax*4 + 01F4h]
mov dword ptr [ecx], edi
mov dword ptr [eax], 0
xor bl, bl
jmp short loc_562ee8
loc_562f17:
mov eax, 1
loc_562f1c:
cmp byte ptr [esi + 0298h], al
je short loc_562f4c
mov ecx, esi
call near ptr _ZN7CWanted17UpdateWantedLevelEv
test byte ptr [esi + 01Eh], 7
jne short loc_562f41
xor eax, eax
mov byte ptr [esi + 0298h], al
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_562f41:
mov eax, 1
mov byte ptr [esi + 0298h], al
loc_562f4c:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
