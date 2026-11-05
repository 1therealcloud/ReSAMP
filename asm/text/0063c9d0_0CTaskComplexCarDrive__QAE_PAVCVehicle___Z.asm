.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZTV20CTaskComplexCarDrive:byte
extern _eh_handler_63c9d0:near
public ??0CTaskComplexCarDrive@@QAE@PAVCVehicle@@@Z
public loc_63ca25
.text segment byte public use32 'CODE'
??0CTaskComplexCarDrive@@QAE@PAVCVehicle@@@Z:
push -1
push offset _eh_handler_63c9d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 018h]
xor edx, edx
cmp ecx, edx
lea eax, [esi + 0Ch]
mov dword ptr [esp + 010h], edx
mov dword ptr [esi], offset _ZTV20CTaskComplexCarDrive
mov dword ptr [eax], ecx
mov dword ptr [esi + 010h], edx
mov dword ptr [esi + 014h], 0FFFFFFFFh
mov dword ptr [esi + 018h], edx
mov byte ptr [esi + 01Ch], 1
mov byte ptr [esi + 020h], dl
je short loc_63ca25
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63ca25:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
