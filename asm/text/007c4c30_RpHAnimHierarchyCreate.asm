.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtAnimInterpolatorCreate:near
extern _RwEngineInstance:byte
extern unk_c9b8cc:byte
public _RpHAnimHierarchyCreate
public loc_7c4c9e
public loc_7c4ca4
public loc_7c4cda
public loc_7c4cde
public loc_7c4cfa
public loc_7c4d12
public loc_7c4d1e
.text segment byte public use32 'CODE'
_RpHAnimHierarchyCreate:
mov eax, dword ptr ds:[unk_c9b8cc]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push esi
push edi
push 03011Eh
push eax
call dword ptr [ecx + 0144h]
mov edx, dword ptr [esp + 028h]
mov edi, dword ptr [esp + 018h]
push edx
push edi
mov esi, eax
call near ptr _RtAnimInterpolatorCreate
mov dword ptr [esi + 020h], eax
mov eax, dword ptr [esp + 02Ch]
add esp, 010h
xor ebx, ebx
test al, 2
mov dword ptr [esi], eax
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 014h], ebx
jne short loc_7c4c9e
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, edi
shl eax, 6
add eax, 0Fh
push 03011Eh
push eax
call dword ptr [ecx + 0134h]
lea edx, [eax + 0Fh]
add esp, 8
and edx, 0FFFFFFF0h
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 8], edx
jmp short loc_7c4ca4
loc_7c4c9e:
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
loc_7c4ca4:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov eax, edi
shl eax, 4
push 03011Eh
push eax
call dword ptr [ecx + 0134h]
add esp, 8
xor ecx, ecx
cmp edi, ebx
mov dword ptr [esi + 010h], eax
jle short loc_7c4d1e
mov edx, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 018h]
xor eax, eax
sub ebx, edx
push ebp
mov dword ptr [esp + 024h], ebx
jmp short loc_7c4cde
loc_7c4cda:
mov ebx, dword ptr [esp + 024h]
loc_7c4cde:
mov ebp, dword ptr [esi + 010h]
mov dword ptr [eax + ebp*1 + 0Ch], 0
mov ebp, dword ptr [esp + 01Ch]
test ebp, ebp
je short loc_7c4cfa
mov ebp, dword ptr [esi + 010h]
mov ebx, dword ptr [ebx + edx*1]
mov dword ptr [eax + ebp*1], ebx
loc_7c4cfa:
mov ebx, dword ptr [esi + 010h]
mov dword ptr [eax + ebx*1 + 4], ecx
mov ebx, dword ptr [esp + 018h]
test ebx, ebx
je short loc_7c4d12
mov ebx, dword ptr [esi + 010h]
mov ebp, dword ptr [edx]
mov dword ptr [eax + ebx*1 + 8], ebp
loc_7c4d12:
inc ecx
add edx, 4
add eax, 010h
cmp ecx, edi
jl short loc_7c4cda
pop ebp
loc_7c4d1e:
mov dword ptr [esi + 018h], esi
mov eax, esi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
