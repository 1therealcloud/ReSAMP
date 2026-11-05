.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN11CPopulation11ManageDummyEP6CDummyRK7CVector:near
extern _ZN11CPopulation12ManageObjectEP7CObjectRK7CVector:near
extern _ZN11CPopulation9ManagePedEP4CPedRK7CVector:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
public _ZN11CPopulation16ManagePopulationEv
public loc_616220
public loc_616242
public loc_616251
public loc_616283
public loc_6162a1
public loc_6162a9
public loc_6162c0
public loc_6162e6
public loc_6162ea
.text segment byte public use32 'CODE'
_ZN11CPopulation16ManagePopulationEv:
sub esp, 01Ch
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov ecx, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
xor edx, edx
mov dl, byte ptr ds:[_ZN6CTimer14m_FrameCounterE]
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push esi
mov dword ptr [esp + 018h], eax
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push edi
and edx, 01Fh
push eax
mov dword ptr [esp + 018h], ecx
mov esi, edx
call near ptr _Z23FindPlayerCentreOfWorldi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], eax
movsx ebx, si
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [ebp + 8]
mov eax, ebx
imul eax, ecx
mov dword ptr [esp + 028h], edx
cdq
and edx, 01Fh
add eax, edx
mov esi, eax
lea eax, [ebx + 1]
mov dword ptr [esp + 01Ch], eax
imul eax, ecx
cdq
and edx, 01Fh
add eax, edx
mov edi, eax
sar esi, 5
sar edi, 5
add esp, 4
cmp esi, edi
jge short loc_616251
mov ecx, esi
imul ecx, ecx, 019Ch
mov dword ptr [esp + 010h], ecx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_616220:
mov edx, dword ptr [ebp + 4]
cmp byte ptr [esi + edx*1], 0
js short loc_616242
mov eax, dword ptr [ebp]
add eax, ecx
je short loc_616242
lea ecx, [esp + 020h]
push ecx
push eax
call near ptr _ZN11CPopulation12ManageObjectEP7CObjectRK7CVector
mov ecx, dword ptr [esp + 018h]
add esp, 8
loc_616242:
inc esi
add ecx, 019Ch
cmp esi, edi
mov dword ptr [esp + 010h], ecx
jl short loc_616220
loc_616251:
mov ebp, dword ptr [esp + 014h]
mov ecx, dword ptr [ebp + 8]
mov eax, ebx
imul eax, ecx
cdq
and edx, 01Fh
add eax, edx
mov esi, eax
mov eax, dword ptr [esp + 018h]
imul eax, ecx
cdq
and edx, 01Fh
add eax, edx
mov edi, eax
sar esi, 5
sar edi, 5
cmp esi, edi
jge short loc_6162a9
mov ebx, esi
imul ebx, ebx, 038h
loc_616283:
mov edx, dword ptr [ebp + 4]
cmp byte ptr [esi + edx*1], 0
js short loc_6162a1
mov eax, dword ptr [ebp]
add eax, ebx
je short loc_6162a1
lea ecx, [esp + 020h]
push ecx
push eax
call near ptr _ZN11CPopulation11ManageDummyEP6CDummyRK7CVector
add esp, 8
loc_6162a1:
inc esi
add ebx, 038h
cmp esi, edi
jl short loc_616283
loc_6162a9:
mov ebx, dword ptr [esp + 01Ch]
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_6162ea
mov edi, esi
imul edi, edi, 07C4h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6162c0:
mov edx, dword ptr [ebx + 4]
mov al, byte ptr [esi + edx*1 - 1]
dec esi
sub edi, 07C4h
test al, al
js short loc_6162e6
mov eax, dword ptr [ebx]
add eax, edi
je short loc_6162e6
lea ecx, [esp + 020h]
push ecx
push eax
call near ptr _ZN11CPopulation9ManagePedEP4CPedRK7CVector
add esp, 8
loc_6162e6:
test esi, esi
jne short loc_6162c0
loc_6162ea:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
