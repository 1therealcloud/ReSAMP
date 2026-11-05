.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern _ZTV21CTaskComplexWanderCop:byte
extern unk_86fcb0:byte
public _ZN18CTaskComplexWanderC2Eih
.text segment byte public use32 'CODE'
_ZN18CTaskComplexWanderC2Eih:
mov eax, dword ptr ds:[unk_86fcb0]
mov edx, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
mov ecx, dword ptr [esp + 010h]
push 1
push ecx
push edx
mov ecx, esi
call near ptr _ZN18CTaskComplexWanderC2Eihbf
xor eax, eax
mov dword ptr [esi + 028h], eax
mov dword ptr [esi], offset _ZTV21CTaskComplexWanderCop
mov dword ptr [esi + 02Ch], eax
mov dword ptr [esi + 030h], eax
mov byte ptr [esi + 034h], al
mov byte ptr [esi + 035h], al
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], eax
mov dword ptr [esi + 048h], eax
mov byte ptr [esi + 04Ch], al
mov byte ptr [esi + 04Dh], al
mov eax, esi
pop esi
ret 8
db 090h,090h
.text ends
end
