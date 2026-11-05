.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV20CTaskComplexCarDrive:byte
extern _eh_handler_63c940:near
public _ZN20CTaskComplexCarDriveC2EP8CVehiclefii
public loc_63c99e
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCarDriveC2EP8CVehiclefii:
push -1
push offset _eh_handler_63c940
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov edi, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 010h], edi
mov edi, dword ptr [esp + 024h]
xor edx, edx
cmp ecx, edx
mov dword ptr [esi + 014h], edi
mov edi, dword ptr [esp + 028h]
lea eax, [esi + 0Ch]
mov dword ptr [esp + 014h], edx
mov dword ptr [esi], offset _ZTV20CTaskComplexCarDrive
mov dword ptr [eax], ecx
mov dword ptr [esi + 018h], edi
mov byte ptr [esi + 01Ch], 1
mov byte ptr [esi + 020h], dl
je short loc_63c99e
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63c99e:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
