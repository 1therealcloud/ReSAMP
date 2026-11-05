.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
public dummy_62FD00
public loc_62fd17
.text segment byte public use32 'CODE'
dummy_62FD00:
push esi
mov esi, dword ptr [esp + 8]
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 010h
jne short loc_62fd17
push esi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_62fd17:
xor al, al
mov byte ptr [esi + 03D0h], al
mov byte ptr [esi + 03BAh], al
mov byte ptr [esi + 03BBh], 6
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 07D0h
mov dword ptr [esi + 03BCh], ecx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
