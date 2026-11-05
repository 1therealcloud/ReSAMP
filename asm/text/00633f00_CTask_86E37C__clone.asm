.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E37C__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_633f00:near
extern gta_empty_string:byte
public CTask_86E37C__clone
public loc_633f79
public loc_633f7b
public loc_633fa2
.text segment byte public use32 'CODE'
CTask_86E37C__clone:
push -1
push offset _eh_handler_633f00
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
je short loc_633f79
movsx ecx, byte ptr [esi + 059h]
mov edx, dword ptr [esi + 0Ch]
push ecx
mov ecx, dword ptr [esi + 03Ch]
push edx
xor edx, edx
mov dl, byte ptr [esi + 058h]
push ecx
lea ecx, [esi + 030h]
mov edi, dword ptr [ecx]
push edx
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov edi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 8]
push edx
mov edx, dword ptr [esi + 028h]
push ecx
push edx
push offset gta_empty_string
mov ecx, eax
call near ptr CTask_86E37C__constructor
jmp short loc_633f7b
loc_633f79:
xor eax, eax
loc_633f7b:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_633fa2
mov ecx, dword ptr [esi + 044h]
mov dword ptr [eax + 044h], ecx
mov edx, dword ptr [esi + 048h]
mov dword ptr [eax + 048h], edx
mov ecx, dword ptr [esi + 04Ch]
mov dword ptr [eax + 04Ch], ecx
mov edx, dword ptr [esi + 050h]
mov dword ptr [eax + 050h], edx
mov cx, word ptr [esi + 016h]
mov word ptr [eax + 016h], cx
loc_633fa2:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
