.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable20AllocateStaticMatrixEv:near
extern _ZN7CEntityC2Ev:near
extern _ZN7CMatrix8SetUnityEv:near
extern _ZTV9CPhysical:byte
extern _eh_handler_542260:near
public _ZN9CPhysicalC2Ev
.text segment byte public use32 'CODE'
_ZN9CPhysicalC2Ev:
push -1
push offset _eh_handler_542260
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN7CEntityC2Ev
xor ebx, ebx
mov dword ptr [esi], offset _ZTV9CPhysical
mov dword ptr [esp + 024h], ebx
mov dword ptr [esi + 0B0h], ebx
mov ecx, esi
mov byte ptr [esp + 024h], 1
call near ptr _ZN10CPlaceable20AllocateStaticMatrixEv
mov ecx, dword ptr [esi + 014h]
call near ptr _ZN7CMatrix8SetUnityEv
mov ecx, ebx
lea eax, [esi + 044h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
lea eax, [esi + 050h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
lea eax, [esi + 05Ch]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
lea eax, [esi + 068h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
lea eax, [esi + 074h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
lea eax, [esi + 080h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
xor eax, eax
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov edx, 03F800000h
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
lea edi, [esi + 0BCh]
mov ecx, 6
mov dword ptr [esi + 08Ch], edx
mov dword ptr [esi + 090h], edx
mov dword ptr [esi + 094h], edx
mov dword ptr [esi + 098h], 03DCCCCCDh
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esi + 0B4h], ebx
mov byte ptr [esi + 0B8h], bl
mov byte ptr [esi + 0B9h], bl
rep stosd
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
lea eax, [esi + 0E0h]
mov word ptr [esi + 0F8h], bx
mov dword ptr [esi + 0D8h], ebx
mov dword ptr [esi + 0DCh], ebx
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], ecx
mov ecx, ebx
lea eax, [esi + 0ECh]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
or dword ptr [esi + 01Ch], 1
lea eax, [esi + 0A4h]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 0D4h], ebx
mov dword ptr [esi + 0FCh], ebx
mov dword ptr [esi + 0128h], ebx
mov dword ptr [esi + 0124h], ebx
mov dword ptr [esi + 0118h], ebx
mov dword ptr [esi + 011Ch], ebx
mov dword ptr [esi + 0120h], ebx
mov dword ptr [esi + 0130h], ebx
mov dword ptr [esi + 0134h], ebx
pop edi
mov dword ptr [esi + 038h], 042C80000h
mov dword ptr [esi + 040h], 2
mov dword ptr [esi + 012Ch], edx
mov dword ptr [esp + 0Ch], ebx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov eax, esi
pop esi
mov dword ptr [esp + 8], ebx
mov dword ptr [esp + 0Ch], ebx
mov dword ptr [esp + 010h], ebx
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret
db 090h,090h
.text ends
end
