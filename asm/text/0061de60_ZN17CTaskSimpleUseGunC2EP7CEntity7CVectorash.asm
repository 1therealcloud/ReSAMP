.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV17CTaskSimpleUseGun:byte
extern _eh_handler_61de60:near
public _ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash
public loc_61dec9
.text segment byte public use32 'CODE'
_ZN17CTaskSimpleUseGunC2EP7CEntity7CVectorash:
push -1
push offset _eh_handler_61de60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 01Ch]
xor ebx, ebx
cmp ecx, ebx
mov byte ptr [esi + 0Fh], al
mov dword ptr [esi], offset _ZTV17CTaskSimpleUseGun
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], 1
mov byte ptr [esi + 0Ah], bl
mov byte ptr [esi + 0Bh], bl
mov byte ptr [esi + 0Ch], bl
mov byte ptr [esi + 0Dh], bl
mov byte ptr [esi + 0Eh], bl
mov byte ptr [esi + 010h], 0FFh
lea eax, [esi + 01Ch]
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [eax], ecx
je short loc_61dec9
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_61dec9:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
lea ecx, [esi + 020h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
mov ax, word ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
mov cl, byte ptr [esp + 034h]
mov word ptr [esi + 034h], ax
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 030h], ebx
mov word ptr [esi + 036h], bx
mov byte ptr [esi + 039h], bl
mov byte ptr [esi + 03Ah], bl
mov byte ptr [esi + 03Bh], cl
mov ecx, dword ptr [esp + 0Ch]
mov byte ptr [esi + 038h], 0FFh
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
