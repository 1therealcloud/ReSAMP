.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86DE54:byte
extern _eh_handler_6301e0:near
public CTaskComplexDie__m20
public loc_630227
public loc_630235
public loc_63024a
public loc_63029a
public loc_6302b5
.text segment byte public use32 'CODE'
CTaskComplexDie__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6301e0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0D8h
jg short loc_63024a
cmp eax, 0D7h
jge short loc_630227
cmp eax, 0D4h
jl near ptr loc_6302b5
cmp eax, 0D5h
jg near ptr loc_6302b5
loc_630227:
mov eax, dword ptr [esp + 018h]
or dword ptr [eax + 0474h], 0100h
loc_630235:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_63024a:
cmp eax, 02C0h
jne short loc_6302b5
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_63029a
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
cmp esi, edi
mov dword ptr [esp + 010h], edi
je short loc_630235
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTask_86DE54
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_63029a:
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6302b5:
mov ecx, dword ptr [esp + 8]
mov eax, edi
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
