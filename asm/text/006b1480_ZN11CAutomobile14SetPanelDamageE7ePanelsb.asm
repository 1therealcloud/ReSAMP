.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile20SpawnFlyingComponentEij:near
extern _ZN14CBouncingPanel8SetPanelEssf:near
extern _ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN8CVehicle22SetComponentVisibilityEP7RwFramej:near
extern _ZNK14CDamageManager14GetPanelStatusEi:near
extern randomf:near
extern sub_71c2b0:near
public _ZN11CAutomobile14SetPanelDamageE7ePanelsb
public loc_6b1500
public loc_6b1531
public loc_6b1568
public loc_6b1580
public loc_6b1599
public loc_6b15b1
public loc_6b15ca
public loc_6b15da
public loc_6b15eb
.text segment byte public use32 'CODE'
_ZN11CAutomobile14SetPanelDamageE7ePanelsb:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, ecx
push edi
lea ecx, [esi + 05A0h]
call near ptr _ZNK14CDamageManager14GetPanelStatusEi
push edi
mov bl, al
call near ptr _ZN14CDamageManager24GetCarNodeIndexFromPanelE7ePanels
mov ebp, eax
mov eax, dword ptr [esi + ebp*4 + 0648h]
add esp, 4
test eax, eax
je near ptr loc_6b15eb
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 05Ch]
mov ecx, ebp
mov eax, 1
shl eax, cl
test dword ptr [edx + 0310h], eax
je near ptr loc_6b15eb
cmp bl, 2
jne near ptr loc_6b1580
mov ecx, dword ptr [esi + 0384h]
test dword ptr [ecx + 0CCh], 010000000h
jne near ptr loc_6b15eb
xor edi, edi
lea ecx, [esi + 06ACh]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6b1500:
mov ax, word ptr [ecx]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6b1531
movsx edx, ax
cmp edx, ebp
je short loc_6b1568
inc edi
add ecx, 020h
cmp edi, 3
jle short loc_6b1500
mov eax, dword ptr [esi + ebp*4 + 0648h]
push 2
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_6b1531:
cmp ebp, 012h
je short loc_6b1568
cmp ebp, 0Fh
je short loc_6b1568
cmp ebp, 0Eh
je short loc_6b1568
push 0BF000000h
push 0BE4CCCCDh
call near ptr randomf
fstp dword ptr [esp + 4]
add esp, 4
push 1
shl edi, 5
push ebp
lea ecx, [edi + esi*1 + 06ACh]
call near ptr _ZN14CBouncingPanel8SetPanelEssf
loc_6b1568:
mov eax, dword ptr [esi + ebp*4 + 0648h]
push 2
push eax
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_6b1580:
cmp bl, 1
jne short loc_6b15b1
cmp edi, 4
jne short loc_6b1599
push 0
push 05Bh
lea ecx, [esi + 0138h]
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
loc_6b1599:
mov ecx, dword ptr [esi + ebp*4 + 0648h]
push 2
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
pop edi
pop esi
pop ebp
pop ebx
ret 8
loc_6b15b1:
cmp bl, 3
jne short loc_6b15eb
mov al, byte ptr [esp + 018h]
test al, al
jne short loc_6b15ca
push 5
push ebp
mov ecx, esi
call near ptr _ZN11CAutomobile20SpawnFlyingComponentEij
jmp short loc_6b15da
loc_6b15ca:
cmp edi, 4
jne short loc_6b15da
push 0
push esi
call near ptr sub_71c2b0
add esp, 8
loc_6b15da:
mov edx, dword ptr [esi + ebp*4 + 0648h]
push 0
push edx
mov ecx, esi
call near ptr _ZN8CVehicle22SetComponentVisibilityEP7RwFramej
loc_6b15eb:
pop edi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
