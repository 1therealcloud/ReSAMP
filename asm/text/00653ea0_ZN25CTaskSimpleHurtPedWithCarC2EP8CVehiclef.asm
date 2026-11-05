.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV25CTaskSimpleHurtPedWithCar:byte
extern _eh_handler_653ea0:near
public _ZN25CTaskSimpleHurtPedWithCarC2EP8CVehiclef
public loc_653eec
.text segment byte public use32 'CODE'
_ZN25CTaskSimpleHurtPedWithCarC2EP8CVehiclef:
push -1
push offset _eh_handler_653ea0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 020h]
xor edx, edx
cmp ecx, edx
lea eax, [esi + 8]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset _ZTV25CTaskSimpleHurtPedWithCar
mov dword ptr [eax], ecx
mov dword ptr [esi + 0Ch], edi
mov byte ptr [esi + 010h], dl
je short loc_653eec
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_653eec:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
