.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStoredCar10RestoreCarEv:near
extern _ZN6CWorld3AddEP7CEntity:near
public _ZN7CGarage25RestoreCarsForThisHideOutEP10CStoredCar
public loc_448561
public loc_448590
public loc_44859f
public loc_4485b3
.text segment byte public use32 'CODE'
_ZN7CGarage25RestoreCarsForThisHideOutEP10CStoredCar:
push ebp
mov ebp, dword ptr [esp + 8]
push esi
add ebp, 012h
push edi
mov esi, ebp
mov edi, 4
loc_448561:
cmp word ptr [esi], 0
je short loc_448590
lea ecx, [esi - 012h]
call near ptr _ZN10CStoredCar10RestoreCarEv
test eax, eax
je short loc_448590
mov dl, byte ptr [eax + 042Dh]
and dl, 0DFh
push eax
mov byte ptr [eax + 042Dh], dl
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
mov word ptr [esi], 0
loc_448590:
add esi, 040h
dec edi
jne short loc_448561
pop edi
pop esi
mov ecx, ebp
xor eax, eax
pop ebp
lea ecx, [ecx]
loc_44859f:
cmp word ptr [ecx], 0
jne short loc_4485b3
inc eax
add ecx, 040h
cmp eax, 4
jl short loc_44859f
mov al, 1
ret 4
loc_4485b3:
xor al, al
ret 4
add dl, byte ptr [eax - 06F6F6F70h]
nop
nop
.text ends
end
