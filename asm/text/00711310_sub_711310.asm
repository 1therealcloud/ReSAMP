.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_c6a168:byte
extern unk_c6a16c:byte
public sub_711310
public loc_711322
public loc_711340
public loc_711358
public loc_711364
public loc_711370
public loc_71138c
.text segment byte public use32 'CODE'
sub_711310:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
xor ebx, ebx
cmp ecx, ebx
je short loc_711322
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_711322:
mov eax, dword ptr [esi + 010h]
cmp eax, ebx
mov dword ptr [esi], ebx
mov byte ptr [esi + 6], bl
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 8], ebx
je short loc_711340
push eax
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
mov dword ptr [esi + 010h], ebx
loc_711340:
mov eax, dword ptr [esi + 018h]
cmp eax, ebx
jne short loc_711358
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
mov dword ptr ds:[unk_c6a16c], eax
je short loc_711370
mov dword ptr [eax + 018h], ebx
jmp short loc_711370
loc_711358:
mov ecx, dword ptr [esi + 014h]
cmp ecx, ebx
jne short loc_711364
mov dword ptr [eax + 014h], ebx
jmp short loc_711370
loc_711364:
mov dword ptr [ecx + 018h], eax
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [eax + 014h], ecx
loc_711370:
mov edx, dword ptr ds:[unk_c6a168]
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 018h], ebx
mov dword ptr ds:[unk_c6a168], esi
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_71138c
mov dword ptr [eax + 018h], esi
loc_71138c:
pop esi
pop ebx
ret
db 090h
.text ends
end
