.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _eh_handler_660cc0:near
extern aTasksignalatped:byte
extern g_ikChainMan:byte
extern sub_5e0480:near
extern sub_65e7f0:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public CTask_86FA8C__m24
public loc_660d6b
.text segment byte public use32 'CODE'
CTask_86FA8C__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_660cc0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
je near ptr loc_660d6b
call near ptr sub_65e7f0
test al, al
je short loc_660d6b
mov edi, dword ptr [esp + 018h]
mov ecx, edi
call near ptr sub_5e0480
mov eax, dword ptr [esi + 0Ch]
push 0
push 3
push 01F4h
push 03E19999Ah
push 1
push 0
push 5
push 01388h
push eax
push edi
push offset aTasksignalatped
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_660d6b
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_660d6b:
mov ecx, dword ptr [esp + 8]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
.text ends
end
