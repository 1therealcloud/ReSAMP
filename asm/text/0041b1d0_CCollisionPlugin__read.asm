.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCollisionPlugin__ms_currentModel:byte
extern PC_Scratch:byte
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _ZN10CMemoryMgr14LockScratchPadEv:near
extern _ZN10CMemoryMgr17ReleaseScratchPadEv:near
extern _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc:near
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN9CColModel17MakeMultipleAllocEv:near
extern _ZN9CColModelC2Ev:near
extern _ZN9CColModelnwEj:near
extern _eh_handler_41b1d0:near
extern unk_c8e0cc:byte
extern unk_c8e0e8:byte
public CCollisionPlugin__read
public loc_41b225
public loc_41b227
public loc_41b250
public loc_41b257
public loc_41b25c
public loc_41b26f
public loc_41b288
public loc_41b2a0
public loc_41b2a5
public loc_41b2ad
.text segment byte public use32 'CODE'
CCollisionPlugin__read:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_41b1d0
push eax
mov dword ptr fs:[0], esp
push esi
push edi
call near ptr _ZN10CMemoryMgr14LockScratchPadEv
mov eax, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 018h]
push eax
push offset PC_Scratch
push edi
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 030h
call near ptr _ZN9CColModelnwEj
add esp, 010h
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_41b225
mov ecx, eax
call near ptr _ZN9CColModelC2Ev
mov esi, eax
jmp short loc_41b227
loc_41b225:
xor esi, esi
loc_41b227:
mov eax, dword ptr ds:[PC_Scratch]
cmp eax, 0324C4F43h
mov dword ptr [esp + 010h], 0FFFFFFFFh
je short loc_41b257
cmp eax, 0334C4F43h
je short loc_41b250
xor ecx, ecx
cmp eax, 04C4C4F43h
sete cl
mov eax, ecx
jmp short loc_41b25c
loc_41b250:
mov eax, 3
jmp short loc_41b25c
loc_41b257:
mov eax, 2
loc_41b25c:
dec eax
push 0
push esi
je short loc_41b2a0
dec eax
je short loc_41b288
dec eax
je short loc_41b26f
push offset PC_Scratch
jmp short loc_41b2a5
loc_41b26f:
mov edx, dword ptr ds:[unk_c8e0cc]
add edx, -018h
push edx
push offset unk_c8e0e8
call near ptr _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc
add esp, 010h
jmp short loc_41b2ad
loc_41b288:
mov eax, dword ptr ds:[unk_c8e0cc]
add eax, -018h
push eax
push offset unk_c8e0e8
call near ptr _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc
add esp, 010h
jmp short loc_41b2ad
loc_41b2a0:
push offset unk_c8e0e8
loc_41b2a5:
call near ptr _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc
add esp, 0Ch
loc_41b2ad:
mov ecx, esi
call near ptr _ZN9CColModel17MakeMultipleAllocEv
mov ecx, dword ptr ds:[CCollisionPlugin__ms_currentModel]
push 1
push esi
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
mov eax, dword ptr ds:[CCollisionPlugin__ms_currentModel]
or byte ptr [eax + 013h], 8
call near ptr _ZN10CMemoryMgr17ReleaseScratchPadEv
mov ecx, dword ptr [esp + 8]
mov eax, edi
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
