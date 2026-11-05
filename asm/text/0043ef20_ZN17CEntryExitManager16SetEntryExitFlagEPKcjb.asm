.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern strncasecmp:near
public _ZN17CEntryExitManager16SetEntryExitFlagEPKcjb
public loc_43ef40
public loc_43ef46
public loc_43ef76
public loc_43ef7e
public loc_43ef8d
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager16SetEntryExitFlagEPKcjb:
push ecx
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov eax, dword ptr [ecx + 8]
push edi
xor edi, edi
test eax, eax
mov dword ptr [esp + 4], eax
jle short loc_43ef8d
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
xor ebp, ebp
jmp short loc_43ef46
loc_43ef40:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
loc_43ef46:
mov eax, dword ptr [ecx + 4]
mov al, byte ptr [eax + edi*1]
test al, al
js short loc_43ef7e
mov esi, dword ptr [ecx]
mov ecx, dword ptr [esp + 018h]
push 8
push ecx
add esi, ebp
push esi
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
jne short loc_43ef7e
mov al, byte ptr [esp + 020h]
test al, al
je short loc_43ef76
or word ptr [esi + 030h], bx
jmp short loc_43ef7e
loc_43ef76:
mov edx, ebx
not edx
and word ptr [esi + 030h], dx
loc_43ef7e:
mov eax, dword ptr [esp + 010h]
inc edi
add ebp, 03Ch
cmp edi, eax
jl short loc_43ef40
pop esi
pop ebp
pop ebx
loc_43ef8d:
pop edi
pop ecx
ret
.text ends
end
