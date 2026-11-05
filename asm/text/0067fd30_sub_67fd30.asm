.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z6InvertRK7CMatrix:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld14ClearScanCodesEv:near
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CMatrixD2Ev:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _eh_handler_67fd30:near
extern _floor:near
extern sub_67a890:near
extern sub_67de10:near
extern unk_85862c:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_c19530:byte
extern unk_c1953c:byte
extern unk_c19544:byte
public sub_67fd30
public loc_67fd59
public loc_67fd71
public loc_67fdad
public loc_67fdb6
public loc_67fdc2
public loc_67fdc5
public loc_67fed9
public loc_67fee7
public loc_67ff00
public loc_67ff32
public loc_67ff36
public loc_67ff4a
public loc_67ff58
public loc_680005
public loc_680025
public loc_68003c
public loc_680055
public loc_68006a
public loc_68009d
public loc_6800d1
public loc_6800e6
public loc_6800ed
public loc_6800f4
public loc_680109
public loc_680140
public loc_68019f
public loc_6801a2
public loc_6801b1
public loc_6801b3
.text segment byte public use32 'CODE'
sub_67fd30:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_67fd30
push eax
mov eax, dword ptr ds:[unk_c19544]
mov dword ptr fs:[0], esp
sub esp, 084h
test eax, eax
jne short loc_67fd59
call near ptr sub_67a890
loc_67fd59:
push ebx
push ebp
mov ebp, dword ptr [esp + 09Ch]
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
push esi
push edi
lea eax, [ecx + 030h]
jne short loc_67fd71
lea eax, [ebp + 4]
loc_67fd71:
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 0C0h]
test eax, eax
mov dword ptr [esp + 014h], edx
je short loc_67fdb6
test ecx, ecx
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
je short loc_67fdad
fstp dword ptr [ecx + 030h]
mov ecx, dword ptr [ebp + 014h]
fstp dword ptr [ecx + 034h]
mov edx, dword ptr [ebp + 014h]
fstp dword ptr [edx + 038h]
jmp short loc_67fdb6
loc_67fdad:
fstp dword ptr [ebp + 4]
fstp dword ptr [ebp + 8]
fstp dword ptr [ebp + 0Ch]
loc_67fdb6:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_67fdc2
add eax, 030h
jmp short loc_67fdc5
loc_67fdc2:
lea eax, [ebp + 4]
loc_67fdc5:
mov edx, dword ptr [eax]
mov esi, dword ptr [esp + 0A8h]
mov ecx, esi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [ebp + 014h]
fld dword ptr [eax + 018h]
push offset unk_c19530
fmul dword ptr ds:[unk_85862c]
lea ecx, [esp + 044h]
fld dword ptr [eax + 014h]
xor ebx, ebx
fmul dword ptr ds:[unk_85862c]
mov dword ptr [esp + 030h], ebx
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [esi]
fstp dword ptr [esi]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
mov eax, dword ptr [ebp + 014h]
push eax
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 04Ch]
fsub dword ptr ds:[unk_c1953c]
add esp, 4
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 04Ch]
fsub dword ptr ds:[unk_c1953c]
mov dword ptr [esp + 030h], eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr ds:[unk_c1953c]
fadd dword ptr [esp + 048h]
mov edi, eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr ds:[unk_c1953c]
fadd dword ptr [esp + 04Ch]
mov dword ptr [esp + 038h], eax
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
db 066h,081h,03Dh ; cmp word ptr [0xb7cd78], 0xffff
dd offset _ZN6CWorld19ms_nCurrentScanCodeE
db 0FFh,0FFh
mov dword ptr [esp + 024h], eax
jae short loc_67fed9
inc word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
jmp short loc_67fee7
loc_67fed9:
call near ptr _ZN6CWorld14ClearScanCodesEv
mov word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE], 1
loc_67fee7:
cmp edi, dword ptr [esp + 024h]
mov dword ptr [esp + 034h], edi
jg near ptr loc_68006a
mov ebx, dword ptr [esp + 0B8h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_67ff00:
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 030h]
mov ecx, edx
cmp ecx, eax
mov dword ptr [esp + 01Ch], edx
jg near ptr loc_680055
xor ecx, ecx
test edi, edi
setle cl
mov eax, edi
and eax, 0Fh
dec ecx
and ecx, edi
shl eax, 4
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 03Ch], eax
jmp short loc_67ff36
loc_67ff32:
mov edx, dword ptr [esp + 01Ch]
loc_67ff36:
xor ecx, ecx
test edx, edx
setle cl
dec ecx
and ecx, edx
cmp ecx, 077h
jl short loc_67ff4a
mov ecx, 077h
loc_67ff4a:
mov eax, dword ptr [esp + 038h]
cmp eax, 077h
jl short loc_67ff58
mov eax, 077h
loc_67ff58:
imul eax, eax, 078h
add eax, ecx
lea ecx, [eax*8 + _ZN6CWorld11ms_aSectorsE]
mov eax, edx
mov edx, dword ptr [esp + 03Ch]
and eax, 0Fh
add eax, edx
mov edx, dword ptr [esp + 0B4h]
lea edi, [eax + eax*2]
mov eax, dword ptr [esp + 0BCh]
push eax
mov eax, dword ptr [esp + 0B4h]
push ebx
push edx
mov edx, dword ptr [esp + 0B8h]
push eax
push edx
push esi
push ebp
push ecx
lea edi, [edi*4 + _ZN6CWorld17ms_aRepeatSectorsE]
call near ptr sub_67de10
mov ecx, dword ptr [esp + 0D4h]
mov edx, dword ptr [esp + 0D0h]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esp + 0DCh]
push eax
mov eax, dword ptr [esp + 0D0h]
push ebx
push ecx
push edx
push eax
push esi
lea ecx, [edi + 8]
push ebp
push ecx
call near ptr sub_67de10
add esp, 040h
test eax, eax
jne short loc_680005
mov edx, dword ptr [esp + 0BCh]
mov eax, dword ptr [esp + 0B4h]
mov ecx, dword ptr [esp + 0B0h]
push edx
mov edx, dword ptr [esp + 0B0h]
push ebx
push eax
push ecx
push edx
push esi
push ebp
push edi
call near ptr sub_67de10
add esp, 020h
loc_680005:
mov ecx, dword ptr [esp + 020h]
cmp ecx, 1
je near ptr loc_6800ed
cmp eax, 1
je near ptr loc_6800ed
test eax, eax
je short loc_680025
mov dword ptr [esp + 020h], eax
mov ecx, eax
loc_680025:
test ecx, ecx
je short loc_68003c
test bl, bl
jne short loc_68009d
mov al, byte ptr [esp + 0BCh]
test al, al
jne short loc_68009d
mov dword ptr [esp + 02Ch], ecx
loc_68003c:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 030h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
jle near ptr loc_67ff32
mov edi, dword ptr [esp + 034h]
loc_680055:
mov eax, dword ptr [esp + 024h]
inc edi
cmp edi, eax
mov dword ptr [esp + 034h], edi
jle near ptr loc_67ff00
mov ebx, dword ptr [esp + 02Ch]
loc_68006a:
mov eax, dword ptr [esp + 0C0h]
test eax, eax
je near ptr loc_680109
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_6800f4
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [ebp + 014h]
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [ebp + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 038h], edx
jmp short loc_680109
loc_68009d:
mov eax, dword ptr [esp + 0C0h]
test eax, eax
je short loc_6800e6
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_6800d1
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [ebp + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 034h], edx
mov eax, dword ptr [ebp + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 038h], edx
mov eax, ecx
jmp near ptr loc_6801b3
loc_6800d1:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ebp + 4], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [ebp + 8], edx
mov dword ptr [ebp + 0Ch], eax
loc_6800e6:
mov eax, ecx
jmp near ptr loc_6801b3
loc_6800ed:
xor eax, eax
jmp near ptr loc_6801b3
loc_6800f4:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [ebp + 4], eax
mov dword ptr [ebp + 8], ecx
mov dword ptr [ebp + 0Ch], edx
loc_680109:
test ebx, ebx
je near ptr loc_6801b1
mov al, byte ptr [ebx + 036h]
and al, 7
cmp al, 1
jbe near ptr loc_6801b1
cmp al, 5
jae near ptr loc_6801b1
mov eax, dword ptr [ebx + 014h]
test eax, eax
jne short loc_680140
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_680140:
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [esp + 050h]
push ecx
call near ptr _Z6InvertRK7CMatrix
push esi
push eax
lea edx, [esp + 020h]
push edx
mov dword ptr [esp + 0B0h], 0
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esi], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [eax + 8]
add esp, 014h
lea ecx, [esp + 04Ch]
mov dword ptr [esi + 8], eax
mov dword ptr [esp + 09Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_68019f
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
jmp short loc_6801a2
loc_68019f:
fld dword ptr [ebx + 010h]
loc_6801a2:
mov eax, dword ptr [esp + 0ACh]
fld dword ptr [eax]
fsub st(0), st(1)
fstp dword ptr [eax]
fstp st(0)
loc_6801b1:
mov eax, ebx
loc_6801b3:
mov ecx, dword ptr [esp + 094h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 090h
ret
db 090h,090h,090h,090h
.text ends
end
