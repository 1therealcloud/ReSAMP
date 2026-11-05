.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicle17AddVehicleUpgradeEi:near
public _ZN8CVehicle22SetupUpgradesAfterLoadEv
public loc_6e3410
public loc_6e3429
.text segment byte public use32 'CODE'
_ZN8CVehicle22SetupUpgradesAfterLoadEv:
push ebx
push esi
push edi
mov edi, ecx
lea esi, [edi + 043Ah]
mov ebx, 0Fh
loc_6e3410:
mov ax, word ptr [esi]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6e3429
movsx eax, ax
push eax
mov ecx, edi
mov word ptr [esi], 0FFFFh
call near ptr _ZN8CVehicle17AddVehicleUpgradeEi
loc_6e3429:
add esi, 2
dec ebx
jne short loc_6e3410
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
