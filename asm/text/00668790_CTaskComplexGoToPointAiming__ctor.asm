.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexGoToPointAiming:byte
extern _eh_handler_668790:near
extern sub_509760:near
public CTaskComplexGoToPointAiming__ctor
public loc_6687f3
public loc_668824
public loc_66884a
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAiming__ctor:
push -1
push offset _eh_handler_668790
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edi, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 028h]
test ecx, ecx
lea edx, [esi + 014h]
mov dword ptr [edx], edi
mov edi, dword ptr [esp + 030h]
mov dword ptr [edx + 4], edi
mov edi, dword ptr [esp + 034h]
mov dword ptr [esi + 0Ch], eax
lea eax, [esi + 010h]
mov dword ptr [esp + 018h], 0
mov dword ptr [esi], offset __vt__CTaskComplexGoToPointAiming
mov dword ptr [eax], ecx
mov dword ptr [edx + 8], edi
je short loc_6687f3
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6687f3:
mov ebx, dword ptr [esp + 024h]
lea edi, [esi + 020h]
push ebx
push edi
call near ptr sub_509760
add esp, 8
test al, al
jne short loc_668824
fld dword ptr [esi + 02Ch]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 044h
jp short loc_668824
fld dword ptr [esi + 030h]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 044h
jnp short loc_66884a
loc_668824:
mov eax, dword ptr [ebx]
mov dword ptr [edi], eax
mov ecx, dword ptr [ebx + 4]
mov eax, dword ptr [esp + 038h]
mov dword ptr [edi + 4], ecx
mov edx, dword ptr [ebx + 8]
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [esi + 02Ch], eax
mov al, byte ptr [esi + 034h]
or al, 1
mov dword ptr [edi + 8], edx
mov dword ptr [esi + 030h], ecx
mov byte ptr [esi + 034h], al
loc_66884a:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 020h
.text ends
end
