.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV20CTaskComplexCopInCar:byte
extern _eh_handler_68c7f0:near
public _ZN20CTaskComplexCopInCarC2EP8CVehicleP4CPedS3_b
public loc_68c873
public loc_68c880
public loc_68c890
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCopInCarC2EP8CVehicleP4CPedS3_b:
push -1
push offset _eh_handler_68c7f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 010h], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 0Ch], eax
xor ebx, ebx
mov dword ptr [esi + 010h], ecx
mov cl, byte ptr [esp + 030h]
mov dword ptr [esi], offset _ZTV20CTaskComplexCopInCar
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi + 01Ch], ebx
mov byte ptr [esi + 020h], bl
mov byte ptr [esi + 021h], bl
lea edi, [esi + 0Ch]
lea ebp, [esi + 010h]
mov dword ptr [esi + 024h], ebx
mov dword ptr [esi + 028h], ebx
mov byte ptr [esi + 02Ch], bl
mov byte ptr [esi + 02Dh], bl
mov al, byte ptr [esi + 030h]
and al, 0FEh
and cl, 1
or al, cl
mov ecx, dword ptr [edi]
or al, 4
cmp ecx, ebx
mov dword ptr [esp + 01Ch], ebx
mov byte ptr [esi + 030h], al
je short loc_68c873
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_68c873:
mov ecx, dword ptr [ebp]
cmp ecx, ebx
je short loc_68c880
push ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_68c880:
mov ecx, dword ptr [esi + 014h]
cmp ecx, ebx
lea eax, [esi + 014h]
je short loc_68c890
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_68c890:
mov ecx, dword ptr [esp + 014h]
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
