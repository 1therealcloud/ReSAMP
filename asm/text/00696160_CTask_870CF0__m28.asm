.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexLeaveAnyCar@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_696160:near
public CTask_870CF0__m28
public loc_6961c9
public loc_6961de
public loc_6961f3
public loc_69624a
.text segment byte public use32 'CODE'
CTask_870CF0__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_696160
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
xor ebx, ebx
cmp eax, ebx
jne short loc_6961de
push 014h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 024h], esi
cmp esi, ebx
mov dword ptr [esp + 01Ch], ebx
je short loc_6961c9
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 011h], bl
mov dword ptr [esi], offset ??_7CTaskComplexLeaveAnyCar@@6B@
mov byte ptr [esi + 010h], 1
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_6961c9:
pop esi
xor eax, eax
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_6961de:
cmp byte ptr [esi + 020h], bl
je short loc_69624a
cmp byte ptr [esi + 021h], bl
je short loc_6961f3
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 018h], eax
mov byte ptr [esi + 021h], bl
loc_6961f3:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 01Ch]
add edx, ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, edx
sbb al, al
inc al
db 03Ah,0C3h ; cmp al, bl
je short loc_69624a
mov eax, dword ptr [esi + 010h]
push edi
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 020h], 1
mov eax, dword ptr [esi + 024h]
mov edi, dword ptr [esi + 8]
lea edx, [esp + 0Ch]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
mov edx, dword ptr [esp + 030h]
lea ecx, [esi + 024h]
push edx
call dword ptr [eax]
mov eax, dword ptr [esp + 0Ch]
add edi, 024h
mov dword ptr [edi], eax
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edi + 4], ecx
mov edx, dword ptr [esp + 014h]
mov dword ptr [edi + 8], edx
pop edi
loc_69624a:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 014h]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
.text ends
end
