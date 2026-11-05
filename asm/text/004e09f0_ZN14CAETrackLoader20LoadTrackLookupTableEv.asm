.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr6MallocEj:near
extern __imp__CloseHandle@4:byte
extern __imp__CreateFileA@28:byte
extern __imp__GetFileSize@8:byte
extern __imp__ReadFile@20:byte
extern aAudioConfigTra:byte
public _ZN14CAETrackLoader20LoadTrackLookupTableEv
public loc_4e0a1c
.text segment byte public use32 'CODE'
_ZN14CAETrackLoader20LoadTrackLookupTableEv:
push ecx
push ebx
push esi
push 0
push 0
push 3
push 0
push 1
push 080000000h
push offset aAudioConfigTra
mov ebx, ecx
call dword ptr ds:[__imp__CreateFileA@28]
mov esi, eax
cmp esi, -1
jne short loc_4e0a1c
pop esi
xor al, al
pop ebx
pop ecx
ret
loc_4e0a1c:
push edi
push 0
push esi
call dword ptr ds:[__imp__GetFileSize@8]
mov edi, eax
push 0
push edi
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
push 0
lea ecx, [esp + 010h]
push ecx
push edi
push eax
push esi
mov dword ptr [ebx + 0Ch], eax
call dword ptr ds:[__imp__ReadFile@20]
mov eax, 0AAAAAAABh
mul edi
shr edx, 3
push esi
mov dword ptr [ebx + 4], edx
call dword ptr ds:[__imp__CloseHandle@4]
pop edi
pop esi
mov al, 1
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
