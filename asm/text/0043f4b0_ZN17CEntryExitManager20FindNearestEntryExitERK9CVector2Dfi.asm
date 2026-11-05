.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNode14GetAllMatchingERK5CRectR18CPtrListSingleLink:near
extern _ZN17CEntryExitManager11mp_QuadTreeE:byte
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN18CPtrListSingleLink5FlushEv:near
extern _eh_handler_43f4b0:near
extern unk_858b8c:byte
public _ZN17CEntryExitManager20FindNearestEntryExitERK9CVector2Dfi
public loc_43f550
public loc_43f564
public loc_43f5ae
public loc_43f5b0
public loc_43f5fc
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager20FindNearestEntryExitERK9CVector2Dfi:
push -1
push offset _eh_handler_43f4b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 01Ch
push ebx
push esi
push edi
mov dword ptr [esp + 0Ch], 0
mov ebx, dword ptr [esp + 038h]
mov eax, dword ptr [ebx]
mov ecx, dword ptr [ebx + 4]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 03Ch]
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr ds:[_ZN17CEntryExitManager11mp_QuadTreeE]
lea edx, [esp + 0Ch]
fstp dword ptr [esp + 018h]
push edx
fld dword ptr [esp + 018h]
lea eax, [esp + 01Ch]
fsub dword ptr [esp + 040h]
push eax
mov dword ptr [esp + 038h], 0
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 044h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 044h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 044h]
call near ptr _ZN13CQuadTreeNode14GetAllMatchingERK5CRectR18CPtrListSingleLink
mov edx, dword ptr [esp + 0Ch]
xor edi, edi
test edx, edx
je near ptr loc_43f5fc
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_43f550:
mov ecx, dword ptr [edx]
mov eax, dword ptr [ecx + 038h]
test eax, eax
mov edx, dword ptr [edx + 4]
movzx esi, byte ptr [ecx + 032h]
je short loc_43f564
movzx esi, byte ptr [eax + 032h]
loc_43f564:
cmp esi, dword ptr [esp + 040h]
je short loc_43f5b0
fld dword ptr [ecx + 010h]
fadd dword ptr [ecx + 8]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [ecx + 014h]
fadd dword ptr [ecx + 0Ch]
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr [ebx + 4]
fld dword ptr [ebx]
fsub st(0), st(2)
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fsqrt
fcom dword ptr [esp + 03Ch]
fnstsw ax
test ah, 5
jp short loc_43f5ae
fstp dword ptr [esp + 03Ch]
mov edi, ecx
jmp short loc_43f5b0
loc_43f5ae:
fstp st(0)
loc_43f5b0:
test edx, edx
jne short loc_43f550
test edi, edi
je short loc_43f5fc
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
sub edi, dword ptr [ecx]
mov ecx, edi
mov eax, 088888889h
imul ecx
add edx, ecx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
lea ecx, [esp + 0Ch]
mov esi, edx
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN18CPtrListSingleLink5FlushEv
pop edi
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret
loc_43f5fc:
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN18CPtrListSingleLink5FlushEv
mov ecx, dword ptr [esp + 028h]
pop edi
pop esi
or eax, 0FFFFFFFFh
pop ebx
mov dword ptr fs:[0], ecx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
