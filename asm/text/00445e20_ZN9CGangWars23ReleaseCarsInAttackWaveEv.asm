.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN8CVehicle19SetVehicleCreatedByEi:near
public _ZN9CGangWars23ReleaseCarsInAttackWaveEv
public loc_445e38
public loc_445e69
public loc_445e6e
.text segment byte public use32 'CODE'
_ZN9CGangWars23ReleaseCarsInAttackWaveEv:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_445e6e
push edi
mov edi, esi
imul edi, edi, 0A18h
loc_445e38:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub edi, 0A18h
test cl, cl
js short loc_445e69
mov ecx, dword ptr [ebx]
add ecx, edi
je short loc_445e69
mov al, byte ptr [ecx + 042Dh]
test al, 8
je short loc_445e69
and al, 0F7h
push 1
mov byte ptr [ecx + 042Dh], al
call near ptr _ZN8CVehicle19SetVehicleCreatedByEi
loc_445e69:
test esi, esi
jne short loc_445e38
pop edi
loc_445e6e:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
