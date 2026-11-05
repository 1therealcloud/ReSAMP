.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern __rwFrameListDeinitialize:near
extern __rwFrameListStreamRead:near
extern _sub_72E140:near
extern frameList:byte
extern unk_c87ae8:byte
extern unk_c87afc:byte
extern unk_c87b00:byte
public _sub_72E570
public loc_72e5f8
public loc_72e605
public loc_72e60c
.text segment byte public use32 'CODE'
_sub_72E570:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
lea eax, [esp + 8]
push eax
lea ecx, [esp + 010h]
push ecx
push 1
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e605
push 0Ch
push offset unk_c87ae8
push esi
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
cmp eax, 0Ch
jne short loc_72e605
lea edx, [esp + 4]
push edx
push 0
push 0Eh
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e605
push offset frameList
push esi
call near ptr __rwFrameListStreamRead
add esp, 8
test eax, eax
je short loc_72e605
lea eax, [esp + 4]
push eax
push 0
push 01Ah
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_72e5f8
push ebx
push esi
mov ebx, offset unk_c87b00
call near ptr _sub_72E140
add esp, 4
test eax, eax
pop ebx
jne short loc_72e60c
loc_72e5f8:
push offset frameList
call near ptr __rwFrameListDeinitialize
add esp, 4
loc_72e605:
xor al, al
pop esi
add esp, 0Ch
ret
loc_72e60c:
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr ds:[unk_c87afc], ecx
mov al, 1
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end
