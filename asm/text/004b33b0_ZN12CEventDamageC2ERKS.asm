.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CEventDamage4FromERKS_:near
extern _ZTV12CEventDamage:byte
extern _eh_handler_4b33b0:near
public _ZN12CEventDamageC2ERKS_
.text segment byte public use32 'CODE'
_ZN12CEventDamageC2ERKS_:
push -1
push offset _eh_handler_4b33b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
xor eax, eax
mov dword ptr [esp + 4], esi
mov dword ptr [esi + 4], eax
mov byte ptr [esi + 8], al
mov byte ptr [esi + 0Ch], 1
mov word ptr [esi + 0Eh], 0C8h
mov word ptr [esi + 010h], 0FFFFh
mov dword ptr [esi], offset _ZTV12CEventDamage
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], eax
mov byte ptr [esi + 040h], al
mov byte ptr [esi + 041h], al
mov byte ptr [esi + 042h], al
mov byte ptr [esi + 043h], al
mov eax, dword ptr [esp + 018h]
push eax
call near ptr _ZN12CEventDamage4FromERKS_
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h
.text ends
end
