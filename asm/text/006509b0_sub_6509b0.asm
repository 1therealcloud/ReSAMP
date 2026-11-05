.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern unk_858b8c:byte
extern unk_858ce8:byte
public sub_6509b0
public loc_6509d9
public loc_650a75
.text segment byte public use32 'CODE'
sub_6509b0:
sub esp, 044h
push esi
mov esi, dword ptr [esp + 04Ch]
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
lea eax, [ecx + 030h]
jne short loc_6509d9
lea eax, [esi + 4]
loc_6509d9:
fmul dword ptr ds:[unk_858b8c]
add ecx, 010h
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], edx
fadd dword ptr ds:[unk_858ce8]
mov edx, dword ptr [ecx + 4]
fld dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 8], edx
fmul st(0), st(1)
fld dword ptr [esp + 8]
mov dword ptr [esp + 0Ch], ecx
fmul st(0), st(2)
push 0
push 1
mov dword ptr [esp + 054h], 0
fstp dword ptr [esp + 010h]
push 1
fld dword ptr [esp + 018h]
push 0
fmul st(0), st(2)
push 0
push 0
push 1
fstp dword ptr [esp + 028h]
push 1
lea edx, [esp + 06Ch]
fadd dword ptr [eax]
push edx
lea ecx, [esp + 040h]
push ecx
fstp dword ptr [esp + 038h]
push eax
lea edx, [esp + 03Ch]
fstp st(0)
push edx
fld dword ptr [esp + 038h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 048h]
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
add esp, 030h
test al, al
je short loc_650a75
cmp dword ptr [esp + 04Ch], esi
je short loc_650a75
xor al, al
pop esi
add esp, 044h
ret
loc_650a75:
mov al, 1
pop esi
add esp, 044h
ret
db 090h,090h,090h,090h
.text ends
end
