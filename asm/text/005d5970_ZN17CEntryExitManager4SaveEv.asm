.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager17ms_entryExitStackE:byte
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
public _ZN17CEntryExitManager4SaveEv
public loc_5d5991
public loc_5d59d1
public loc_5d59e0
public loc_5d5a27
public loc_5d5a2f
public loc_5d5a5b
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager4SaveEv:
sub esp, 8
push ebx
push ebp
push esi
push edi
push 4
push offset _ZN17CEntryExitManager21ms_entryExitStackPosnE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE]
add esp, 8
xor esi, esi
test eax, eax
jle short loc_5d59d1
loc_5d5991:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov ebx, dword ptr [eax]
mov ecx, dword ptr [esi*4 + _ZN17CEntryExitManager17ms_entryExitStackE]
sub ecx, ebx
mov eax, 088888889h
imul ecx
add edx, ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov dword ptr [esp + 010h], edx
lea edx, [esp + 010h]
push 2
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE]
add esp, 8
inc esi
cmp esi, eax
jl short loc_5d5991
loc_5d59d1:
mov esi, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
xor ebx, ebx
xor ebp, ebp
jmp short loc_5d59e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d59e0:
mov eax, dword ptr [esi + 4]
cmp byte ptr [ebx + eax*1], 0
js short loc_5d5a5b
mov edi, dword ptr [esi]
add edi, ebp
je short loc_5d5a5b
mov dword ptr [esp + 010h], ebx
mov eax, dword ptr [edi + 038h]
test eax, eax
je short loc_5d5a27
sub eax, dword ptr [esi]
mov ecx, eax
mov eax, 088888889h
imul ecx
add edx, ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jl short loc_5d5a27
cmp edx, dword ptr [esi + 8]
jge short loc_5d5a27
mov eax, dword ptr [esi + 4]
cmp byte ptr [edx + eax*1], 0
mov dword ptr [esp + 014h], edx
jns short loc_5d5a2f
loc_5d5a27:
mov dword ptr [esp + 014h], 0FFFFFFFFh
loc_5d5a2f:
lea ecx, [esp + 010h]
push 2
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 2
add edi, 030h
push edi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea edx, [esp + 024h]
push 2
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov esi, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
add esp, 018h
loc_5d5a5b:
add ebp, 03Ch
inc ebx
cmp ebp, 05DC0h
jl near ptr loc_5d59e0
lea eax, [esp + 010h]
push 2
push eax
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
