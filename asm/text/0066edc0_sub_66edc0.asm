.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern dummy_65EF30:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_6698e0:near
extern unk_858b8c:byte
extern unk_858f34:byte
public sub_66edc0
public loc_66eddf
public loc_66ede2
public loc_66ee1c
public loc_66ee2e
public loc_66ee65
public loc_66ee91
public loc_66eea6
public loc_66eec3
public loc_66eec6
public loc_66ef04
public loc_66ef0e
.text segment byte public use32 'CODE'
sub_66edc0:
sub esp, 0Ch
push ebx
mov bl, byte ptr [esp + 018h]
test bl, bl
push esi
mov esi, ecx
je short loc_66ee1c
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_66eddf
lea ecx, [eax + 030h]
jmp short loc_66ede2
loc_66eddf:
add ecx, 4
loc_66ede2:
mov eax, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 030h]
lea eax, [eax + eax*2]
fld dword ptr [edx + eax*4 + 4]
lea eax, [edx + eax*4 + 4]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 050h]
jmp short loc_66ee65
loc_66ee1c:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
push edi
lea edi, [ecx + 030h]
jne short loc_66ee2e
lea edi, [eax + 4]
loc_66ee2e:
push eax
lea eax, [esp + 010h]
push eax
mov ecx, esi
call near ptr sub_6698e0
fld dword ptr [edi]
fsub dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edi + 8]
pop edi
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fld dword ptr [esi + 054h]
loc_66ee65:
fld st(0)
fmulp st(1), st(0)
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp near ptr loc_66ef04
fdivp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_66ee91
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_66eea6
loc_66ee91:
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_66eea6
fstp st(0)
fld dword ptr ds:[fOne]
loc_66eea6:
test bl, bl
fmul dword ptr ds:[_Pi]
fcos
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858b8c]
je short loc_66eec3
fmul dword ptr [esi + 058h]
jmp short loc_66eec6
loc_66eec3:
fmul dword ptr [esi + 05Ch]
loc_66eec6:
mov ecx, dword ptr [esi + 018h]
fstp dword ptr [esp + 01Ch]
push ecx
call near ptr dummy_65EF30
fsub dword ptr [esp + 020h]
push 4
fstp dword ptr [esp + 024h]
call near ptr dummy_65EF30
fadd dword ptr ds:[unk_858f34]
add esp, 8
fcom dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
je short loc_66ef0e
pop esi
fstp st(0)
fld dword ptr [esp + 018h]
pop ebx
add esp, 0Ch
ret 8
loc_66ef04:
fstp st(0)
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_66ef0e:
pop esi
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
