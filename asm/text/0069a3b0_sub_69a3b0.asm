.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
public sub_69a3b0
public loc_69a3d3
public loc_69a3fe
public loc_69a405
public loc_69a41b
.text segment byte public use32 'CODE'
sub_69a3b0:
mov dword ptr [ecx], 0
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [edi + 8]
test edx, edx
je short loc_69a405
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
mov ebx, edx
push esi
imul ebx, ebx, 07C4h
loc_69a3d3:
mov eax, dword ptr [edi + 4]
dec edx
sub ebx, 07C4h
test byte ptr [edx + eax*1], 080h
jne short loc_69a3fe
mov eax, dword ptr [edi]
add eax, ebx
je short loc_69a3fe
cmp dword ptr [eax + 0598h], ebp
jne short loc_69a3fe
mov esi, dword ptr [ecx]
cmp esi, 01Eh
jge short loc_69a3fe
mov dword ptr [ecx + esi*4 + 4], eax
inc dword ptr [ecx]
loc_69a3fe:
test edx, edx
jne short loc_69a3d3
pop esi
pop ebp
pop ebx
loc_69a405:
mov eax, dword ptr [ecx]
cmp eax, 01Eh
jge short loc_69a41b
lea edi, [ecx + eax*4 + 4]
mov ecx, 01Eh
sub ecx, eax
xor eax, eax
rep stosd
loc_69a41b:
pop edi
ret 4
db 090h
.text ends
end
