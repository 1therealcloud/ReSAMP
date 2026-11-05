.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK7CEntity13GetIsTouchingERK7CVectorf:near
extern _ZNK7CEntity14GetBoundCentreER7CVector:near
extern __ftol2:near
extern _floor:near
extern sub_4185c0:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_c0fd00:byte
extern unk_c10280:byte
public _ZN11CPopulation21TestSafeForRealObjectEP12CDummyObject
public loc_6123c9
public loc_6123cc
public loc_612400
public loc_612403
public loc_61242d
public loc_612435
public loc_612441
public loc_612444
public loc_612479
public loc_61247c
public loc_6124a5
public loc_6124a7
public loc_6124b3
public loc_6124b6
public loc_6124ef
public loc_6124f2
public loc_61251c
public loc_612520
public loc_61252c
public loc_61252f
public loc_612564
public loc_612567
public loc_612592
public loc_612596
public loc_6125c7
public loc_6125e0
public loc_612600
public loc_612620
public loc_612671
public loc_61268e
public loc_6126bf
public loc_6126cb
public loc_6126e0
public loc_6126f1
public loc_6126fb
.text segment byte public use32 'CODE'
_ZN11CPopulation21TestSafeForRealObjectEP12CDummyObject:
sub esp, 02Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 040h]
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, dword ptr [ecx + 014h]
mov dword ptr [esp + 028h], ebx
je short loc_6123c9
add eax, 030h
jmp short loc_6123cc
loc_6123c9:
lea eax, [edi + 4]
loc_6123cc:
fld dword ptr [eax]
sub esp, 8
fsub dword ptr [ebx + 024h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_61242d
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_612400
add eax, 030h
jmp short loc_612403
loc_612400:
lea eax, [edi + 4]
loc_612403:
fld dword ptr [eax]
sub esp, 8
fsub dword ptr [ebx + 024h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 018h], eax
jmp short loc_612435
loc_61242d:
mov dword ptr [esp + 018h], 0
loc_612435:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_612441
add eax, 030h
jmp short loc_612444
loc_612441:
lea eax, [edi + 4]
loc_612444:
fld dword ptr [eax + 4]
sub esp, 8
fsub dword ptr [ebx + 024h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
test eax, eax
jle short loc_6124a5
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_612479
add eax, 030h
jmp short loc_61247c
loc_612479:
lea eax, [edi + 4]
loc_61247c:
fld dword ptr [eax + 4]
sub esp, 8
fsub dword ptr [ebx + 024h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov esi, eax
jmp short loc_6124a7
loc_6124a5:
xor esi, esi
loc_6124a7:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6124b3
add eax, 030h
jmp short loc_6124b6
loc_6124b3:
lea eax, [edi + 4]
loc_6124b6:
fld dword ptr [ebx + 024h]
sub esp, 8
fadd dword ptr [eax]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov ebp, 078h
cmp eax, ebp
jge short loc_61251c
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6124ef
add eax, 030h
jmp short loc_6124f2
loc_6124ef:
lea eax, [edi + 4]
loc_6124f2:
fld dword ptr [ebx + 024h]
sub esp, 8
fadd dword ptr [eax]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 010h], eax
jmp short loc_612520
loc_61251c:
mov dword ptr [esp + 010h], ebp
loc_612520:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_61252c
add eax, 030h
jmp short loc_61252f
loc_61252c:
lea eax, [edi + 4]
loc_61252f:
fld dword ptr [eax + 4]
sub esp, 8
fadd dword ptr [ebx + 024h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp eax, ebp
jge short loc_612592
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_612564
add eax, 030h
jmp short loc_612567
loc_612564:
lea eax, [edi + 4]
loc_612567:
fld dword ptr [eax + 4]
sub esp, 8
fadd dword ptr [ebx + 024h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
mov dword ptr [esp + 014h], eax
jmp short loc_612596
loc_612592:
mov dword ptr [esp + 014h], ebp
loc_612596:
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 024h]
lea eax, [esp + 030h]
push eax
mov ecx, edi
mov dword ptr [esp + 028h], edx
call near ptr _ZNK7CEntity14GetBoundCentreER7CVector
test byte ptr ds:[unk_c10280], 1
jne short loc_6125c7
or dword ptr ds:[unk_c10280], 1
loc_6125c7:
cmp esi, dword ptr [esp + 014h]
mov ebx, esi
mov dword ptr [esp + 020h], ebx
jg near ptr loc_6126f1
jmp short loc_6125e0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6125e0:
mov eax, dword ptr [esp + 018h]
cmp eax, dword ptr [esp + 010h]
mov ecx, eax
mov dword ptr [esp + 01Ch], ecx
jg near ptr loc_6126e0
and ebx, 0Fh
shl ebx, 4
mov dword ptr [esp + 02Ch], ebx
mov edi, edi
loc_612600:
mov eax, ecx
and eax, 0Fh
add eax, ebx
lea eax, [eax + eax*2]
mov ebp, dword ptr [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
test ebp, ebp
lea eax, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
je near ptr loc_6126cb
loc_612620:
mov esi, dword ptr [ebp]
mov cx, word ptr [esi + 02Ch]
cmp cx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
mov ebp, dword ptr [ebp + 4]
je near ptr loc_6126bf
mov edx, dword ptr [esp + 024h]
push edx
lea eax, [esp + 034h]
push eax
mov ecx, esi
call near ptr _ZNK7CEntity13GetIsTouchingERK7CVectorf
test al, al
je short loc_6126bf
mov eax, dword ptr [esi + 014h]
test eax, eax
mov cx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
mov word ptr [esi + 02Ch], cx
jne short loc_612671
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_612671:
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, dword ptr [esi + 014h]
jne short loc_61268e
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_61268e:
mov edi, dword ptr [edi + 014h]
push 0
push 0
push 0
push offset unk_c0fd00
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esp + 038h]
push eax
push ebx
push ecx
push edi
call near ptr sub_4185c0
add esp, 020h
test eax, eax
jg short loc_6126fb
mov edi, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 02Ch]
loc_6126bf:
test ebp, ebp
jne near ptr loc_612620
mov ecx, dword ptr [esp + 01Ch]
loc_6126cb:
mov eax, dword ptr [esp + 010h]
inc ecx
cmp ecx, eax
mov dword ptr [esp + 01Ch], ecx
jle near ptr loc_612600
mov ebx, dword ptr [esp + 020h]
loc_6126e0:
mov eax, dword ptr [esp + 014h]
inc ebx
cmp ebx, eax
mov dword ptr [esp + 020h], ebx
jle near ptr loc_6125e0
loc_6126f1:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 02Ch
ret
loc_6126fb:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
