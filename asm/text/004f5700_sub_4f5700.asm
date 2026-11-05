.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN14CAEAudioEntity20m_pAudioEventVolumesE:byte
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN21CAEVehicleAudioEntity15s_pPlayerDriverE:byte
extern _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs:near
extern sub_4ef520:near
extern sub_4efc60:near
extern sub_4f4e60:near
public sub_4f5700
public loc_4f5789
public loc_4f5790
public loc_4f57b3
public loc_4f57c2
public loc_4f57fb
public loc_4f5843
public loc_4f5881
public loc_4f58a4
public loc_4f58dd
public loc_4f591a
public loc_4f5920
public loc_4f5957
public loc_4f5960
public loc_4f59af
public loc_4f59c5
public loc_4f59ec
public loc_4f5a05
public loc_4f5a58
public loc_4f5a90
public loc_4f5ac0
public loc_4f5ad4
public loc_4f5ae2
public loc_4f5af5
public loc_4f5af7
public loc_4f5b0c
.text segment byte public use32 'CODE'
sub_4f5700:
push ecx
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
xor ebx, ebx
mov byte ptr [esi + 0A7h], bl
mov ecx, dword ptr [eax + 0460h]
mov dword ptr ds:[_ZN21CAEVehicleAudioEntity15s_pPlayerDriverE], ecx
mov al, byte ptr [esi + 080h]
db 03Ah,0C3h ; cmp al, bl
push edi
je near ptr loc_4f5a05
cmp al, 1
je near ptr loc_4f5a05
cmp al, 5
je near ptr loc_4f5957
cmp al, 4
je near ptr loc_4f5957
cmp al, 6
je near ptr loc_4f5957
cmp al, 2
jne near ptr loc_4f57fb
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 04Dh]
mov dword ptr [esp + 0Ch], eax
push 028h
mov ecx, offset AESoundManager
fild dword ptr [esp + 010h]
fstp dword ptr [esi + 0D8h]
call near ptr sub_4ef520
test ax, ax
je short loc_4f5789
push ebx
push 028h
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4f5789:
xor edi, edi
jmp short loc_4f5790
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f5790:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4f5790
cmp word ptr [esi + 0E0h], -1
jne short loc_4f57c2
xor ecx, ecx
mov cx, word ptr [esi + 0DCh]
push ecx
loc_4f57b3:
call near ptr sub_4f4e60
add esp, 4
mov word ptr [esi + 0E0h], ax
loc_4f57c2:
xor edx, edx
mov dx, word ptr [esi + 0DEh]
push 028h
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne near ptr loc_4f5b0c
xor eax, eax
mov ax, word ptr [esi + 0DEh]
push 028h
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
pop ecx
ret
loc_4f57fb:
cmp al, 3
jne short loc_4f5843
cmp word ptr [esi + 0E0h], -1
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 04Dh]
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fstp dword ptr [esi + 0D8h]
jne near ptr loc_4f5b0c
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr sub_4f4e60
add esp, 4
pop edi
mov word ptr [esi + 0E0h], ax
pop esi
pop ebx
pop ecx
ret
loc_4f5843:
cmp al, 8
jne near ptr loc_4f58dd
mov ecx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx edx, byte ptr [ecx + 04Dh]
mov dword ptr [esp + 0Ch], edx
push 028h
mov ecx, offset AESoundManager
fild dword ptr [esp + 010h]
fstp dword ptr [esi + 0D8h]
call near ptr sub_4ef520
test ax, ax
je short loc_4f5881
push ebx
push 028h
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4f5881:
cmp word ptr [esi + 0E0h], -1
jne short loc_4f58a4
xor eax, eax
mov ax, word ptr [esi + 0DCh]
push eax
call near ptr sub_4f4e60
add esp, 4
mov word ptr [esi + 0E0h], ax
loc_4f58a4:
xor ecx, ecx
mov cx, word ptr [esi + 0DEh]
push 028h
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne near ptr loc_4f5b0c
xor edx, edx
mov dx, word ptr [esi + 0DEh]
push 028h
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
pop edi
pop esi
pop ebx
pop ecx
ret
loc_4f58dd:
cmp al, 9
jne near ptr loc_4f5b0c
mov eax, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx ecx, byte ptr [eax + 04Dh]
mov dword ptr [esp + 0Ch], ecx
push 028h
mov ecx, offset AESoundManager
fild dword ptr [esp + 010h]
fstp dword ptr [esi + 0D8h]
call near ptr sub_4ef520
test ax, ax
je short loc_4f591a
push ebx
push 028h
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4f591a:
xor edi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4f5920:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4f5920
or edi, 0FFFFFFFFh
cmp word ptr [esi + 0E0h], di
jne near ptr loc_4f57c2
xor eax, eax
mov ax, word ptr [esi + 0DCh]
cmp ax, di
je near ptr loc_4f57c2
push eax
jmp near ptr loc_4f57b3
loc_4f5957:
xor edi, edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4f5960:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4f5960
xor eax, eax
mov ax, word ptr [esi + 0DEh]
or edi, 0FFFFFFFFh
cmp ax, di
je short loc_4f59c5
push 028h
push eax
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4f59c5
push 028h
mov ecx, offset AESoundManager
call near ptr sub_4ef520
test ax, ax
je short loc_4f59af
push ebx
push 028h
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4f59af:
xor ecx, ecx
mov cx, word ptr [esi + 0DEh]
push 028h
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_4f59c5:
xor eax, eax
mov ax, word ptr [esi + 0DCh]
cmp ax, di
je short loc_4f59ec
cmp word ptr [esi + 0E0h], di
jne short loc_4f59ec
push eax
call near ptr sub_4f4e60
add esp, 4
mov word ptr [esi + 0E0h], ax
loc_4f59ec:
pop edi
mov dword ptr [esi + 022Ch], 0BF800000h
mov dword ptr [esi + 0230h], 0C2C80000h
pop esi
pop ebx
pop ecx
ret
loc_4f5a05:
or edi, 0FFFFFFFFh
mov byte ptr [esi + 0AAh], bl
mov dword ptr [esi + 0ACh], ebx
mov word ptr [esi + 0148h], di
mov word ptr [esi + 014Ah], di
mov edx, dword ptr ds:[_ZN14CAEAudioEntity20m_pAudioEventVolumesE]
movsx eax, byte ptr [edx + 04Dh]
mov dword ptr [esp + 0Ch], eax
push 028h
mov ecx, offset AESoundManager
fild dword ptr [esp + 010h]
fstp dword ptr [esi + 0D8h]
call near ptr sub_4ef520
test ax, ax
je short loc_4f5a58
push ebx
push 028h
mov ecx, offset AESoundManager
call near ptr sub_4efc60
loc_4f5a58:
xor eax, eax
mov ax, word ptr [esi + 0DCh]
cmp ax, di
je near ptr loc_4f5b0c
cmp word ptr [esi + 0DEh], di
je near ptr loc_4f5b0c
cmp word ptr [esi + 0E0h], di
jne short loc_4f5a90
push eax
call near ptr sub_4f4e60
add esp, 4
mov word ptr [esi + 0E0h], ax
loc_4f5a90:
xor ecx, ecx
mov cx, word ptr [esi + 0DEh]
push 028h
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
jne short loc_4f5ac0
xor edx, edx
mov dx, word ptr [esi + 0DEh]
push 028h
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
loc_4f5ac0:
cmp byte ptr [esi + 0A9h], 1
jne short loc_4f5af5
cmp word ptr [esi + 0E0h], di
je short loc_4f5af5
xor edi, edi
loc_4f5ad4:
cmp di, 2
je short loc_4f5ae2
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
loc_4f5ae2:
inc edi
cmp di, 0Ch
jl short loc_4f5ad4
pop edi
mov byte ptr [esi + 0A9h], 6
pop esi
pop ebx
pop ecx
ret
loc_4f5af5:
xor edi, edi
loc_4f5af7:
push edi
mov ecx, esi
call near ptr _ZN21CAEVehicleAudioEntity24CancelVehicleEngineSoundEs
inc edi
cmp di, 0Ch
jl short loc_4f5af7
mov byte ptr [esi + 0A9h], bl
loc_4f5b0c:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
