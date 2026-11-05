.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexEvasiveDiveAndGetUp@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _eh_handler_6536b0:near
public ??0CTaskComplexEvasiveDiveAndGetUp@@QAE@PAVCEntity@@HPAURwV3D@@_N@Z
public loc_65371a
.text segment byte public use32 'CODE'
??0CTaskComplexEvasiveDiveAndGetUp@@QAE@PAVCEntity@@HPAURwV3D@@_N@Z:
push -1
push offset _eh_handler_6536b0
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
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
mov edx, dword ptr [esp + 024h]
mov edi, dword ptr [esp + 028h]
mov dword ptr [esi + 010h], edx
mov dword ptr [esi], offset ??_7CTaskComplexEvasiveDiveAndGetUp@@6B@
lea eax, [esi + 0Ch]
mov dword ptr [eax], ecx
mov ebx, dword ptr [edi]
lea edx, [esi + 014h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ebx
mov edi, dword ptr [edi + 8]
mov dword ptr [edx + 8], edi
mov dl, byte ptr [esp + 02Ch]
mov dword ptr [esp + 018h], 0
mov byte ptr [esi + 020h], dl
je short loc_65371a
push eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_65371a:
mov ecx, dword ptr [esp + 010h]
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 010h
.text ends
end
