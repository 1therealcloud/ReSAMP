.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobileC2Eihh:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZTV5CHeli:byte
extern _eh_handler_6c4190:near
extern _rand:near
extern unk_858b44:byte
extern unk_858c7c:byte
extern unk_858ca0:byte
public _ZN5CHeliC2Eih
public loc_6c4274
public loc_6c4298
.text segment byte public use32 'CODE'
_ZN5CHeliC2Eih:
push -1
push offset _eh_handler_6c4190
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 018h]
push ebx
push esi
push edi
mov edi, dword ptr [esp + 020h]
push 1
push eax
mov esi, ecx
push edi
mov dword ptr [esp + 018h], esi
call near ptr _ZN11CAutomobileC2Eihh
mov dl, byte ptr [esi + 0988h]
mov ecx, dword ptr [esi + 040h]
xor ebx, ebx
mov eax, 041200000h
and dl, 0FCh
or ecx, 01000000h
cmp edi, 01A9h
mov dword ptr [esp + 018h], ebx
mov dword ptr [esi], offset _ZTV5CHeli
mov dword ptr [esi + 0594h], 3
mov dword ptr [esi + 098Ch], ebx
mov dword ptr [esi + 0990h], ebx
mov dword ptr [esi + 0994h], ebx
mov dword ptr [esi + 0998h], ebx
mov dword ptr [esi + 099Ch], ebx
mov dword ptr [esi + 09A0h], ebx
mov dword ptr [esi + 09A4h], ebx
mov dword ptr [esi + 09B0h], eax
mov dword ptr [esi + 09A8h], eax
mov dword ptr [esi + 09ACh], eax
mov dword ptr [esi + 09B4h], ebx
mov byte ptr [esi + 0988h], dl
mov dword ptr [esi + 0A00h], ebx
mov dword ptr [esi + 040h], ecx
jne short loc_6c4274
push ebx
push 2
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov dword ptr [esi + 05E8h], 03F71463Bh
mov dword ptr [esi + 05ECh], ebx
mov byte ptr [esi + 05F2h], 1
mov word ptr [esi + 05F0h], 013h
loc_6c4274:
mov byte ptr [esi + 09B9h], 4
mov dword ptr [esi + 09BAh], ebx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 09F0h], ecx
lea eax, [esi + 09D8h]
mov ecx, 6
loc_6c4298:
mov dword ptr [eax - 018h], ebx
mov dword ptr [eax], ebx
add eax, 4
dec ecx
jne short loc_6c4298
mov al, byte ptr [esi + 042Ch]
mov dword ptr [esi + 0A04h], ebx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
or al, 040h
mov dword ptr [esi + 0A08h], edx
mov byte ptr [esi + 042Ch], al
mov byte ptr [esi + 03DFh], 0Ah
mov dword ptr [esi + 0A0Ch], ebx
mov byte ptr [esi + 0A10h], 010h
mov byte ptr [esi + 09B8h], bl
mov byte ptr [esi + 0A11h], bl
call near ptr _rand
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
pop edi
mov eax, esi
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b44]
fadd dword ptr ds:[unk_858ca0]
fstp dword ptr [esi + 0A14h]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 8
db 090h,090h
.text ends
end
