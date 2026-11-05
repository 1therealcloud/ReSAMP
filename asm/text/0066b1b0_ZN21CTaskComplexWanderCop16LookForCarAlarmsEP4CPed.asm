.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPlayerPed20SetWantedLevelNoDropEi:near
extern unk_86fcec:byte
public _ZN21CTaskComplexWanderCop16LookForCarAlarmsEP4CPed
public loc_66b220
public loc_66b238
public loc_66b23b
public loc_66b28a
.text segment byte public use32 'CODE'
_ZN21CTaskComplexWanderCop16LookForCarAlarmsEP4CPed:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_66b28a
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0590h]
add esp, 8
test ecx, ecx
jne near ptr loc_66b28a
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov cx, word ptr [eax + 045Ch]
add esp, 8
test cx, cx
je near ptr loc_66b28a
db 066h,081h,0F9h,0FFh,0FFh ; cmp cx, 0xffff
je near ptr loc_66b28a
mov al, byte ptr [eax + 036h]
and al, 0F8h
cmp al, 028h
je short loc_66b28a
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_66b220
lea esi, [ecx + 4]
loc_66b220:
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_66b238
lea eax, [ecx + 030h]
jmp short loc_66b23b
loc_66b238:
add eax, 4
loc_66b23b:
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
pop esi
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_86fcec]
fmul dword ptr ds:[unk_86fcec]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_66b28a
push 1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed20SetWantedLevelNoDropEi
loc_66b28a:
ret 4
db 090h,090h,090h
.text ends
end
