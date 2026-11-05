.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
public _ZN6CCheat12WeaponCheat2Ev
public loc_438ad1
.text segment byte public use32 'CODE'
_ZN6CCheat12WeaponCheat2Ev:
push 2
push 014Fh
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0156h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 015Ch
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 015Eh
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0174h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0164h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0166h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0169h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 040h
push 2
push 016Eh
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 0Ch
push 1
push 0
push 4
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0Ah
push 010h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 028h
push 018h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 028h
push 01Ah
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 096h
push 020h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 096h
push 01Fh
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 015h
push 022h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 01F4h
push 025h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0C8h
push 02Ah
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_438ad1
push 1
push 0
push 4
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0Ah
push 010h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 028h
push 018h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 028h
push 01Ah
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 096h
push 020h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 096h
push 01Fh
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 015h
push 022h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 01F4h
push 025h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0C8h
push 02Ah
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
loc_438ad1:
push 014Fh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0156h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 015Ch
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 015Eh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0174h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0164h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0166h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0169h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 016Eh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 024h
ret
db 090h
.text ends
end
