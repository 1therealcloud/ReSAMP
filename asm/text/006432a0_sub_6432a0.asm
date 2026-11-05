.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_86c680:byte
public sub_6432a0
public loc_6432bb
public loc_6432dc
public loc_6432df
public loc_643320
public loc_64333f
public loc_643342
public loc_6433b0
public loc_6433b9
public loc_6433c5
.text segment byte public use32 'CODE'
sub_6432a0:
mov eax, dword ptr [esp + 4]
sub esp, 8
push edi
mov edi, dword ptr [eax + 058Ch]
test edi, edi
jne short loc_6432bb
xor al, al
pop edi
add esp, 8
ret 0Ch
loc_6432bb:
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
mov eax, dword ptr [edx + 024h]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6432dc
add eax, 030h
jmp short loc_6432df
loc_6432dc:
lea eax, [edi + 4]
loc_6432df:
fld dword ptr [eax]
push ebx
fsub dword ptr [ecx + 024h]
push ebp
fld dword ptr [eax + 4]
mov ebp, dword ptr [esp + 020h]
fsub dword ptr [ecx + 028h]
push esi
fld dword ptr [eax + 8]
xor esi, esi
test ebp, ebp
fsub dword ptr [ecx + 02Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fstp st(0)
jle near ptr loc_6433b9
mov ebx, dword ptr [esp + 020h]
nop
loc_643320:
mov eax, dword ptr [ebx + esi*4]
test eax, eax
je near ptr loc_6433b0
cmp eax, edi
je near ptr loc_6433b0
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_64333f
add edx, 030h
jmp short loc_643342
loc_64333f:
lea edx, [eax + 4]
loc_643342:
fld dword ptr [edx]
fsub dword ptr [ecx + 024h]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 028h]
fld dword ptr [edx + 8]
movsx edx, word ptr [eax + 022h]
fsub dword ptr [ecx + 02Ch]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [eax + 014h]
mov eax, dword ptr [edx + 024h]
fld st(0)
mov dword ptr [esp + 01Ch], eax
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_6433b0
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fld st(1)
fmul st(0), st(2)
fmul qword ptr ds:[unk_86c680]
fcompp
fnstsw ax
fstp st(0)
test ah, 041h
je short loc_6433c5
loc_6433b0:
inc esi
cmp esi, ebp
jl near ptr loc_643320
loc_6433b9:
pop esi
pop ebp
pop ebx
xor al, al
pop edi
add esp, 8
ret 0Ch
loc_6433c5:
pop esi
pop ebp
pop ebx
mov al, 1
pop edi
add esp, 8
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
