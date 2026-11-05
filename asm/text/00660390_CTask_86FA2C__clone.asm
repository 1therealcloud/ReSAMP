.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FA2C__constructor:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_660390:near
public CTask_86FA2C__clone
public loc_6603c7
public loc_6603cb
public loc_6603ce
public loc_660409
.text segment byte public use32 'CODE'
CTask_86FA2C__clone:
push -1
push offset _eh_handler_660390
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 020h]
test al, al
push edi
je short loc_6603cb
test al, al
je short loc_6603c7
mov edi, dword ptr [esi + 01Ch]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esi + 018h]
sub edi, ecx
add edi, eax
jmp short loc_6603ce
loc_6603c7:
xor edi, edi
jmp short loc_6603ce
loc_6603cb:
mov edi, dword ptr [esi + 014h]
loc_6603ce:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_660409
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
push edi
push ecx
push edx
mov ecx, eax
call near ptr CTask_86FA2C__constructor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_660409:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
