.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E3A4__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_634250:near
extern gta_empty_string:byte
public CTask_86E3A4__clone
public loc_6342be
public loc_6342c0
public loc_6342df
.text segment byte public use32 'CODE'
CTask_86E3A4__clone:
push -1
push offset _eh_handler_634250
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 05Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_6342be
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 03Ch]
push ecx
push edx
sub esp, 0Ch
mov edx, esp
lea ecx, [esi + 030h]
mov edi, dword ptr [ecx]
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 028h]
push edx
mov edx, dword ptr [esi + 058h]
push ecx
push edx
push offset gta_empty_string
mov ecx, eax
call near ptr CTask_86E3A4__constructor
jmp short loc_6342c0
loc_6342be:
xor eax, eax
loc_6342c0:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_6342df
mov ecx, dword ptr [esi + 044h]
mov dword ptr [eax + 044h], ecx
mov edx, dword ptr [esi + 048h]
mov dword ptr [eax + 048h], edx
mov ecx, dword ptr [esi + 04Ch]
mov dword ptr [eax + 04Ch], ecx
mov edx, dword ptr [esi + 050h]
mov dword ptr [eax + 050h], edx
loc_6342df:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
.text ends
end
