.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
public _ZN14CPlayerPedData15SetInitialStateEv
.text segment byte public use32 'CODE'
_ZN14CPlayerPedData15SetInitialStateEv:
sub esp, 0Ch
push ebx
xor ebx, ebx
push esi
mov esi, ecx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov ecx, ebx
lea eax, [esi + 074h]
mov dword ptr [eax], ecx
mov edx, ebx
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esi + 034h]
and edx, 0FFFFF7B0h
or edx, 01010h
push 7
mov dword ptr [esi + 014h], ebx
mov byte ptr [esi + 020h], bl
mov dword ptr [esi + 024h], ebx
mov byte ptr [esi + 021h], bl
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 03Ch], ebx
mov byte ptr [esi + 040h], bl
mov byte ptr [esi + 041h], bl
mov byte ptr [esi + 042h], bl
mov byte ptr [esi + 043h], 063h
mov dword ptr [esi + 050h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 064h], ebx
mov dword ptr [esi + 068h], ebx
mov dword ptr [esi + 06Ch], ebx
mov dword ptr [esi + 070h], ebx
mov dword ptr [esp + 0Ch], ebx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [eax + 8], ecx
mov dword ptr [esi + 080h], ebx
mov byte ptr [esi + 084h], bl
mov byte ptr [esi + 085h], bl
mov byte ptr [esi + 086h], bl
mov word ptr [esi + 088h], bx
mov word ptr [esi + 08Ah], bx
mov dword ptr [esi + 034h], edx
mov byte ptr [esi + 08Dh], 1
mov byte ptr [esi + 08Ch], bl
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fstp dword ptr [esi + 018h]
push 8
mov dword ptr [esi + 01Ch], ebx
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fstp dword ptr [esi + 044h]
mov eax, dword ptr [esi + 034h]
add esp, 8
and eax, 0FFFFFF7Fh
mov dword ptr [esi + 094h], ebx
mov dword ptr [esi + 098h], ebx
mov dword ptr [esi + 0A4h], ebx
mov dword ptr [esi + 0A8h], ebx
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 0A0h], 080000000h
mov dword ptr [esi + 09Ch], 0FFFFFFFFh
pop esi
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
