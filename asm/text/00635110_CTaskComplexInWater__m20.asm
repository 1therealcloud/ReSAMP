.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleClimb__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_635110:near
extern unk_8d2f34:byte
public CTaskComplexInWater__m20
public loc_63516a
public loc_63516d
public loc_635185
public loc_6351cd
public loc_6351e2
.text segment byte public use32 'CODE'
CTaskComplexInWater__m20:
push -1
push offset _eh_handler_635110
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0518h
jne near ptr loc_6351e2
mov esi, dword ptr [esi + 8]
cmp dword ptr [esi + 038h], edi
je near ptr loc_6351e2
mov eax, dword ptr [esp + 01Ch]
or dword ptr [eax + 046Ch], 0200h
mov ecx, dword ptr [eax + 014h]
cmp ecx, edi
mov byte ptr [esp + 01Ch], 1
je short loc_63516a
lea eax, [ecx + 030h]
jmp short loc_63516d
loc_63516a:
add eax, 4
loc_63516d:
fld dword ptr [esi + 044h]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[unk_8d2f34]
fnstsw ax
test ah, 5
jp short loc_635185
mov byte ptr [esp + 01Ch], 2
loc_635185:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
cmp eax, edi
mov dword ptr [esp + 014h], edi
je short loc_6351cd
mov ecx, dword ptr [esp + 01Ch]
xor edx, edx
mov dl, byte ptr [esi + 04Ch]
push edi
push ecx
mov ecx, dword ptr [esi + 048h]
push edx
push ecx
mov ecx, dword ptr [esi + 038h]
lea edx, [esi + 03Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleClimb__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6351cd:
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6351e2:
mov ecx, dword ptr [esp + 0Ch]
mov eax, edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
