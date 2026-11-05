.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86DE30:byte
extern _eh_handler_635e60:near
public CTask_86DE30__clone
public loc_635edb
.text segment byte public use32 'CODE'
CTask_86DE30__clone:
push -1
push offset _eh_handler_635e60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 02Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor edi, edi
cmp esi, edi
mov dword ptr [esp + 014h], edi
je short loc_635edb
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esi + 020h]
and al, 0FCh
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 014h], edi
mov dword ptr [esi + 01Ch], edi
mov dword ptr [esi + 024h], edi
mov byte ptr [esi + 020h], al
pop edi
mov dword ptr [esi + 0Ch], 08Ch
mov dword ptr [esi + 018h], 040800000h
mov dword ptr [esi], offset __vt__CTask_86DE30
mov byte ptr [esi + 028h], 1
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_635edb:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
