.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobileC2Eihh:near
extern _ZN13CMonsterTruck20SetupSuspensionLinesEv:near
extern _ZTV13CMonsterTruck:byte
extern _eh_handler_6c8d60:near
public _ZN13CMonsterTruckC2Eih
.text segment byte public use32 'CODE'
_ZN13CMonsterTruckC2Eih:
push -1
push offset _eh_handler_6c8d60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 018h]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
push 0
push eax
push ecx
mov ecx, esi
mov dword ptr [esp + 010h], esi
call near ptr _ZN11CAutomobileC2Eihh
mov dword ptr [esi], offset _ZTV13CMonsterTruck
mov edx, 03F800000h
mov dword ptr [esi + 0988h], edx
mov dword ptr [esi + 098Ch], edx
mov dword ptr [esi + 0990h], edx
mov ecx, esi
mov dword ptr [esp + 010h], 0
mov dword ptr [esi + 0994h], edx
call near ptr _ZN13CMonsterTruck20SetupSuspensionLinesEv
mov al, byte ptr [esi + 0868h]
mov ecx, dword ptr [esp + 8]
or al, 080h
mov byte ptr [esi + 0868h], al
mov dword ptr [esi + 0594h], 1
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h
.text ends
end
