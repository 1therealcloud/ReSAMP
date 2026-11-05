.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStoredCar10RestoreCarEv:near
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN5CBike19PlaceOnRoadProperlyEv:near
extern _ZN6CWorld3AddEP7CEntity:near
public _ZN7CGarage34RestoreCarsForThisImpoundingGarageEP10CStoredCar
public loc_4485d2
public loc_448611
public loc_44861d
public loc_448622
public loc_448630
public loc_448644
.text segment byte public use32 'CODE'
_ZN7CGarage34RestoreCarsForThisImpoundingGarageEP10CStoredCar:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
add ebx, 012h
push edi
mov edi, ebx
mov ebp, 3
loc_4485d2:
cmp word ptr [edi], 0
je short loc_448622
lea ecx, [edi - 012h]
call near ptr _ZN10CStoredCar10RestoreCarEv
mov esi, eax
test esi, esi
je short loc_448622
mov cl, byte ptr [esi + 042Dh]
or cl, 020h
push esi
mov byte ptr [esi + 042Dh], cl
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esi + 0594h]
add esp, 4
test eax, eax
jne short loc_448611
mov ecx, esi
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
jmp short loc_44861d
loc_448611:
cmp eax, 9
jne short loc_44861d
mov ecx, esi
call near ptr _ZN5CBike19PlaceOnRoadProperlyEv
loc_44861d:
mov word ptr [edi], 0
loc_448622:
add edi, 040h
dec ebp
jne short loc_4485d2
pop edi
pop esi
pop ebp
mov ecx, ebx
xor eax, eax
pop ebx
loc_448630:
cmp word ptr [ecx], 0
jne short loc_448644
inc eax
add ecx, 040h
cmp eax, 3
jl short loc_448630
mov al, 1
ret 4
loc_448644:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
