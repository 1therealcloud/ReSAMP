.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexGoToCarDoorAndStandStill:byte
extern _eh_handler_645780:near
public CTaskComplexGoToCarDoorAndStandStill__ctor
public loc_645816
.text segment byte public use32 'CODE'
CTaskComplexGoToCarDoorAndStandStill__ctor:
push -1
push offset _eh_handler_645780
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 010h], ecx
mov cl, byte ptr [esp + 020h]
mov byte ptr [esi + 014h], cl
mov ecx, dword ptr [esp + 028h]
lea edx, [esi + 0Ch]
mov dword ptr [esi + 018h], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esp + 030h]
xor eax, eax
mov dword ptr [esi + 020h], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esi + 024h], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi], offset __vt__CTaskComplexGoToCarDoorAndStandStill
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], ecx
mov ecx, dword ptr [edx]
cmp ecx, eax
mov dword ptr [esp + 010h], eax
mov byte ptr [esi + 048h], al
mov byte ptr [esi + 049h], al
mov dword ptr [esi + 04Ch], eax
je short loc_645816
push edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_645816:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 020h
db 090h,090h,090h,090h,090h,090h
.text ends
end
