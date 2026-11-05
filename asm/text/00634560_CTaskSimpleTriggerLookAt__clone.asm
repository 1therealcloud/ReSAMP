.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleTriggerLookAt__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_634560:near
public CTaskSimpleTriggerLookAt__clone
public loc_634596
public loc_6345fb
.text segment byte public use32 'CODE'
CTaskSimpleTriggerLookAt__clone:
push -1
push offset _eh_handler_634560
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, ecx
mov ebx, dword ptr [esi + 0Ch]
push edi
mov edi, dword ptr [esi + 010h]
cmp edi, -1
jle short loc_634596
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_634596
or edi, 0FFFFFFFFh
mov ebx, 064h
loc_634596:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_6345fb
movsx ecx, byte ptr [esi + 02Dh]
mov edx, dword ptr [esi + 028h]
push ecx
mov ecx, dword ptr [esi + 024h]
push edx
xor edx, edx
mov dl, byte ptr [esi + 020h]
push ecx
lea ecx, [esi + 014h]
mov ebp, dword ptr [ecx]
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebp
push edi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 8]
push ebx
push edx
mov ecx, eax
call near ptr CTaskSimpleTriggerLookAt__ctor
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_6345fb:
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
add esp, 010h
ret
.text ends
end
