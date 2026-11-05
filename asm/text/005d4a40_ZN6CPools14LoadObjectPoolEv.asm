.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation20ConvertToDummyObjectEP7CObject:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN20CObjectSaveStructure7ExtractEP7CObject:near
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CObjectC2Eib:near
extern _ZN7CObjectnwEji:near
public _ZN6CPools14LoadObjectPoolEv
public loc_5d4a70
public loc_5d4abc
public loc_5d4ac4
public loc_5d4acd
public loc_5d4af5
public loc_5d4af7
public loc_5d4b34
.text segment byte public use32 'CODE'
_ZN6CPools14LoadObjectPoolEv:
sub esp, 044h
push edi
lea eax, [esp + 4]
push 4
push eax
mov dword ptr [esp + 0Ch], 0
xor edi, edi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 0Ch]
add esp, 8
test eax, eax
jle near ptr loc_5d4b34
push ebx
push esi
jmp short loc_5d4a70
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d4a70:
lea ecx, [esp + 010h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea edx, [esp + 01Ch]
push 4
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov ecx, dword ptr [edx + 4]
sar eax, 8
mov bl, byte ptr [ecx + eax*1]
add esp, 010h
test bl, bl
js short loc_5d4acd
mov edx, dword ptr [edx]
mov esi, eax
imul esi, esi, 019Ch
add esi, edx
mov dword ptr [esp + 018h], esi
je short loc_5d4acd
test bl, bl
jns short loc_5d4abc
xor eax, eax
jmp short loc_5d4ac4
loc_5d4abc:
imul eax, eax, 019Ch
add eax, edx
loc_5d4ac4:
push eax
call near ptr _ZN11CPopulation20ConvertToDummyObjectEP7CObject
add esp, 4
loc_5d4acd:
mov eax, dword ptr [esp + 010h]
push eax
push 017Ch
call near ptr _ZN7CObjectnwEji
add esp, 8
test eax, eax
je short loc_5d4af5
mov ecx, dword ptr [esp + 014h]
push 0
push ecx
mov ecx, eax
call near ptr _ZN7CObjectC2Eib
mov esi, eax
jmp short loc_5d4af7
loc_5d4af5:
xor esi, esi
loc_5d4af7:
lea edx, [esp + 01Ch]
push 4
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea eax, [esp + 028h]
push 030h
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 010h
push esi
lea ecx, [esp + 024h]
call near ptr _ZN20CObjectSaveStructure7ExtractEP7CObject
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esp + 010h]
add esp, 4
inc edi
cmp edi, eax
jl near ptr loc_5d4a70
pop esi
pop ebx
loc_5d4b34:
mov al, 1
pop edi
add esp, 044h
ret
db 090h,090h,090h,090h,090h
.text ends
end
