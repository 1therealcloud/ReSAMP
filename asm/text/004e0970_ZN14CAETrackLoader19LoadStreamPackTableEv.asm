.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FileName:byte
extern _ZN10CMemoryMgr6MallocEj:near
extern __imp__CloseHandle@4:byte
extern __imp__CreateFileA@28:byte
extern __imp__GetFileSize@8:byte
extern __imp__ReadFile@20:byte
public _ZN14CAETrackLoader19LoadStreamPackTableEv
public loc_4e099c
.text segment byte public use32 'CODE'
_ZN14CAETrackLoader19LoadStreamPackTableEv:
push ecx
push esi
push edi
push 0
push 0
push 3
push 0
push 1
push 080000000h
push offset FileName
mov edi, ecx
call dword ptr ds:[__imp__CreateFileA@28]
mov esi, eax
cmp esi, -1
jne short loc_4e099c
pop edi
xor al, al
pop esi
pop ecx
ret
loc_4e099c:
push 0
push esi
call dword ptr ds:[__imp__GetFileSize@8]
push 0
push eax
mov dword ptr [esp + 010h], eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr [esp + 010h]
add esp, 8
push 0
lea ecx, [esp + 0Ch]
push ecx
push edx
push eax
push esi
mov dword ptr [edi + 010h], eax
call dword ptr ds:[__imp__ReadFile@20]
push esi
call dword ptr ds:[__imp__CloseHandle@4]
mov eax, dword ptr [esp + 8]
shr eax, 4
mov dword ptr [edi + 8], eax
pop edi
mov al, 1
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
