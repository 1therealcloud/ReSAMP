.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Sub:near
extern sub_64a5f0:near
extern sub_64e740:near
extern unk_858b3c:byte
extern unk_858b8c:byte
public CTaskComplexGoToCarDoorAndStandStill__m20
public loc_64d2fb
public loc_64d314
public loc_64d32b
public loc_64d32e
public loc_64d366
public loc_64d37b
public loc_64d394
public loc_64d3e5
public loc_64d3f6
public loc_64d418
public loc_64d42d
.text segment byte public use32 'CODE'
CTaskComplexGoToCarDoorAndStandStill__m20:
sub esp, 018h
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 033Ch
jg near ptr loc_64d394
je near ptr loc_64d37b
sub eax, 0CAh
je short loc_64d314
dec eax
je short loc_64d2fb
sub eax, 025Fh
jne near ptr loc_64d42d
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
pop edi
pop esi
add esp, 018h
ret 4
loc_64d2fb:
mov ecx, dword ptr [esp + 024h]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_64a5f0
pop edi
pop esi
add esp, 018h
ret 4
loc_64d314:
mov al, byte ptr [esi + 048h]
test al, al
mov edi, dword ptr [esp + 024h]
je short loc_64d366
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_64d32b
add eax, 030h
jmp short loc_64d32e
loc_64d32b:
lea eax, [edi + 4]
loc_64d32e:
push eax
lea edx, [esi + 038h]
push edx
lea eax, [esp + 010h]
push eax
call near ptr CVector__Sub
fld dword ptr [eax + 4]
fld dword ptr [eax]
add esp, 0Ch
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_64d366
mov byte ptr [esi + 049h], 1
loc_64d366:
push edi
push 0516h
mov ecx, esi
call near ptr sub_64a5f0
pop edi
pop esi
add esp, 018h
ret 4
loc_64d37b:
mov ecx, dword ptr [esp + 024h]
push ecx
push 032Ah
mov ecx, esi
call near ptr sub_64a5f0
pop edi
pop esi
add esp, 018h
ret 4
loc_64d394:
sub eax, 0384h
je short loc_64d3e5
sub eax, 5
jne near ptr loc_64d42d
mov edx, dword ptr [esi + 034h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr sub_64e740
mov ecx, dword ptr [eax]
lea edx, [esi + 038h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [eax + 8]
add esp, 0Ch
push ecx
push 0384h
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr sub_64a5f0
pop edi
pop esi
add esp, 018h
ret 4
loc_64d3e5:
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [edx + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_64d3f6
lea ecx, [edx + 4]
loc_64d3f6:
mov eax, dword ptr [esi + 8]
test byte ptr [eax + 020h], 4
je short loc_64d418
fld dword ptr [eax + 014h]
fsub dword ptr [ecx + 8]
fabs
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 5
jp short loc_64d418
mov byte ptr [esi + 049h], 1
loc_64d418:
push edx
push 0516h
mov ecx, esi
call near ptr sub_64a5f0
pop edi
pop esi
add esp, 018h
ret 4
loc_64d42d:
mov eax, edi
pop edi
pop esi
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
