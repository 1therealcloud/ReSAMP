.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV20CTaskComplexEnterCar:byte
extern _eh_handler_63a220:near
public CTaskComplexEnterCar__CTaskComplexEnterCar
public loc_63a2c4
.text segment byte public use32 'CODE'
CTaskComplexEnterCar__CTaskComplexEnterCar:
push -1
push offset _eh_handler_63a220
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN12CTaskComplexC2Ev
mov cl, byte ptr [esp + 030h]
mov dl, byte ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 020h]
and cl, 1
and dl, 1
shl cl, 1
or cl, dl
mov dl, byte ptr [esp + 028h]
and dl, 1
shl cl, 1
or cl, dl
mov dl, byte ptr [esi + 010h]
xor eax, eax
and dl, 0F0h
shl cl, 1
or cl, dl
mov dl, byte ptr [esp + 024h]
and dl, 1
or cl, dl
cmp ebp, eax
lea edi, [esi + 0Ch]
mov dword ptr [esp + 018h], eax
mov dword ptr [esi], offset _ZTV20CTaskComplexEnterCar
mov dword ptr [edi], ebp
mov byte ptr [esi + 010h], cl
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], 6
mov byte ptr [esi + 028h], al
mov byte ptr [esi + 029h], al
mov dword ptr [esi + 038h], eax
mov byte ptr [esi + 03Ch], al
mov dword ptr [esi + 040h], eax
mov byte ptr [esi + 044h], al
mov dword ptr [esi + 048h], 0BF800000h
je short loc_63a2c4
push edi
mov ecx, ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63a2c4:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 010h
ret 014h
db 090h,090h,090h,090h,090h,090h
.text ends
end
