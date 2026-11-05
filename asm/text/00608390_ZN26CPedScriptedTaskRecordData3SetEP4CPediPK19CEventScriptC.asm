.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN26CPedScriptedTaskRecordData3SetEP4CPediPK19CEventScriptCommand
public loc_6083a7
.text segment byte public use32 'CODE'
_ZN26CPedScriptedTaskRecordData3SetEP4CPediPK19CEventScriptCommand:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
push edi
lea edi, [esi + 0Ch]
xor ebx, ebx
cmp ecx, ebx
je short loc_6083a7
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6083a7:
mov ecx, dword ptr [esp + 010h]
push edi
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 010h], 3
mov dword ptr [esi], 0FFFFFFFFh
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
pop edi
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
pop esi
pop ebx
ret 0Ch
db 090h
.text ends
end
