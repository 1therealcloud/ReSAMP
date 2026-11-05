.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CreateFileA@28:byte
extern __imp__GetFileSize@8:byte
extern __imp__SetFilePointer@16:byte
public _ZN13CAEDataStream10InitialiseEv
public loc_4dc2be
public loc_4dc2f9
public loc_4dc30f
.text segment byte public use32 'CODE'
_ZN13CAEDataStream10InitialiseEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_4dc2be
mov al, 1
pop esi
ret
loc_4dc2be:
mov eax, dword ptr [esi + 8]
push ebx
push 0
push 0
push 3
push 0
push 1
push 080000000h
push eax
xor bl, bl
call dword ptr ds:[__imp__CreateFileA@28]
cmp eax, -1
mov dword ptr [esi + 4], eax
je short loc_4dc2f9
mov ecx, dword ptr [esi + 014h]
push 0
push 0
push ecx
push eax
call dword ptr ds:[__imp__SetFilePointer@16]
mov bl, 1
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 0Ch], bl
loc_4dc2f9:
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_4dc30f
mov ecx, dword ptr [esi + 4]
push 0
push ecx
call dword ptr ds:[__imp__GetFileSize@8]
mov dword ptr [esi + 018h], eax
loc_4dc30f:
mov al, bl
pop ebx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
