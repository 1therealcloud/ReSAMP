.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CPedClothesDescC2Ev:near
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN4CPed4SaveEv:near
public _ZN10CPlayerPed4SaveEv
.text segment byte public use32 'CODE'
_ZN10CPlayerPed4SaveEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 08Ch
push ebx
push esi
mov ebx, ecx
push edi
lea ecx, [esp + 018h]
mov dword ptr [esp + 0Ch], 084h
call near ptr _ZN15CPedClothesDescC2Ev
mov eax, dword ptr [ebx + 0480h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 010h], edx
mov ecx, dword ptr [eax]
mov dl, byte ptr [ecx + 02Ch]
mov byte ptr [esp + 014h], dl
mov esi, dword ptr [eax + 4]
mov ecx, 01Eh
lea edi, [esp + 018h]
rep movsd
mov al, byte ptr [eax + 020h]
mov ecx, ebx
mov byte ptr [esp + 090h], al
call near ptr _ZN4CPed4SaveEv
lea ecx, [esp + 0Ch]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea edx, [esp + 018h]
push 084h
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 010h
pop edi
pop esi
mov al, 1
pop ebx
mov esp, ebp
pop ebp
ret
db 090h
.text ends
end
