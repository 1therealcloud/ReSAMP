.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CPedClothesDescC2Ev:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN4CPed4LoadEv:near
public _ZN10CPlayerPed4LoadEv
.text segment byte public use32 'CODE'
_ZN10CPlayerPed4LoadEv:
sub esp, 088h
push esi
mov esi, ecx
push edi
lea ecx, [esp + 014h]
call near ptr _ZN15CPedClothesDescC2Ev
mov ecx, esi
call near ptr _ZN4CPed4LoadEv
lea eax, [esp + 8]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 014h]
push 084h
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esi + 0480h]
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [edx], ecx
movzx edx, byte ptr [esp + 020h]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 02Ch], edx
mov edi, dword ptr [eax + 4]
mov ecx, 01Eh
lea esi, [esp + 024h]
rep movsd
mov dl, byte ptr [esp + 09Ch]
add esp, 010h
pop edi
mov byte ptr [eax + 020h], dl
mov al, 1
pop esi
add esp, 088h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
