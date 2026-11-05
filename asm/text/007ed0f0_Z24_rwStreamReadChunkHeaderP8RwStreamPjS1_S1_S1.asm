.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ChunkIsComplex:near
extern _Z10RwErrorSetP7RwError:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z8_rwerroriz:near
public _Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_
public loc_7ed135
public loc_7ed161
public loc_7ed189
public loc_7ed1a4
public loc_7ed1b2
public loc_7ed1c0
public loc_7ed1ce
.text segment byte public use32 'CODE'
_Z24_rwStreamReadChunkHeaderP8RwStreamPjS1_S1_S1_:
mov ecx, dword ptr [esp + 4]
sub esp, 028h
lea eax, [esp + 8]
push 0Ch
push eax
push ecx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 0Ch
je short loc_7ed135
push 08000001Ah
mov dword ptr [esp + 4], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 4]
mov dword ptr [esp + 8], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
add esp, 028h
ret
loc_7ed135:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 010h]
test eax, 0FFFF0000h
mov dword ptr [esp + 018h], ecx
jne short loc_7ed161
shl eax, 8
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], 0
jmp short loc_7ed189
loc_7ed161:
mov edx, eax
mov ecx, eax
shr edx, 0Eh
and edx, 03FF00h
shr ecx, 010h
add edx, 030000h
and ecx, 03Fh
or edx, ecx
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
loc_7ed189:
lea edx, [esp + 014h]
push edx
call near ptr _ChunkIsComplex
mov eax, dword ptr [esp + 034h]
add esp, 4
test eax, eax
je short loc_7ed1a4
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax], ecx
loc_7ed1a4:
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_7ed1b2
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax], edx
loc_7ed1b2:
mov eax, dword ptr [esp + 03Ch]
test eax, eax
je short loc_7ed1c0
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax], ecx
loc_7ed1c0:
mov eax, dword ptr [esp + 038h]
test eax, eax
je short loc_7ed1ce
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax], edx
loc_7ed1ce:
mov eax, 1
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
