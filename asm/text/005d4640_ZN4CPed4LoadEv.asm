.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CPedSaveStructure7ExtractEP4CPed:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN7CWeaponC2Ev:near
extern _ZN7CWeaponD2Ev:near
extern __vector_constructor:near
extern __vector_destructor:near
extern _eh_handler_5d4640:near
public _ZN4CPed4LoadEv
.text segment byte public use32 'CODE'
_ZN4CPed4LoadEv:
push -1
push offset _eh_handler_5d4640
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0190h
push esi
push offset _ZN7CWeaponD2Ev
push offset _ZN7CWeaponC2Ev
push 0Dh
push 01Ch
lea eax, [esp + 02Ch]
push eax
mov esi, ecx
call near ptr __vector_constructor
lea ecx, [esp + 4]
push 4
push ecx
mov dword ptr [esp + 01A4h], 0
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea edx, [esp + 010h]
push 018Ch
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
push esi
lea ecx, [esp + 0Ch]
call near ptr _ZN17CPedSaveStructure7ExtractEP4CPed
push offset _ZN7CWeaponD2Ev
push 0Dh
push 01Ch
lea eax, [esp + 028h]
push eax
mov dword ptr [esp + 01ACh], 0FFFFFFFFh
call near ptr __vector_destructor
mov ecx, dword ptr [esp + 0194h]
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 019Ch
ret
db 090h
.text ends
end
