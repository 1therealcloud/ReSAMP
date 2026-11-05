.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12_rxHeapResetP6RxHeap:near
extern _Z16_rxPacketDestroyP8RxPacket:near
extern unk_c9a6b0:byte
extern unk_c9bc40:byte
extern unk_c9bc48:byte
extern unk_c9bc50:byte
extern unk_c9bc54:byte
public _Z17RxPipelineExecuteP10RxPipelinePvi
public loc_80572f
public loc_805776
public loc_80578f
.text segment byte public use32 'CODE'
_Z17RxPipelineExecuteP10RxPipelinePvi:
mov eax, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
cmp eax, edi
je short loc_80572f
mov eax, dword ptr ds:[unk_c9a6b0]
cmp dword ptr [eax + 018h], edi
je short loc_80572f
push eax
call near ptr _Z12_rxHeapResetP6RxHeap
add esp, 4
loc_80572f:
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr ds:[unk_c9a6b0]
mov dword ptr ds:[unk_c9bc48], 1
mov dword ptr ds:[unk_c9bc40], esi
mov dword ptr ds:[unk_c9bc50], eax
mov dword ptr ds:[unk_c9bc54], ecx
mov eax, dword ptr [esi + 8]
mov dword ptr [esi + 010h], edi
push offset unk_c9bc50
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 4]
add esp, 8
cmp eax, edi
jne short loc_805776
mov dword ptr ds:[unk_c9bc48], edi
loc_805776:
cmp dword ptr [esi + 010h], 1
jle short loc_80578f
mov edx, dword ptr [esi + 014h]
mov dword ptr [esi + 010h], 2
push edx
call near ptr _Z16_rxPacketDestroyP8RxPacket
add esp, 4
loc_80578f:
mov eax, dword ptr ds:[unk_c9bc48]
mov dword ptr ds:[unk_c9bc40], edi
neg eax
sbb eax, eax
mov dword ptr ds:[unk_c9bc50], edi
mov dword ptr ds:[unk_c9bc54], edi
and eax, esi
pop edi
pop esi
ret
db 090h
.text ends
end
