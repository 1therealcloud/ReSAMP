.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
extern __ftol2:near
public ?controlVehicle@CTaskComplexCarDriveMission@@UAEX@Z
public loc_63cdd0
public loc_63cded
.text segment byte public use32 'CODE'
?controlVehicle@CTaskComplexCarDriveMission@@UAEX@Z:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [eax + 03B9h]
mov byte ptr [esi + 01Dh], cl
mov dl, byte ptr [eax + 03BAh]
mov byte ptr [esi + 01Eh], dl
mov cl, byte ptr [eax + 03D0h]
push eax
mov byte ptr [esi + 01Fh], cl
mov byte ptr [esi + 020h], 1
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov eax, dword ptr [esi + 0Ch]
mov dl, byte ptr [eax + 036h]
and dl, 7
or dl, 018h
mov byte ptr [eax + 036h], dl
mov eax, dword ptr [esi + 0Ch]
mov cl, byte ptr [esi + 028h]
mov byte ptr [eax + 03BAh], cl
fld dword ptr [esi + 010h]
add esp, 4
call near ptr __ftol2
mov edx, dword ptr [esi + 0Ch]
mov byte ptr [edx + 03D0h], al
mov eax, dword ptr [esi + 0Ch]
movzx ecx, byte ptr [eax + 03D0h]
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fstp dword ptr [eax + 03C8h]
mov edx, dword ptr [esi + 0Ch]
mov al, byte ptr [esi + 018h]
mov byte ptr [edx + 03B9h], al
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 024h]
mov dword ptr [ecx + 041Ch], edx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [eax + 03ACh], ecx
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_63cdd0
mov edx, dword ptr [esi + 0Ch]
add edx, 041Ch
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63cdd0:
mov esi, dword ptr [esi + 0Ch]
test byte ptr [esi + 042Dh], 2
mov al, byte ptr [esi + 0428h]
jne short loc_63cded
or al, 010h
mov byte ptr [esi + 0428h], al
pop esi
pop ecx
ret
loc_63cded:
and al, 0EFh
mov byte ptr [esi + 0428h], al
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
