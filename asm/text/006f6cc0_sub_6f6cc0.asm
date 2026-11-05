.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern _tracksDatLineCount_iNumberOfTrackNodes:byte
extern fOne:byte
extern fRailTrackOneLength:byte
extern fZero:byte
extern pTrackNodes:byte
extern sub_6f5f80:near
extern unk_858b3c:byte
extern unk_858b8c:byte
extern unk_858c48:byte
extern unk_858cdc:byte
extern unk_858f10:byte
extern unk_859040:byte
extern unk_872490:byte
public sub_6f6cc0
public loc_6f6cf0
public loc_6f6d7e
public loc_6f6d81
public loc_6f6f40
public loc_6f6f6d
public loc_6f6ff4
public loc_6f6ff6
public loc_6f7059
public loc_6f705b
public loc_6f707b
public loc_6f707f
.text segment byte public use32 'CODE'
sub_6f6cc0:
sub esp, 050h
push ebx
push esi
mov esi, ecx
movzx eax, byte ptr [esi + 05C0h]
mov ecx, dword ptr [eax*4 + _tracksDatLineCount_iNumberOfTrackNodes]
xor ebx, ebx
cmp ecx, ebx
jle near ptr loc_6f707f
push ebp
mov dword ptr [esp + 010h], ebx
push edi
jmp short loc_6f6cf0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_6f6cf0:
movzx ecx, byte ptr [esi + 05C0h]
lea eax, [ebx + 1]
mov dword ptr [esp + 020h], eax
shl ecx, 2
cdq
idiv dword ptr [ecx + _tracksDatLineCount_iNumberOfTrackNodes]
mov eax, dword ptr [ecx + pTrackNodes]
mov ecx, dword ptr [esp + 014h]
movsx edi, word ptr [ecx + eax*1]
add ecx, eax
mov dword ptr [esp + 018h], edi
movsx edi, word ptr [ecx + 2]
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], edi
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 024h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 028h]
lea edi, [edx + edx*4]
shl edi, 1
movsx ebp, word ptr [edi + eax*1]
movsx eax, word ptr [edi + eax*1 + 2]
mov dword ptr [esp + 018h], ebp
fild dword ptr [esp + 018h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 030h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 034h]
je short loc_6f6d7e
add eax, 030h
jmp short loc_6f6d81
loc_6f6d7e:
lea eax, [esi + 4]
loc_6f6d81:
fld dword ptr [esp + 024h]
mov ebp, dword ptr [eax]
fsub dword ptr [esp + 030h]
mov dword ptr [esp + 03Ch], ebp
fld dword ptr [esp + 028h]
mov ebp, dword ptr [eax + 4]
fsub dword ptr [esp + 034h]
mov dword ptr [esp + 040h], ebp
fld st(0)
mov eax, dword ptr [eax + 8]
fmul st(0), st(1)
mov dword ptr [esp + 044h], eax
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 024h]
fst dword ptr [esp + 018h]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 028h]
fst dword ptr [esp + 01Ch]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 028h]
fmul st(0), st(2)
fxch st(1)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
fdivp st(1), st(0)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 041h
jne near ptr loc_6f6f40
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_872490]
fnstsw ax
test ah, 5
jp near ptr loc_6f6f40
fld dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 054h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[fZero]
fld dword ptr [esp + 054h]
fadd dword ptr [esp + 024h]
fstp dword ptr [esp + 048h]
fxch st(1)
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 03Ch]
fld dword ptr [esp + 04Ch]
fsub dword ptr [esp + 040h]
fxch st(2)
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fxch st(3)
fstp st(1)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jnp near ptr loc_6f6f6d
call near ptr sub_6f5f80
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov cl, al
and cl, 0Fh
movzx edx, cl
movzx ecx, byte ptr [esi + 05C0h]
mov dword ptr [esp + 01Ch], edx
mov ecx, dword ptr [ecx*4 + pTrackNodes]
shr al, 4
fild dword ptr [esp + 01Ch]
movzx eax, al
fmul dword ptr ds:[unk_858f10]
mov dword ptr [esp + 01Ch], eax
fld dword ptr ds:[fOne]
fsub st(0), st(2)
add ecx, edi
fmulp st(1), st(0)
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858f10]
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 018h]
fstp st(0)
call near ptr sub_6f5f80
fld dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov dl, al
and dl, 0Fh
movzx ecx, dl
mov dword ptr [esp + 01Ch], ecx
shr al, 4
movzx edx, al
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], edx
fmul dword ptr ds:[unk_858f10]
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fmulp st(1), st(0)
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858f10]
fmul st(0), st(2)
faddp st(1), st(0)
fsub dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esi + 012Ch]
fstp st(0)
loc_6f6f40:
movzx eax, byte ptr [esi + 05C0h]
mov edx, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 020h]
mov ecx, dword ptr [eax*4 + _tracksDatLineCount_iNumberOfTrackNodes]
add edx, 0Ah
cmp ebx, ecx
mov dword ptr [esp + 014h], edx
jl near ptr loc_6f6cf0
pop edi
pop ebp
pop esi
pop ebx
add esp, 050h
ret
loc_6f6f6d:
movzx ecx, byte ptr [esi + 05C0h]
shl ecx, 2
mov eax, dword ptr [ecx + pTrackNodes]
lea edi, [ebx + ebx*4]
movzx edi, word ptr [eax + edi*2 + 6]
lea edx, [edx + edx*4]
movzx eax, word ptr [eax + edx*2 + 6]
movsx edx, word ptr [esi + 022h]
mov dword ptr [esp + 020h], edi
fild dword ptr [esp + 020h]
mov dword ptr [esp + 020h], eax
fmul dword ptr ds:[unk_859040]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_859040]
fsub st(0), st(1)
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fst dword ptr [esi + 05A8h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
fcom dword ptr ds:[fZero]
fst dword ptr [esi + 05A8h]
fnstsw ax
test ah, 5
jp short loc_6f6ff4
fadd dword ptr [ecx + fRailTrackOneLength]
fstp dword ptr [esi + 05A8h]
jmp short loc_6f6ff6
loc_6f6ff4:
fstp st(0)
loc_6f6ff6:
fld dword ptr [esi + 04Ch]
mov ecx, dword ptr [esi + 044h]
fld st(0)
mov dword ptr [esp + 018h], ecx
fmul st(0), st(1)
fld dword ptr [esi + 048h]
fstp st(2)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fsqrt
fstp st(1)
fst dword ptr [esi + 05A4h]
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 028h]
fmul dword ptr [esi + 048h]
fld dword ptr [esi + 04Ch]
fmul dword ptr ds:[fZero]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6f7059
mov al, 1
jmp short loc_6f705b
loc_6f7059:
xor al, al
loc_6f705b:
mov dl, byte ptr [esi + 05B8h]
shr dl, 6
and dl, 1
xor dl, al
jne short loc_6f707b
pop edi
fchs
pop ebp
fstp dword ptr [esi + 05A4h]
pop esi
pop ebx
add esp, 050h
ret
loc_6f707b:
pop edi
fstp st(0)
pop ebp
loc_6f707f:
pop esi
pop ebx
add esp, 050h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
