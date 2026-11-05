.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CData4LoadEjiPjh:near
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN5CText15ReadChunkHeaderEP11ChunkHeaderiPjh:near
extern _ZN8CFileMgr17SetDirMyDocumentsEv:near
extern _ZN8CFileMgr4ReadEiPci:near
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN9CKeyArray4LoadEjiPjh:near
extern _ZN9CMessages31ClearAllMessagesDisplayedByGameEh:near
extern _ZdaPv:near
extern aMpackMpackDTex:byte
extern aMpname:byte
extern aTdat:byte
extern aTkey:byte
extern gta_empty_string:byte
extern mode:byte
extern sprintf:near
extern strncmp:near
extern unk_870f5c:byte
extern unk_870f5e:byte
public _ZN5CText19LoadMissionPackTextEv
public loc_69f9df
public loc_69f9f6
public loc_69fa84
public loc_69fa88
public loc_69fa9c
public loc_69faf2
public loc_69fb27
public loc_69fb35
public loc_69fb64
public loc_69fb72
public loc_69fb7f
public loc_69fba7
public loc_69fbb3
.text segment byte public use32 'CODE'
_ZN5CText19LoadMissionPackTextEv:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 050h
push ebx
push ebp
push esi
push edi
mov edi, ecx
push 1
mov dword ptr [esp + 024h], edi
call near ptr _ZN9CMessages31ClearAllMessagesDisplayedByGameEh
push offset gta_empty_string
call near ptr _ZN8CFileMgr6SetDirEPKc
mov eax, dword ptr [edi + 010h]
lea ebp, [edi + 010h]
xor esi, esi
add esp, 8
cmp eax, esi
je short loc_69f9df
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [ebp], esi
loc_69f9df:
lea ebx, [edi + 018h]
mov dword ptr [ebp + 4], esi
mov eax, dword ptr [ebx]
cmp eax, esi
je short loc_69f9f6
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [ebx], esi
loc_69f9f6:
mov dword ptr [ebx + 4], esi
mov byte ptr [edi + 023h], 0
lea eax, [edi + 024h]
xor ecx, ecx
mov dword ptr [eax], ecx
mov byte ptr [esp + 015h], 0
mov byte ptr [esp + 016h], 0
mov dword ptr [eax + 4], ecx
call near ptr _ZN8CFileMgr17SetDirMyDocumentsEv
movzx edx, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
push edx
lea eax, [esp + 030h]
push offset aMpackMpackDTex
push eax
call near ptr sprintf
lea ecx, [esp + 038h]
push offset mode
push ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
add esp, 014h
test esi, esi
jle near ptr loc_69fba7
push 2
lea edx, [esp + 01Ch]
push edx
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
cmp eax, 2
jne near ptr loc_69fba7
push eax
lea eax, [esp + 01Ch]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
cmp eax, 2
jne near ptr loc_69fba7
mov dword ptr [esp + 01Ch], 4
jmp short loc_69fa88
loc_69fa84:
mov edi, dword ptr [esp + 020h]
loc_69fa88:
mov al, byte ptr [esp + 015h]
test al, al
je short loc_69fa9c
mov al, byte ptr [esp + 016h]
test al, al
jne near ptr loc_69fb64
loc_69fa9c:
push 0
lea ecx, [esp + 020h]
push ecx
push esi
lea edx, [esp + 030h]
push edx
mov ecx, edi
call near ptr _ZN5CText15ReadChunkHeaderEP11ChunkHeaderiPjh
test al, al
je near ptr loc_69fba7
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_69fa88
push 4
lea eax, [esp + 028h]
push offset aTkey
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_69faf2
mov edx, dword ptr [esp + 028h]
push eax
lea ecx, [esp + 020h]
push ecx
push esi
push edx
mov ecx, ebp
call near ptr _ZN9CKeyArray4LoadEjiPjh
mov byte ptr [esp + 015h], 1
jmp short loc_69fa88
loc_69faf2:
push 4
lea eax, [esp + 028h]
push offset aTdat
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_69fb27
mov edx, dword ptr [esp + 028h]
push eax
lea ecx, [esp + 020h]
push ecx
push esi
push edx
mov ecx, ebx
call near ptr _ZN5CData4LoadEjiPjh
mov byte ptr [esp + 016h], 1
jmp near ptr loc_69fa88
loc_69fb27:
mov eax, dword ptr [esp + 028h]
xor edi, edi
test eax, eax
jbe near ptr loc_69fa84
loc_69fb35:
push 1
lea eax, [esp + 01Bh]
push eax
push esi
call near ptr _ZN8CFileMgr4ReadEiPci
add esp, 0Ch
cmp eax, 1
jne short loc_69fbb3
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 028h]
inc edx
inc edi
movzx ecx, di
cmp ecx, eax
mov dword ptr [esp + 01Ch], edx
jb short loc_69fb35
jmp near ptr loc_69fa84
loc_69fb64:
mov esi, dword ptr [ebp + 4]
mov edx, dword ptr [ebx]
mov eax, dword ptr [ebp]
xor ecx, ecx
test esi, esi
jbe short loc_69fb7f
loc_69fb72:
add dword ptr [eax], edx
mov esi, dword ptr [ebp + 4]
inc ecx
add eax, 8
cmp ecx, esi
jb short loc_69fb72
loc_69fb7f:
mov edx, dword ptr ds:[aMpname]
mov dword ptr [edi + 024h], edx
mov ax, word ptr ds:[unk_870f5c]
mov word ptr [edi + 028h], ax
mov cl, byte ptr ds:[unk_870f5e]
mov byte ptr [edi + 02Ah], cl
mov byte ptr [edi + 023h], 1
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_69fba7:
mov byte ptr [edi + 023h], 0
pop edi
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
loc_69fbb3:
mov edx, dword ptr [esp + 020h]
pop edi
mov byte ptr [edx + 023h], 0
pop esi
pop ebp
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
