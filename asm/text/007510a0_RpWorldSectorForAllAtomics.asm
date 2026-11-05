.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpWorldSectorForAllAtomics
public loc_7510cb
public loc_7510f6
public loc_75111a
public loc_75112f
.text segment byte public use32 'CODE'
_RpWorldSectorForAllAtomics:
sub esp, 018h
mov eax, dword ptr [esp + 01Ch]
push ebx
push esi
push edi
lea esi, [eax + 038h]
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 020h], 0
mov eax, dword ptr [esi]
cmp eax, esi
je short loc_75112f
mov edi, dword ptr [esp + 030h]
mov ebx, dword ptr [esp + 02Ch]
loc_7510cb:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 0Ch], ecx
mov edx, dword ptr [eax]
lea ecx, [esp + 0Ch]
mov dword ptr [edx + 4], ecx
lea edx, [esp + 0Ch]
mov dword ptr [eax], edx
mov eax, dword ptr [eax + 8]
test eax, eax
je short loc_7510f6
push edi
push eax
call ebx
add esp, 8
test eax, eax
je short loc_75111a
loc_7510f6:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
cmp eax, esi
mov dword ptr [ecx], eax
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], edx
jne short loc_7510cb
mov eax, dword ptr [esp + 028h]
pop edi
pop esi
pop ebx
add esp, 018h
ret
loc_75111a:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edx + 4], ecx
loc_75112f:
mov eax, dword ptr [esp + 028h]
pop edi
pop esi
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
