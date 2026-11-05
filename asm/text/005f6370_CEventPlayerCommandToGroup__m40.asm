.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__ctor:near
extern _ZN6CEventnwEj:near
extern __vt__CEventPlayerCommandToGroup:byte
extern _eh_handler_5f6370:near
public CEventPlayerCommandToGroup__m40
public loc_5f63b8
.text segment byte public use32 'CODE'
CEventPlayerCommandToGroup__m40:
push -1
push offset _eh_handler_5f6370
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 01Ch
mov edi, ecx
call near ptr _ZN6CEventnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_5f63b8
mov ecx, dword ptr [edi + 018h]
push ecx
push eax
mov ecx, esi
call near ptr CEventPlayerCommand__ctor
mov dword ptr [esi], offset __vt__CEventPlayerCommandToGroup
mov eax, esi
loc_5f63b8:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
