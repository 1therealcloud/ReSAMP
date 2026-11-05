.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern unk_858f48:byte
extern unk_858fa4:byte
public sub_426220
public loc_426236
public loc_426246
public loc_426249
public loc_42630a
public loc_42633d
public loc_42633f
.text segment byte public use32 'CODE'
sub_426220:
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_426236
lea edx, [edi + 4]
loc_426236:
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_426246
add eax, 030h
jmp short loc_426249
loc_426246:
lea eax, [esi + 4]
loc_426249:
fld dword ptr [eax]
fsub dword ptr [edx]
fstp dword ptr [esp + 8]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fst dword ptr [esp + 010h]
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fst dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_42633f
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp near ptr loc_42633f
fld dword ptr [esp + 010h]
movsx eax, word ptr [esi + 022h]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul dword ptr [ecx]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [edi + 022h]
mov edx, dword ptr [ecx + 014h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
faddp st(1), st(0)
fabs
fld dword ptr [edx + 024h]
mov edx, dword ptr [ecx + 014h]
fadd dword ptr [edx + 0Ch]
fcompp
fnstsw ax
test ah, 041h
jne short loc_42633f
fld dword ptr [esp + 01Ch]
fcomp dword ptr ds:[unk_858f48]
fnstsw ax
test ah, 5
jp short loc_42630a
mov eax, dword ptr [esp + 020h]
pop edi
mov dword ptr [eax], 0
pop esi
add esp, 0Ch
ret
loc_42630a:
fld dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr ds:[unk_858f48]
fmul dword ptr ds:[unk_858fa4]
fsubr dword ptr ds:[fOne]
fmul dword ptr [esp + 024h]
fld dword ptr [ecx]
fst dword ptr [esp + 01Ch]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_42633d
fstp st(0)
fld dword ptr [esp + 01Ch]
loc_42633d:
fstp dword ptr [ecx]
loc_42633f:
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
