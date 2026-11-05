.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV18CTaskComplexWander:byte
public _ZN18CTaskComplexWanderC2Eihbf
.text segment byte public use32 'CODE'
_ZN18CTaskComplexWanderC2Eihbf:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [esp + 0Ch]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 010h], cl
mov cl, byte ptr [esp + 010h]
mov eax, 0FFFFh
mov dword ptr [esi], offset _ZTV18CTaskComplexWander
mov dword ptr [esi + 014h], edx
mov word ptr [esi + 018h], ax
mov word ptr [esi + 01Ch], ax
mov al, byte ptr [esi + 024h]
and al, 0F0h
and cl, 1
or al, cl
mov byte ptr [esi + 024h], al
mov dword ptr [esi + 020h], 0
mov eax, esi
pop esi
ret 010h
db 090h,090h
.text ends
end
