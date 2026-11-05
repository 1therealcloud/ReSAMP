.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _RwFreeListForAllUsed
public loc_801eb6
public loc_801eba
public loc_801eff
public loc_801f0e
public loc_801f48
public loc_801f52
public loc_801f5b
public loc_801f84
.text segment byte public use32 'CODE'
_RwFreeListForAllUsed:
sub esp, 0Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
push edi
mov esi, dword ptr [ebp + 010h]
mov ebx, dword ptr [ebp + 8]
lea eax, [ebp + 010h]
mov dword ptr [esp + 020h], esi
cmp esi, eax
jne short loc_801eba
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_801eb6:
mov esi, dword ptr [esp + 020h]
loc_801eba:
mov eax, dword ptr ds:[_RwEngineInstance]
push 010000h
push ebx
call dword ptr [eax + 0134h]
add esp, 8
mov dword ptr [esp + 014h], eax
test eax, eax
je near ptr loc_801f84
mov ecx, ebx
add esi, 8
mov edx, ecx
mov edi, eax
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 020h]
xor edi, edi
test ebx, ebx
mov esi, dword ptr [ecx]
mov dword ptr [esp + 018h], esi
jbe short loc_801f5b
loc_801eff:
xor edx, edx
mov dl, byte ptr [edi + eax*1]
test edx, edx
mov dword ptr [esp + 010h], edx
je short loc_801f52
xor esi, esi
loc_801f0e:
mov eax, 080h
mov ecx, esi
sar eax, cl
db 084h,0C2h ; test dl, al
je short loc_801f48
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 020h]
push ecx
lea ecx, [eax + edx*1]
dec eax
not eax
lea edx, [ecx + ebx*1 + 7]
and edx, eax
lea eax, [esi + edi*8]
imul eax, dword ptr [ebp]
add edx, eax
push edx
call dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 018h]
add esp, 8
loc_801f48:
inc esi
cmp esi, 8
jb short loc_801f0e
mov eax, dword ptr [esp + 014h]
loc_801f52:
inc edi
cmp edi, ebx
jb short loc_801eff
mov esi, dword ptr [esp + 018h]
loc_801f5b:
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
lea eax, [ebp + 010h]
add esp, 4
cmp esi, eax
mov dword ptr [esp + 020h], esi
jne near ptr loc_801eb6
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_801f84:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0Ch
ret
db 090h,090h
.text ends
end
