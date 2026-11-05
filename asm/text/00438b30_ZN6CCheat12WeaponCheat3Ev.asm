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
public _ZN6CCheat12WeaponCheat3Ev
public loc_438cfd
.text segment byte public use32 'CODE'
_ZN6CCheat12WeaponCheat3Ev:
push 2
push 0155h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 015Bh
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 015Fh
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0161h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0164h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0168h
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 016Bh
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 016Ch
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 040h
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 4
push 1
push 0
push 9
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 5
push 027h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 028h
push 017h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 01Eh
push 01Bh
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 064h
push 01Dh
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
push 0C8h
push 024h
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_438cfd
push 1
push 0
push 9
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 5
push 027h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 028h
push 017h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 01Eh
push 01Bh
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 1
push 064h
push 01Dh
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
push 0C8h
push 024h
push 1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
loc_438cfd:
push 0155h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 015Bh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 015Fh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0161h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0164h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 0168h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 016Bh
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
push 016Ch
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
