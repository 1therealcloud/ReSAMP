.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern fVehicleLODDistance:byte
extern sub_4b2850:near
public _sub_4B5360
public loc_4b5395
public loc_4b5398
public loc_4b53af
public loc_4b53b6
.text segment byte public use32 'CODE'
_sub_4B5360:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4b53af
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4b53af
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 028h]
test eax, eax
je short loc_4b53af
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4b5395
add eax, 030h
jmp short loc_4b5398
loc_4b5395:
lea eax, [esi + 4]
loc_4b5398:
push eax
push 0
mov ecx, edi
call near ptr sub_4b2850
fcomp dword ptr ds:[fVehicleLODDistance]
fnstsw ax
test ah, 5
jp short loc_4b53b6
loc_4b53af:
pop edi
xor al, al
pop esi
ret 4
loc_4b53b6:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h
.text ends
end
