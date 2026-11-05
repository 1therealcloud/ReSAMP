.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8707C4__constructor:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _eh_handler_4b98e0:near
extern aEventchatpartn:byte
extern random:near
public sub_4b98e0
public loc_4b99bb
public loc_4b99d3
public loc_4b99da
.text segment byte public use32 'CODE'
sub_4b98e0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b98e0
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 010h
test eax, eax
push esi
push edi
mov edi, ecx
je near ptr loc_4b99da
mov esi, dword ptr [eax + 010h]
test esi, esi
mov cl, byte ptr [eax + 0Ch]
mov byte ptr [esp + 028h], cl
je near ptr loc_4b99d3
mov edx, dword ptr [edi]
mov ecx, dword ptr [edx + 047Ch]
push 04B4h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne near ptr loc_4b99d3
push 7
push 3
call near ptr random
push 078h
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_4b99bb
sub esp, 0Ch
mov ecx, esp
push 0
mov dword ptr [esp + 01Ch], 0
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx], edx
push 1
mov dword ptr [esp + 024h], 0
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], edx
push 4
mov dword ptr [esp + 02Ch], 0
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 040h]
push 03F000000h
push ecx
push esi
push offset aEventchatpartn
mov ecx, eax
call near ptr CTask_8707C4__constructor
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 01Ch
ret 0Ch
loc_4b99bb:
xor eax, eax
mov dword ptr [edi + 024h], eax
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 01Ch
ret 0Ch
loc_4b99d3:
mov dword ptr [edi + 024h], 0
loc_4b99da:
mov ecx, dword ptr [esp + 018h]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 01Ch
ret 0Ch
db 090h,090h,090h
.text ends
end
