.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
public CAnimBlendSequence__setNumFrames
public loc_4d0cfd
public loc_4d0d05
public loc_4d0d1a
public loc_4d0d20
public loc_4d0d21
public loc_4d0d29
public loc_4d0d38
.text segment byte public use32 'CODE'
CAnimBlendSequence__setNumFrames:
mov al, byte ptr [esp + 8]
push ebx
mov bl, byte ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 010h]
test al, al
mov eax, dword ptr [esp + 01Ch]
mov esi, ecx
je short loc_4d0d05
or byte ptr [esi + 4], 3
test eax, eax
jne short loc_4d0d29
test bl, bl
push eax
je short loc_4d0cfd
mov eax, edi
shl eax, 4
jmp short loc_4d0d20
loc_4d0cfd:
mov ecx, edi
shl ecx, 5
push ecx
jmp short loc_4d0d21
loc_4d0d05:
or byte ptr [esi + 4], 1
test eax, eax
jne short loc_4d0d29
test bl, bl
push eax
je short loc_4d0d1a
lea edx, [edi + edi*4]
shl edx, 1
push edx
jmp short loc_4d0d21
loc_4d0d1a:
lea eax, [edi + edi*4]
shl eax, 2
loc_4d0d20:
push eax
loc_4d0d21:
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
loc_4d0d29:
test bl, bl
mov dword ptr [esi + 8], eax
mov word ptr [esi + 6], di
je short loc_4d0d38
or byte ptr [esi + 4], 4
loc_4d0d38:
pop edi
pop esi
pop ebx
ret 010h
db 090h,090h
.text ends
end
