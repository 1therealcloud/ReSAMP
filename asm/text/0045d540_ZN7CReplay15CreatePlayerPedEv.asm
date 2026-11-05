.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN7CReplay16FindSizeOfPacketEh:near
extern _ZN7CReplay16ProcessPedUpdateEP4CPedfP22CAddressInReplayBuffer:near
extern _ZN7CReplay19m_PedPoolConversionE:byte
extern _ZN7CReplay20DealWithNewPedPacketEP13CPacketNewPedbP20CPacketPlayerClothes:near
extern _ZN7CReplay7BuffersE:byte
extern unk_97fb6c:byte
extern unk_97fb7c:byte
public _ZN7CReplay15CreatePlayerPedEv
public loc_45d560
public loc_45d575
public loc_45d5a0
public loc_45d5c8
public loc_45d5d2
public loc_45d5eb
public loc_45d607
public loc_45d624
public loc_45d63c
public loc_45d646
.text segment byte public use32 'CODE'
_ZN7CReplay15CreatePlayerPedEv:
sub esp, 010h
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebx
push ebp
xor ebp, ebp
push esi
xor ecx, ecx
push edi
mov dword ptr [esp + 010h], ecx
jmp short loc_45d560
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_45d560:
movzx eax, byte ptr ds:[unk_97fb6c]
add eax, ecx
and eax, 080000007h
jns short loc_45d575
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_45d575:
mov bl, byte ptr [eax + unk_97fb7c]
test bl, bl
je near ptr loc_45d624
imul eax, eax, 0186A0h
add eax, offset _ZN7CReplay7BuffersE
mov edi, eax
mov al, byte ptr [edi]
xor esi, esi
test al, al
je near ptr loc_45d624
mov ebx, edi
mov edi, edi
loc_45d5a0:
movzx eax, byte ptr [ebx]
sub eax, 3
je short loc_45d5eb
dec eax
jne short loc_45d607
test ebp, ebp
je short loc_45d607
movzx eax, byte ptr [edi + esi*1 + 1]
mov ecx, dword ptr [eax*4 + _ZN7CReplay19m_PedPoolConversionE]
mov eax, dword ptr [edx + 4]
test byte ptr [ecx + eax*1], 080h
je short loc_45d5c8
xor eax, eax
jmp short loc_45d5d2
loc_45d5c8:
mov eax, ecx
imul eax, eax, 07C4h
add eax, dword ptr [edx]
loc_45d5d2:
cmp eax, ebp
jne short loc_45d607
mov eax, dword ptr [edx + 4]
cmp byte ptr [ecx + eax*1], 0
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 014h], esi
jns short loc_45d63c
xor ecx, ecx
jmp short loc_45d646
loc_45d5eb:
test ebp, ebp
jne short loc_45d607
lea ecx, [edi + esi*1 + 8]
push ecx
push 1
push ebx
call near ptr _ZN7CReplay20DealWithNewPedPacketEP13CPacketNewPedbP20CPacketPlayerClothes
mov edx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
add esp, 0Ch
mov ebp, eax
loc_45d607:
xor eax, eax
mov al, byte ptr [ebx]
push eax
call near ptr _ZN7CReplay16FindSizeOfPacketEh
add esi, eax
mov al, byte ptr [edi + esi*1]
lea ebx, [edi + esi*1]
add esp, 4
test al, al
jne short loc_45d5a0
mov ecx, dword ptr [esp + 010h]
loc_45d624:
inc ecx
cmp ecx, 8
mov dword ptr [esp + 010h], ecx
jl near ptr loc_45d560
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 010h
ret
loc_45d63c:
mov eax, dword ptr [edx]
imul ecx, ecx, 07C4h
add ecx, eax
loc_45d646:
lea edx, [esp + 014h]
push edx
push 03F800000h
push ecx
call near ptr _ZN7CReplay16ProcessPedUpdateEP4CPedfP22CAddressInReplayBuffer
add esp, 0Ch
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
