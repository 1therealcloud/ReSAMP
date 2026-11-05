.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86DB48__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_633b00:near
extern gta_empty_string:byte
public CTask_86DB48__clone
public loc_633b90
public loc_633b92
public loc_633bb1
.text segment byte public use32 'CODE'
CTask_86DB48__clone:
push -1
push offset _eh_handler_633b00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 058h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_633b90
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 8]
push ecx
mov ecx, dword ptr [esi + 03Ch]
push edx
push ecx
sub esp, 0Ch
mov ecx, esp
lea edx, [esi + 030h]
mov edi, dword ptr [edx]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 02Ch]
mov edx, dword ptr [esi + 028h]
push ecx
movsx ecx, word ptr [esi + 016h]
push edx
push ecx
sub esp, 0Ch
lea edx, [esi + 01Ch]
mov edi, dword ptr [edx]
mov ecx, esp
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], edx
movsx ecx, word ptr [esi + 018h]
push ecx
push offset gta_empty_string
mov ecx, eax
call near ptr CTask_86DB48__constructor
jmp short loc_633b92
loc_633b90:
xor eax, eax
loc_633b92:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_633bb1
mov edx, dword ptr [esi + 044h]
mov dword ptr [eax + 044h], edx
mov ecx, dword ptr [esi + 048h]
mov dword ptr [eax + 048h], ecx
mov edx, dword ptr [esi + 04Ch]
mov dword ptr [eax + 04Ch], edx
mov ecx, dword ptr [esi + 050h]
mov dword ptr [eax + 050h], ecx
loc_633bb1:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
