.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetFilePointer@16:byte
public _ZN13CAEDataStream4SeekEli
public loc_4dc275
public loc_4dc27e
public loc_4dc282
.text segment byte public use32 'CODE'
_ZN13CAEDataStream4SeekEli:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
mov eax, ecx
sub eax, 0
je short loc_4dc275
sub eax, 2
jne short loc_4dc27e
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 8]
add eax, edx
sub eax, ecx
xor ecx, ecx
jmp short loc_4dc282
loc_4dc275:
mov eax, dword ptr [esp + 8]
add eax, dword ptr [esi + 014h]
jmp short loc_4dc282
loc_4dc27e:
mov eax, dword ptr [esp + 8]
loc_4dc282:
push ecx
push 0
push eax
mov eax, dword ptr [esi + 4]
push eax
call dword ptr ds:[__imp__SetFilePointer@16]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esi + 010h], eax
sub eax, ecx
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
