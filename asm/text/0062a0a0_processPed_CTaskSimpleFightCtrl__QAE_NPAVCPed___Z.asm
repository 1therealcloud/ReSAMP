.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN16CTaskSimpleFightC2EP7CEntityij:near
extern _ZN4CPed24GiveWeaponAtStartOfFightEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern __ftol2:near
extern _eh_handler_62a0a0:near
extern _rand:near
extern random:near
extern randomf:near
extern requirePistolWhip???:near
extern sub_624b50:near
extern unk_858b38:byte
extern unk_858c24:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858c7c:byte
extern unk_858c84:byte
extern unk_858cb0:byte
extern unk_859038:byte
extern unk_8d2e4c:byte
extern unk_8d2e50:byte
extern unk_8d2e54:byte
extern unk_8d2e58:byte
extern unk_8d2e5c:byte
extern unk_c170d4:byte
public ?processPed@CTaskSimpleFightCtrl@@QAE_NPAVCPed@@@Z
public loc_62a0ce
public loc_62a0e3
public loc_62a12c
public loc_62a178
public loc_62a17a
public loc_62a19a
public loc_62a1d6
public loc_62a21d
public loc_62a270
public loc_62a299
public loc_62a29c
public loc_62a2a4
public loc_62a328
public loc_62a33d
public loc_62a354
public loc_62a358
public loc_62a364
.text segment byte public use32 'CODE'
?processPed@CTaskSimpleFightCtrl@@QAE_NPAVCPed@@@Z:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_62a0a0
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
xor ebx, ebx
cmp eax, ebx
je short loc_62a0ce
cmp byte ptr [esi + 8], bl
mov dword ptr [esp + 8], ebx
je short loc_62a0e3
loc_62a0ce:
pop esi
mov al, 1
pop ebx
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_62a0e3:
push ebp
push edi
mov edi, dword ptr [esp + 028h]
mov al, byte ptr [edi + 0719h]
movzx ecx, al
mov dword ptr [esp + 028h], ecx
mov cl, byte ptr [edi + 0484h]
cmp cl, 2
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
je short loc_62a12c
cmp dword ptr [edi + 0598h], 6
je short loc_62a12c
cmp al, 028h
jne short loc_62a12c
mov edx, dword ptr [edi + 059Ch]
movzx eax, word ptr [edx + 030h]
mov dword ptr [esp + 028h], eax
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
loc_62a12c:
mov ecx, edi
call near ptr _ZN4CPed24GiveWeaponAtStartOfFightEv
mov eax, dword ptr [edi + 047Ch]
push ebx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_62a19a
push 028h
call near ptr _ZN5CTasknwEj
mov ebp, eax
add esp, 4
mov dword ptr [esp + 014h], ebp
cmp ebp, ebx
mov dword ptr [esp + 020h], ebx
je short loc_62a178
fld dword ptr ds:[unk_8d2e50]
call near ptr __ftol2
mov ecx, dword ptr [esi + 0Ch]
push eax
push ebx
push ecx
mov ecx, ebp
call near ptr _ZN16CTaskSimpleFightC2EP7CEntityij
jmp short loc_62a17a
loc_62a178:
xor eax, eax
loc_62a17a:
mov ecx, dword ptr [edi + 047Ch]
push ebx
push eax
add ecx, 4
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
mov dword ptr [esi + 01Ch], ebx
jmp near ptr loc_62a2a4
loc_62a19a:
mov eax, dword ptr [edi + 047Ch]
push ebx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03F8h
je short loc_62a1d6
mov eax, dword ptr [edi + 047Ch]
push ebx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
push ebx
push 1
push edi
mov ecx, eax
call dword ptr [edx + 018h]
jmp near ptr loc_62a364
loc_62a1d6:
mov eax, dword ptr [esi + 01Ch]
cmp eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
ja short loc_62a21d
mov dword ptr [esi + 01Ch], ebx
cmp byte ptr [edi + 072Dh], 4
mov dword ptr [esp + 010h], 0Bh
je near ptr loc_62a2a4
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
cmp dword ptr [ecx + edi*1 + 05A0h], ebx
jne near ptr loc_62a2a4
mov dword ptr [esp + 010h], 0Ch
jmp near ptr loc_62a2a4
loc_62a21d:
mov edx, dword ptr [esi + 0Ch]
mov al, byte ptr [edx + 036h]
and al, 7
cmp al, 3
jne short loc_62a270
cmp dword ptr [esi + 020h], ebx
jne short loc_62a270
push 042C80000h
push ebx
call near ptr randomf
fld dword ptr ds:[unk_8d2e54]
fmul dword ptr [esp + 030h]
add esp, 8
fmul dword ptr ds:[unk_859038]
fcompp
fnstsw ax
test ah, 041h
jne short loc_62a270
mov ecx, dword ptr ds:[unk_8d2e5c]
mov edx, dword ptr ds:[unk_8d2e58]
push ecx
push edx
call near ptr random
add esp, 8
mov dword ptr [esi + 020h], eax
jmp short loc_62a29c
loc_62a270:
mov ebp, dword ptr [esi + 020h]
cmp ebp, ebx
jbe short loc_62a2a4
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
cmp ebp, eax
jbe short loc_62a299
sub ebp, eax
mov dword ptr [esi + 020h], ebp
jmp short loc_62a29c
loc_62a299:
mov dword ptr [esi + 020h], ebx
loc_62a29c:
mov dword ptr [esp + 010h], 2
loc_62a2a4:
mov eax, dword ptr [edi + 047Ch]
push ebx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ebp, eax
movsx eax, byte ptr [ebp + 024h]
add eax, -4
xor ecx, ecx
cmp eax, ebx
setl cl
dec ecx
and eax, ecx
imul eax, eax, 088h
fld dword ptr [eax + unk_c170d4]
mov eax, dword ptr [esi + 01Ch]
cmp eax, ebx
fstp dword ptr [esi + 014h]
jne short loc_62a33d
call near ptr _rand
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
mov edx, dword ptr ds:[unk_8d2e4c]
mov eax, edx
test eax, eax
fmul dword ptr ds:[unk_858c7c]
mov dword ptr [esi + 01Ch], edx
fadd dword ptr ds:[unk_858c84]
fld dword ptr [esp + 028h]
fmul dword ptr [esi + 018h]
fmul dword ptr ds:[unk_859038]
fmul dword ptr ds:[unk_858cb0]
fadd dword ptr ds:[unk_858c24]
fdivp st(1), st(0)
fild dword ptr [esi + 01Ch]
jge short loc_62a328
fadd dword ptr ds:[unk_858c54]
loc_62a328:
fmulp st(1), st(0)
call near ptr __ftol2
mov dword ptr [esi + 01Ch], eax
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, ecx
mov dword ptr [esi + 01Ch], eax
loc_62a33d:
cmp byte ptr [ebp + 024h], 1
jg short loc_62a354
push edi
mov ecx, esi
call near ptr sub_624b50
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
movsx eax, ax
jg short loc_62a358
loc_62a354:
mov eax, dword ptr [esp + 010h]
loc_62a358:
mov edx, dword ptr [esi + 0Ch]
push eax
push edx
mov ecx, ebp
call near ptr requirePistolWhip???
loc_62a364:
mov ecx, dword ptr [esp + 018h]
pop edi
pop ebp
pop esi
xor al, al
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
