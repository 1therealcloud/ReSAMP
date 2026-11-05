.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager17ms_entryExitStackE:byte
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
public _ZN17CEntryExitManager4LoadEv
public loc_5d55e0
public loc_5d5608
public loc_5d560f
public loc_5d5620
public loc_5d5640
public loc_5d5656
public loc_5d565f
public loc_5d56ab
public loc_5d56b7
public loc_5d56be
public loc_5d56dc
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager4LoadEv:
sub esp, 0Ch
push ebx
push esi
push 4
push offset _ZN17CEntryExitManager21ms_entryExitStackPosnE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE]
add esp, 8
xor esi, esi
test eax, eax
jle short loc_5d5620
nop
loc_5d55e0:
lea eax, [esp + 8]
push 2
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
movsx eax, word ptr [esp + 010h]
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add esp, 8
test bl, bl
jns short loc_5d5608
xor eax, eax
jmp short loc_5d560f
loc_5d5608:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
loc_5d560f:
mov dword ptr [esi*4 + _ZN17CEntryExitManager17ms_entryExitStackE], eax
mov eax, dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE]
inc esi
cmp esi, eax
jl short loc_5d55e0
loc_5d5620:
lea eax, [esp + 8]
push 2
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov ax, word ptr [esp + 010h]
add esp, 8
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_5d56dc
mov edi, edi
loc_5d5640:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
movsx eax, ax
cmp byte ptr [eax + edx*1], 0
jns short loc_5d5656
xor esi, esi
jmp short loc_5d565f
loc_5d5656:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
mov esi, eax
loc_5d565f:
lea eax, [esp + 0Ch]
push 2
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea ecx, [esp + 018h]
push 2
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
test esi, esi
je short loc_5d56be
mov dx, word ptr [esp + 0Ch]
mov word ptr [esi + 030h], dx
mov ax, word ptr [esp + 010h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_5d56b7
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
movsx eax, ax
cmp byte ptr [eax + edx*1], 0
jns short loc_5d56ab
xor eax, eax
mov dword ptr [esi + 038h], eax
jmp short loc_5d56be
loc_5d56ab:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
mov dword ptr [esi + 038h], eax
jmp short loc_5d56be
loc_5d56b7:
mov dword ptr [esi + 038h], 0
loc_5d56be:
lea eax, [esp + 8]
push 2
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov ax, word ptr [esp + 010h]
add esp, 8
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne near ptr loc_5d5640
loc_5d56dc:
pop esi
mov al, 1
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
