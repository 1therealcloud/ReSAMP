.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV23CTaskSimpleCarSetPedOut:byte
extern _eh_handler_6478b0:near
public _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
public loc_647911
.text segment byte public use32 'CODE'
_ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:
push -1
push offset _eh_handler_6478b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 01Ch]
xor eax, eax
cmp edi, eax
mov dword ptr [esi + 0Ch], ecx
mov cl, byte ptr [esp + 024h]
lea edx, [esi + 8]
mov dword ptr [esp + 014h], eax
mov dword ptr [esi], offset _ZTV23CTaskSimpleCarSetPedOut
mov dword ptr [edx], edi
mov byte ptr [esi + 010h], cl
mov byte ptr [esi + 011h], al
mov byte ptr [esi + 012h], al
mov byte ptr [esi + 013h], al
mov byte ptr [esi + 014h], al
mov byte ptr [esi + 015h], al
je short loc_647911
push edx
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_647911:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
