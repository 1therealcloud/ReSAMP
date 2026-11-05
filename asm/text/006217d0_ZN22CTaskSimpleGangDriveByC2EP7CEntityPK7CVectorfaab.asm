.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV22CTaskSimpleGangDriveBy:byte
extern _eh_handler_6217d0:near
public _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab
public loc_621877
public loc_621890
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab:
push -1
push offset _eh_handler_6217d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 030h]
mov cl, byte ptr [esp + 02Ch]
mov dl, byte ptr [esp + 028h]
xor ebx, ebx
mov byte ptr [esi + 0Ah], al
mov eax, dword ptr [esp + 024h]
mov byte ptr [esi + 012h], cl
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 034h], ecx
lea eax, [esi + 034h]
or ecx, 0FFFFFFFFh
mov byte ptr [esi + 013h], dl
mov dword ptr [esi], offset _ZTV22CTaskSimpleGangDriveBy
mov byte ptr [esi + 8], bl
mov byte ptr [esi + 9], bl
mov byte ptr [esi + 0Bh], bl
mov byte ptr [esi + 0Ch], bl
mov byte ptr [esi + 0Dh], bl
mov byte ptr [esi + 0Eh], bl
mov dword ptr [esi + 038h], ebx
mov dword ptr [esi + 03Ch], ebx
mov dword ptr [esi + 040h], ebx
mov byte ptr [esi + 011h], cl
mov byte ptr [esi + 014h], cl
mov word ptr [esi + 016h], cx
mov ecx, dword ptr [eax]
cmp ecx, ebx
mov dl, 1
mov dword ptr [esp + 014h], ebx
mov byte ptr [esi + 010h], bl
mov byte ptr [esi + 0Fh], dl
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi + 01Ch], dl
mov dword ptr [esi + 02Ch], ebx
mov dword ptr [esi + 024h], 0BFh
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 030h], ebx
je short loc_621877
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_621877:
mov eax, dword ptr [esp + 020h]
cmp eax, ebx
je short loc_621890
mov edx, dword ptr [eax]
mov dword ptr [esi + 038h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 03Ch], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esi + 040h], edx
loc_621890:
mov ecx, dword ptr [esp + 0Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
