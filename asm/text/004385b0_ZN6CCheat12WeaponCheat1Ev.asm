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
public _ZN6CCheat12WeaponCheat1Ev
public loc_438825
.text segment byte public use32 'CODE'
_ZN6CCheat12WeaponCheat1Ev:
push 2
push 014Bh
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0150h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0158h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 015Ah
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 015Dh
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0160h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0163h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0165h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 040h
push 2
push 0167h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 016Dh
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 014h
push 1
push 1
push 1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 1
push 5
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0Ah
push 012h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 064h
push 016h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 032h
push 019h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 096h
push 01Ch
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 078h
push 01Eh
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 019h
push 021h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0C8h
push 023h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0C8h
push 029h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_438825
push 1
push 1
push 1
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 1
push 5
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0Ah
push 012h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 064h
push 016h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 032h
push 019h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 096h
push 01Ch
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 078h
push 01Eh
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 019h
push 021h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0C8h
push 023h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 0C8h
push 029h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
loc_438825:
push 014Bh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0160h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0150h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0158h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 015Dh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0163h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0165h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0167h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 016Dh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
