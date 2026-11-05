.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTheCarGenerators19RemoveCarGeneratorsEh:near
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools16ms_pBuildingPoolE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN9CIplStore8ms_pPoolE:byte
public _ZN9CIplStore9RemoveIplEi
public loc_404b3d
public loc_404b44
public loc_404b76
public loc_404ba8
public loc_404bb4
public loc_404bc0
public loc_404bec
public loc_404c01
public loc_404c0f
public loc_404c20
public loc_404c4e
public loc_404c5a
.text segment byte public use32 'CODE'
_ZN9CIplStore9RemoveIplEi:
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
mov ecx, dword ptr [eax + 4]
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 014h]
cmp byte ptr [ebx + ecx*1], 0
push ebp
push esi
push edi
jns short loc_404b3d
xor ebx, ebx
jmp short loc_404b44
loc_404b3d:
mov ecx, dword ptr [eax]
imul ebx, ebx, 034h
add ebx, ecx
loc_404b44:
mov edx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
movsx edi, word ptr [ebx + 022h]
mov ecx, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov dword ptr [esp + 018h], edx
movsx edx, word ptr [ebx + 024h]
cmp edi, edx
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], eax
mov byte ptr [ebx + 02Dh], 0
jg short loc_404bb4
mov ebp, edi
imul ebp, ebp, 038h
loc_404b76:
mov edx, dword ptr [ecx + 4]
test byte ptr [edi + edx*1], 080h
jne short loc_404ba8
mov esi, dword ptr [ecx]
add esi, ebp
je short loc_404ba8
movzx edx, byte ptr [esi + 02Eh]
cmp edx, dword ptr [esp + 020h]
jne short loc_404ba8
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
loc_404ba8:
movsx edx, word ptr [ebx + 024h]
inc edi
add ebp, 038h
cmp edi, edx
jle short loc_404b76
loc_404bb4:
mov ecx, dword ptr [eax + 8]
xor edi, edi
test ecx, ecx
jle short loc_404c0f
xor ebp, ebp
nop
loc_404bc0:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_404c01
mov esi, dword ptr [eax]
add esi, ebp
je short loc_404c01
movzx edx, byte ptr [esi + 02Eh]
cmp edx, dword ptr [esp + 020h]
jne short loc_404c01
mov eax, dword ptr [esi + 0170h]
test eax, eax
je short loc_404bec
push eax
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
loc_404bec:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
mov eax, dword ptr [esp + 010h]
loc_404c01:
mov ecx, dword ptr [eax + 8]
inc edi
add ebp, 019Ch
cmp edi, ecx
jl short loc_404bc0
loc_404c0f:
movsx edi, word ptr [ebx + 026h]
movsx ecx, word ptr [ebx + 028h]
cmp edi, ecx
jg short loc_404c5a
mov ebp, edi
imul ebp, ebp, 038h
loc_404c20:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [eax + 4]
cmp byte ptr [edi + edx*1], 0
js short loc_404c4e
mov esi, dword ptr [eax]
add esi, ebp
je short loc_404c4e
movzx eax, byte ptr [esi + 02Eh]
cmp eax, dword ptr [esp + 020h]
jne short loc_404c4e
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
loc_404c4e:
movsx eax, word ptr [ebx + 028h]
inc edi
add ebp, 038h
cmp edi, eax
jle short loc_404c20
loc_404c5a:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
jmp near ptr _ZN17CTheCarGenerators19RemoveCarGeneratorsEh
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
