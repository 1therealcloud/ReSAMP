.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZmlRK7CMatrixRK7CVector:near
extern g_BreakablePlugin:byte
extern sub_59d570:near
extern sub_59d7f0:near
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858c84:byte
public sub_59e750
public loc_59e822
public loc_59e8cf
public loc_59e975
public loc_59e98b
public loc_59e997
.text segment byte public use32 'CODE'
sub_59e750:
sub esp, 050h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 064h]
mov ebp, dword ptr [edi + 018h]
test ebp, ebp
mov esi, ecx
je near ptr loc_59e997
cmp byte ptr [ebp], 1
jne near ptr loc_59e997
mov ebx, dword ptr [ebp + 018h]
mov edx, dword ptr ds:[g_BreakablePlugin]
mov eax, dword ptr [ebx + edx*1]
add ebx, edx
test eax, eax
je near ptr loc_59e997
mov ecx, dword ptr [esp + 070h]
push ecx
push eax
mov ecx, esi
call near ptr sub_59d7f0
mov edx, dword ptr [ebp + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [esp + 06Ch]
add esp, 4
mov ebp, eax
mov eax, dword ptr [esp + 06Ch]
push eax
push ecx
push ebp
mov ecx, esi
call near ptr sub_59d570
mov dl, byte ptr [esp + 070h]
mov byte ptr [esi], dl
mov byte ptr [esi + 1], 1
mov dword ptr [esi + 0Ch], 0
mov eax, dword ptr [edi + 0160h]
mov cl, byte ptr [eax + 04Ch]
mov byte ptr [esi + 2], cl
mov edx, dword ptr [edi + 01Ch]
shr edx, 0Eh
and dl, 1
mov byte ptr [esi + 3], dl
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax]
add ebp, 030h
test ecx, ecx
jne short loc_59e822
mov ecx, dword ptr [ebp]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [ebp + 4]
movsx ecx, word ptr [edi + 022h]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [edx + 014h]
fld dword ptr [esp + 018h]
fadd dword ptr [eax + 8]
fadd dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 018h]
jmp near ptr loc_59e8cf
loc_59e822:
movsx ecx, word ptr [edi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
mov ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 020h], edx
add eax, 0Ch
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 4]
fsub dword ptr [esp + 01Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], ecx
fmul dword ptr ds:[unk_858b8c]
mov edi, dword ptr [edi + 014h]
mov dword ptr [esp + 030h], edx
lea eax, [esp + 010h]
fadd dword ptr [esp + 01Ch]
push eax
lea ecx, [esp + 02Ch]
push edi
fstp dword ptr [esp + 018h]
push ecx
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 030h]
fadd dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 024h]
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 018h], edx
loc_59e8cf:
push 0
push 0
push 0
push 0
push 0
push 0
push 1
lea eax, [esp + 080h]
push eax
lea ecx, [esp + 054h]
push ecx
lea edx, [esp + 034h]
push 0C47A0000h
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_59e975
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [esp + 044h]
lea ecx, [esi + 014h]
mov edx, ecx
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 048h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [edx + 8], eax
fld dword ptr [ecx]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_59e98b
fld dword ptr [esi + 018h]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_59e98b
fld dword ptr [esi + 01Ch]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jp short loc_59e98b
pop edi
mov dword ptr [esi + 018h], 0
mov dword ptr [esi + 01Ch], 03F800000h
pop esi
pop ebp
mov dword ptr [ecx], 0
mov al, 1
pop ebx
add esp, 050h
ret 010h
loc_59e975:
xor eax, eax
mov dword ptr [esi + 010h], 0C47A0000h
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], 03F800000h
loc_59e98b:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 050h
ret 010h
loc_59e997:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 050h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
