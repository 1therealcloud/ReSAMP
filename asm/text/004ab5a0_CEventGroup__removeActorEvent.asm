.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CEventGroup__removeActorEvent
public loc_4ab5b8
public loc_4ab5c4
public loc_4ab5c5
public loc_4ab5c9
.text segment byte public use32 'CODE'
CEventGroup__removeActorEvent:
push edi
mov edi, ecx
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je short loc_4ab5c5
push esi
mov esi, dword ptr [edi + 8]
xor eax, eax
test esi, esi
jle short loc_4ab5c4
lea edx, [edi + 0Ch]
loc_4ab5b8:
cmp dword ptr [edx], ecx
je short loc_4ab5c9
inc eax
add edx, 4
cmp eax, esi
jl short loc_4ab5b8
loc_4ab5c4:
pop esi
loc_4ab5c5:
pop edi
ret 4
loc_4ab5c9:
pop esi
mov dword ptr [edi + eax*4 + 0Ch], 0
mov eax, dword ptr [ecx]
pop edi
mov dword ptr [esp + 4], 1
jmp dword ptr [eax]
db 090h
.text ends
end
