.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RxHeapFreeP6RxHeapPv:near
extern unk_c9a6b0:byte
public _Z16_rxPacketDestroyP8RxPacket
public loc_80f08d
public loc_80f0ae
public loc_80f0bc
.text segment byte public use32 'CODE'
_Z16_rxPacketDestroyP8RxPacket:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
xor edi, edi
mov eax, dword ptr [ebp + 4]
lea esi, [ebp + 014h]
xor ebx, ebx
mov dword ptr [eax + 010h], 1
mov di, word ptr [ebp + 2]
loc_80f08d:
cmp dword ptr [esi + 014h], ebx
je short loc_80f0bc
mov eax, dword ptr [esi + 4]
cmp eax, ebx
je short loc_80f0ae
test byte ptr [esi], 2
jne short loc_80f0ae
mov ecx, dword ptr ds:[unk_c9a6b0]
push eax
push ecx
call near ptr _Z10RxHeapFreeP6RxHeapPv
add esp, 8
loc_80f0ae:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
loc_80f0bc:
add esi, 01Ch
dec edi
jne short loc_80f08d
pop edi
mov word ptr [ebp], bx
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
