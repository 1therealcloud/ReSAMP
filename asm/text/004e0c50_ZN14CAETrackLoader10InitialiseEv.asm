.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String2:byte
extern _ZN14CAETrackLoader19LoadStreamPackTableEv:near
extern _ZN14CAETrackLoader20LoadTrackLookupTableEv:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdlPv:near
extern _Znwj:near
extern __imp__lstrcatA@8:byte
extern __imp__lstrcpyA@8:byte
extern __imp__lstrlenA@4:byte
extern _getDvdGamePath:near
extern aR:byte
public _ZN14CAETrackLoader10InitialiseEv
public loc_4e0c67
public loc_4e0c6b
public loc_4e0cbd
public loc_4e0cf2
public loc_4e0d0e
.text segment byte public use32 'CODE'
_ZN14CAETrackLoader10InitialiseEv:
push edi
mov edi, ecx
call near ptr _ZN14CAETrackLoader19LoadStreamPackTableEv
test al, al
je short loc_4e0c67
mov ecx, edi
call near ptr _ZN14CAETrackLoader20LoadTrackLookupTableEv
test al, al
jne short loc_4e0c6b
loc_4e0c67:
xor al, al
pop edi
ret
loc_4e0c6b:
mov eax, dword ptr [edi + 010h]
push ebx
push ebp
push esi
push eax
mov byte ptr [edi + 014h], 0
call dword ptr ds:[__imp__lstrlenA@4]
add eax, 02Fh
push eax
call near ptr _Znwj
mov ebx, dword ptr ds:[__imp__lstrcpyA@8]
add esp, 4
mov esi, eax
push offset String2
push esi
call ebx
mov ecx, dword ptr [edi + 010h]
mov ebp, dword ptr ds:[__imp__lstrcatA@8]
push ecx
push esi
call ebp
push offset aR
push esi
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
add esp, 8
test eax, eax
jle short loc_4e0cbd
mov byte ptr [edi + 014h], 0
jmp short loc_4e0cf2
loc_4e0cbd:
call near ptr _getDvdGamePath
test eax, eax
mov dword ptr [edi + 018h], eax
je short loc_4e0d0e
push eax
push esi
call ebx
push offset String2
push esi
call ebp
mov edx, dword ptr [edi + 010h]
push edx
push esi
call ebp
push offset aR
push esi
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
add esp, 8
test eax, eax
jle short loc_4e0d0e
mov byte ptr [edi + 014h], 1
loc_4e0cf2:
push eax
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
push esi
call near ptr _ZdlPv
add esp, 4
pop esi
pop ebp
pop ebx
mov byte ptr [edi], 1
mov al, 1
pop edi
ret
loc_4e0d0e:
push esi
call near ptr _ZdlPv
add esp, 4
pop esi
pop ebp
pop ebx
xor al, al
pop edi
ret
db 090h,090h
.text ends
end
