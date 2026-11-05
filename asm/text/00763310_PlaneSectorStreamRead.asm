.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _WorldSectorStreamRead:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z8_rwerroriz:near
extern __rpWorldSectorDeinstanceAll:near
extern __rpWorldSectorDestroyRecurse:near
public _PlaneSectorStreamRead
public loc_7633bc
public loc_7633e4
public loc_7633f2
public loc_76344e
public loc_763492
public loc_7634d1
public loc_7634f2
public loc_763517
public loc_763524
public loc_76352e
public loc_763557
public loc_763570
public loc_76357a
public loc_76359d
.text segment byte public use32 'CODE'
_PlaneSectorStreamRead:
sub esp, 024h
lea eax, [esp + 028h]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ebx
mov ebx, dword ptr [esp + 02Ch]
push ebp
push esi
push edi
push eax
push ecx
push 1
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_76359d
mov eax, dword ptr [esp + 038h]
cmp eax, 034000h
jb near ptr loc_76357a
cmp eax, 036003h
ja near ptr loc_76357a
mov edx, dword ptr [esp + 010h]
mov ecx, 6
xor eax, eax
lea edi, [esp + 01Ch]
rep stosd
lea eax, [esp + 01Ch]
push edx
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
cmp eax, ecx
jne near ptr loc_76359d
mov edi, dword ptr [esp + 03Ch]
mov esi, dword ptr [edi]
test esi, esi
lea ecx, [esi + 018h]
mov dword ptr [edi], ecx
jne short loc_7633bc
push 018h
push 080000013h
mov dword ptr [esp + 01Ch], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 01Ch]
mov dword ptr [esp + 020h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_7633bc:
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 020h]
test eax, 040000000h
mov dword ptr [esi + 4], ecx
je short loc_7633e4
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 010h], edx
mov eax, dword ptr [esp + 030h]
mov dword ptr [esi + 014h], eax
jmp short loc_7633f2
loc_7633e4:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi + 010h], ecx
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 014h], edx
loc_7633f2:
mov eax, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 040h]
test eax, eax
lea eax, [esp + 038h]
push eax
push 0
je short loc_76344e
push 9
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_76352e
mov eax, dword ptr [esp + 038h]
cmp eax, 034000h
jb near ptr loc_7634f2
cmp eax, 036003h
ja near ptr loc_7634f2
mov edx, dword ptr [esp + 044h]
push edx
push ebp
push edi
push ebx
call near ptr _WorldSectorStreamRead
add esp, 010h
mov dword ptr [esi + 8], eax
test eax, eax
jne short loc_763492
jmp near ptr loc_76352e
loc_76344e:
push 0Ah
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_76359d
mov eax, dword ptr [esp + 038h]
cmp eax, 034000h
jb near ptr loc_7634f2
cmp eax, 036003h
ja short loc_7634f2
mov edx, dword ptr [esp + 044h]
push edx
push ebp
push edi
push ebx
call near ptr _PlaneSectorStreamRead
add esp, 010h
mov dword ptr [esi + 8], eax
test eax, eax
je near ptr loc_76352e
loc_763492:
mov eax, dword ptr [esp + 028h]
test eax, eax
lea eax, [esp + 038h]
push eax
push 0
je short loc_7634d1
push 9
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_76352e
mov eax, dword ptr [esp + 038h]
cmp eax, 034000h
jb short loc_7634f2
cmp eax, 036003h
ja short loc_7634f2
mov edx, dword ptr [esp + 044h]
push edx
push ebp
push edi
push ebx
call near ptr _WorldSectorStreamRead
jmp short loc_763524
loc_7634d1:
push 0Ah
push ebx
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_76352e
mov eax, dword ptr [esp + 038h]
cmp eax, 034000h
jb short loc_7634f2
cmp eax, 036003h
jbe short loc_763517
loc_7634f2:
push 080000004h
mov dword ptr [esp + 018h], 2
call near ptr _Z8_rwerroriz
lea ecx, [esp + 018h]
mov dword ptr [esp + 01Ch], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
jmp short loc_76352e
loc_763517:
mov edx, dword ptr [esp + 044h]
push edx
push ebp
push edi
push ebx
call near ptr _PlaneSectorStreamRead
loc_763524:
add esp, 010h
mov dword ptr [esi + 0Ch], eax
test eax, eax
jne short loc_763570
loc_76352e:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_76359d
mov cl, byte ptr [ebp + 3]
push eax
test cl, 1
je short loc_763557
call near ptr __rpWorldSectorDeinstanceAll
add esp, 4
mov dword ptr [esi + 8], 0
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_763557:
call near ptr __rpWorldSectorDestroyRecurse
add esp, 4
mov dword ptr [esi + 8], 0
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_763570:
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_76357a:
push 080000004h
mov dword ptr [esp + 018h], 2
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 01Ch], eax
lea eax, [esp + 018h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_76359d:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
