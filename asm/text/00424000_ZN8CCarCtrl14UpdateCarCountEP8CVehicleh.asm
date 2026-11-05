.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCarCtrl13NumParkedCarsE:byte
extern _ZN8CCarCtrl13NumRandomCarsE:byte
extern _ZN8CCarCtrl14NumMissionCarsE:byte
extern _ZN8CCarCtrl18NumLawEnforcerCarsE:byte
extern _ZN8CCarCtrl20NumPermanentVehiclesE:byte
public _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh
public loc_424026
public loc_424035
public loc_42403c
public loc_424054
public loc_42405b
public loc_424062
public loc_424069
public loc_424076
public loc_42408d
public loc_42409c
public loc_4240ab
public loc_4240ba
public loc_4240c8
public loc_4240cc
public loc_4240dc
.text segment byte public use32 'CODE'
_ZN8CCarCtrl14UpdateCarCountEP8CVehicleh:
mov al, byte ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
xor edx, edx
db 03Ah,0C2h ; cmp al, dl
movzx eax, byte ptr [ecx + 04A4h]
db 075h,054h ; jne 0x424069
dec eax
cmp eax, 3
db 0Fh,087h,0A9h,00h,00h,00h ; ja 0x4240c8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4240cc]
dd offset loc_4240cc
loc_424026:
test byte ptr [ecx + 0428h], 1
je short loc_424035
inc dword ptr ds:[_ZN8CCarCtrl18NumLawEnforcerCarsE]
loc_424035:
inc dword ptr ds:[_ZN8CCarCtrl13NumRandomCarsE]
ret
loc_42403c:
mov al, byte ptr [ecx + 0428h]
test al, 1
je short loc_424054
and al, 0FEh
mov byte ptr [ecx + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl18NumLawEnforcerCarsE]
loc_424054:
inc dword ptr ds:[_ZN8CCarCtrl14NumMissionCarsE]
ret
loc_42405b:
inc dword ptr ds:[_ZN8CCarCtrl13NumParkedCarsE]
ret
loc_424062:
inc dword ptr ds:[_ZN8CCarCtrl20NumPermanentVehiclesE]
ret
loc_424069:
dec eax
cmp eax, 3
db 077h,059h ; ja 0x4240c8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4240dc]
dd offset loc_4240dc
loc_424076:
test byte ptr [ecx + 0428h], 1
je short loc_42408d
dec dword ptr ds:[_ZN8CCarCtrl18NumLawEnforcerCarsE]
jns short loc_42408d
mov dword ptr ds:[_ZN8CCarCtrl18NumLawEnforcerCarsE], edx
loc_42408d:
dec dword ptr ds:[_ZN8CCarCtrl13NumRandomCarsE]
jns short loc_4240c8
mov dword ptr ds:[_ZN8CCarCtrl13NumRandomCarsE], edx
ret
loc_42409c:
dec dword ptr ds:[_ZN8CCarCtrl14NumMissionCarsE]
jns short loc_4240c8
mov dword ptr ds:[_ZN8CCarCtrl14NumMissionCarsE], edx
ret
loc_4240ab:
dec dword ptr ds:[_ZN8CCarCtrl13NumParkedCarsE]
jns short loc_4240c8
mov dword ptr ds:[_ZN8CCarCtrl13NumParkedCarsE], edx
ret
loc_4240ba:
dec dword ptr ds:[_ZN8CCarCtrl20NumPermanentVehiclesE]
jns short loc_4240c8
mov dword ptr ds:[_ZN8CCarCtrl20NumPermanentVehiclesE], edx
loc_4240c8:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4240cc:
dd offset loc_424026
dd offset loc_42403c
dd offset loc_42405b
dd offset loc_424062
loc_4240dc:
dd offset loc_424076
dd offset loc_42409c
dd offset loc_4240ab
dd offset loc_4240ba
nop
nop
nop
nop
.text ends
end
