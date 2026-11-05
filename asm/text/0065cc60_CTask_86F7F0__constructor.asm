.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CTaskComplexFleeAnyMeans:byte
extern _eh_handler_65cc60:near
public CTask_86F7F0__constructor
public loc_65ccdf
.text segment byte public use32 'CODE'
CTask_86F7F0__constructor:
push -1
push offset _eh_handler_65cc60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 020h]
push esi
push eax
mov eax, dword ptr [esp + 024h]
mov esi, ecx
mov ecx, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push 0
push ecx
mov ecx, esi
mov dword ptr [esp + 01Ch], esi
call near ptr CTaskComplexSmartFleeEntity__ctor
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 02Ch]
mov dl, byte ptr [esp + 01Ch]
mov dword ptr [esi + 044h], eax
lea eax, [esi + 0Ch]
mov dword ptr [esi + 048h], ecx
mov ecx, dword ptr [eax]
test ecx, ecx
mov byte ptr [esi + 040h], dl
mov edx, dword ptr [esp + 030h]
mov dword ptr [esp + 010h], 0
mov dword ptr [esi], offset __vt__CTaskComplexFleeAnyMeans
mov dword ptr [esi + 04Ch], edx
mov dword ptr [esi + 050h], 0
je short loc_65ccdf
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65ccdf:
mov ecx, dword ptr [esp + 8]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 024h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
