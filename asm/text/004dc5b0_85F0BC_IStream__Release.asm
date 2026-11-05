.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV13CAEDataStream:byte
extern _ZdlPv:near
extern __imp__CloseHandle@4:byte
extern __imp__InterlockedDecrement@4:byte
public _85F0BC_IStream__Release
public loc_4dc5e2
public loc_4dc5f9
public loc_4dc602
public loc_4dc608
.text segment byte public use32 'CODE'
_85F0BC_IStream__Release:
push esi
mov esi, dword ptr [esp + 8]
lea eax, [esi + 024h]
push eax
call dword ptr ds:[__imp__InterlockedDecrement@4]
test eax, eax
jne short loc_4dc608
test esi, esi
je short loc_4dc602
mov al, byte ptr [esi + 0Ch]
test al, al
mov dword ptr [esi], offset _ZTV13CAEDataStream
je short loc_4dc5e2
mov ecx, dword ptr [esi + 4]
push ecx
mov byte ptr [esi + 0Ch], 0
call dword ptr ds:[__imp__CloseHandle@4]
loc_4dc5e2:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4dc5f9
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 8], 0
loc_4dc5f9:
push esi
call near ptr _ZdlPv
add esp, 4
loc_4dc602:
xor eax, eax
pop esi
ret 4
loc_4dc608:
mov eax, 0BADh
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
