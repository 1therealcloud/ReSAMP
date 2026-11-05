.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern unk_858cb0:byte
extern unk_858cc4:byte
extern unk_858ce8:byte
extern unk_858f50:byte
extern unk_870a68:byte
extern unk_870a6c:byte
extern unk_870a70:byte
public sub_693440
public loc_69347a
public loc_69347d
public loc_6934eb
public loc_693508
public loc_693512
public loc_69352f
public loc_693536
public loc_69355d
public loc_693573
public loc_69357b
.text segment byte public use32 'CODE'
sub_693440:
sub esp, 038h
push esi
mov esi, dword ptr [esp + 040h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_858f50]
push edi
mov edi, ecx
fstp dword ptr [esp + 8]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[unk_858f50]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 018h]
fmul dword ptr ds:[unk_858f50]
je short loc_69347a
add eax, 030h
jmp short loc_69347d
loc_69347a:
lea eax, [esi + 4]
loc_69347d:
fadd dword ptr [eax + 8]
push 0
fld dword ptr [esp + 010h]
push 0
fadd dword ptr [eax + 4]
push 0
fld dword ptr [esp + 014h]
push 1
fadd dword ptr [eax]
push 0
push 0
push 1
fstp dword ptr [esp + 024h]
lea eax, [esp + 060h]
push eax
fstp dword ptr [esp + 02Ch]
lea ecx, [esp + 034h]
push ecx
fadd dword ptr ds:[unk_858cc4]
push ecx
lea edx, [esp + 030h]
mov dword ptr [esp + 06Ch], 0
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 038h]
fsub dword ptr ds:[unk_858ce8]
fstp dword ptr [esp]
push edx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_69352f
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_6934eb
lea eax, [esi + 4]
loc_6934eb:
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858cc4]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_693508
mov dword ptr [edi + 024h], 053h
jmp short loc_693536
loc_693508:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_693512
lea eax, [esi + 4]
loc_693512:
fld dword ptr [eax + 8]
fsub dword ptr ds:[unk_858cb0]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jp short loc_69352f
mov dword ptr [edi + 024h], 052h
jmp short loc_693536
loc_69352f:
mov dword ptr [edi + 024h], 051h
loc_693536:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 0135h
jne short loc_69357b
mov eax, dword ptr [edi + 024h]
cmp eax, 053h
jne short loc_69355d
mov ecx, dword ptr ds:[unk_870a70]
mov dword ptr [edi + 03Ch], ecx
pop edi
pop esi
add esp, 038h
ret 4
loc_69355d:
cmp eax, 052h
jne short loc_693573
mov edx, dword ptr ds:[unk_870a6c]
mov dword ptr [edi + 03Ch], edx
pop edi
pop esi
add esp, 038h
ret 4
loc_693573:
mov eax, dword ptr ds:[unk_870a68]
mov dword ptr [edi + 03Ch], eax
loc_69357b:
pop edi
pop esi
add esp, 038h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
