.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile9PreRenderEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle20SetComponentRotationEP7RwFrameifb:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_6cfac0:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_859ef8:byte
public _ZN8CTrailer9PreRenderEv
public loc_6cfb90
public loc_6cfbd6
public loc_6cfc28
public loc_6cfc41
public loc_6cfc72
public loc_6cfcc7
public loc_6cfcf2
public loc_6cfd08
public loc_6cfd35
.text segment byte public use32 'CODE'
_ZN8CTrailer9PreRenderEv:
push -1
push offset _eh_handler_6cfac0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push esi
push edi
mov esi, ecx
call near ptr _ZN11CAutomobile9PreRenderEv
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov edi, dword ptr [eax + 02Ch]
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 05Ch], 0
mov ecx, dword ptr [esi + 0698h]
test ecx, ecx
mov dword ptr [esp + 068h], 0
je near ptr loc_6cfc41
cmp byte ptr [edi + 6], 4
jle near ptr loc_6cfc41
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6cfb90
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6cfb90
fld dword ptr [esi + 04Ch]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_6cfb90
fld dword ptr [esi + 050h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6cfb90
fld dword ptr [esi + 054h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6cfb90
fld dword ptr [esi + 058h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_6cfb90
mov al, byte ptr [esi + 0B8h]
test al, al
jne near ptr loc_6cfc41
loc_6cfb90:
add ecx, 010h
push 0
push ecx
lea ecx, [esp + 020h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
fld dword ptr [esi + 09E4h]
fadd dword ptr [esi + 09E0h]
mov eax, dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 04Ch]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 014h], eax
fcom dword ptr [esi + 09ECh]
fnstsw ax
test ah, 041h
jne short loc_6cfbd6
fstp st(0)
fld dword ptr [esi + 09ECh]
loc_6cfbd6:
mov eax, dword ptr [edi + 010h]
fld dword ptr [esp + 04Ch]
fdiv dword ptr [eax + 084h]
fld dword ptr [eax + 098h]
fsub dword ptr [eax + 088h]
fmulp st(2), st(0)
fxch st(1)
fadd dword ptr [eax + 088h]
fmul st(0), st(1)
fld dword ptr ds:[fOne]
fsub st(0), st(2)
fmul dword ptr [esi + 0898h]
fsubp st(1), st(0)
fst dword ptr [esp + 014h]
fstp st(1)
fcomp dword ptr [esi + 09E8h]
fnstsw ax
test ah, 041h
jne short loc_6cfc28
mov eax, dword ptr [esi + 09E8h]
mov dword ptr [esp + 014h], eax
loc_6cfc28:
mov eax, dword ptr [esp + 014h]
push eax
push edx
push ecx
lea ecx, [esp + 024h]
call near ptr _ZN7CMatrix12SetTranslateEfff
lea ecx, [esp + 018h]
call near ptr _ZNK7CMatrix8UpdateRWEv
loc_6cfc41:
cmp word ptr [esi + 022h], 0262h
jne near ptr loc_6cfd35
fld dword ptr [esi + 0958h]
fcomp dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_6cfc72
fld dword ptr [esi + 0958h]
fsub dword ptr ds:[_twoPi]
fstp dword ptr [esi + 0958h]
loc_6cfc72:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
je short loc_6cfcc7
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_6cfcc7
fld dword ptr ds:[fZero]
jmp short loc_6cfd08
loc_6cfcc7:
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 041h
jne short loc_6cfcf2
fld dword ptr ds:[unk_858b1c]
jmp short loc_6cfd08
loc_6cfcf2:
fld dword ptr [esi + 04Ch]
fmul dword ptr [ecx + 018h]
fld dword ptr [esi + 048h]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esi + 044h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
loc_6cfd08:
fmul dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov edx, dword ptr [esi + 069Ch]
push 1
fsubr dword ptr [esi + 0958h]
fst dword ptr [esi + 0958h]
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0
push edx
mov ecx, esi
call near ptr _ZN8CVehicle20SetComponentRotationEP7RwFrameifb
loc_6cfd35:
lea ecx, [esp + 018h]
mov dword ptr [esp + 068h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 060h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 064h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
