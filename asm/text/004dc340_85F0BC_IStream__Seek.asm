.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__SetFilePointer@16:byte
public _85F0BC_IStream__Seek
public loc_4dc368
public loc_4dc36d
public loc_4dc396
.text segment byte public use32 'CODE'
_85F0BC_IStream__Seek:
mov ecx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
mov edx, ecx
sub edx, 0
mov eax, edi
je short loc_4dc368
sub edx, 2
jne short loc_4dc36d
mov eax, dword ptr [esi + 018h]
add eax, dword ptr [esi + 014h]
sub eax, edi
xor ecx, ecx
jmp short loc_4dc36d
loc_4dc368:
mov eax, dword ptr [esi + 014h]
add eax, edi
loc_4dc36d:
push ecx
push 0
push eax
mov eax, dword ptr [esi + 4]
push eax
call dword ptr ds:[__imp__SetFilePointer@16]
mov edi, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 010h], eax
sub eax, edi
test ecx, ecx
je short loc_4dc396
xor edx, edx
mov esi, ecx
mov dword ptr [esi], edx
mov dword ptr [esi + 4], edx
mov dword ptr [ecx], eax
loc_4dc396:
pop edi
xor eax, eax
pop esi
ret 014h
db 090h,090h,090h
.text ends
end
