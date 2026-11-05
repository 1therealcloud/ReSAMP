.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern sub_63c0a0:near
extern sub_673d00:near
extern unk_858b18:byte
public CTaskComplexLeaveCarAndFlee__m20
public loc_6423f4
public loc_642468
public loc_64246b
public loc_642498
public loc_6424ac
.text segment byte public use32 'CODE'
CTaskComplexLeaveCarAndFlee__m20:
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 02C0h
je short loc_6423f4
sub eax, 0C4h
je near ptr loc_642498
sub eax, 0Ah
jne near ptr loc_6424ac
push 0516h
mov ecx, esi
call near ptr sub_63c0a0
mov esi, eax
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [eax + 047Ch]
push eax
call near ptr sub_673d00
add esp, 4
push 0
push 4
push eax
lea ecx, [edi + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
pop edi
mov eax, esi
pop esi
add esp, 0Ch
ret 4
loc_6423f4:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
je near ptr loc_642498
cmp dword ptr [eax + 0590h], 5
jne near ptr loc_642498
mov ecx, dword ptr [eax + 014h]
add ecx, 010h
mov edx, dword ptr [ecx]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], edx
movsx edx, word ptr [eax + 022h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
fld dword ptr [edx + 024h]
fmul dword ptr ds:[unk_858b18]
fld dword ptr [esp + 8]
fmul st(0), st(1)
fstp dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 0Ch]
fmul dword ptr [esp + 010h]
je short loc_642468
lea eax, [ecx + 030h]
jmp short loc_64246b
loc_642468:
add eax, 4
loc_64246b:
fld dword ptr [esp + 8]
push 0384h
fadd dword ptr [eax]
mov ecx, esi
fstp dword ptr [esi + 014h]
fld dword ptr [esp + 010h]
fadd dword ptr [eax + 4]
fstp dword ptr [esi + 018h]
fadd dword ptr [eax + 8]
fstp dword ptr [esi + 01Ch]
call near ptr sub_63c0a0
pop edi
pop esi
add esp, 0Ch
ret 4
loc_642498:
push 038Eh
mov ecx, esi
call near ptr sub_63c0a0
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6424ac:
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
