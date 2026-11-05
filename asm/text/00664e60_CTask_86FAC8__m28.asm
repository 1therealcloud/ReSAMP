.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN9CPhysical8GetSpeedE7CVector:near
extern aGangs:byte
extern sub_65e7f0:near
extern sub_660f60:near
extern sub_664770:near
extern unk_858c58:byte
extern unk_86c938:byte
extern unk_86cd7c:byte
extern unk_b5d4b0:byte
public CTask_86FAC8__m28
public loc_664e83
public loc_664e8d
public loc_664ebd
public loc_664ec7
public loc_664ed4
public loc_664ee0
public loc_664ee3
public loc_664f5c
public loc_664f6d
public loc_664fc3
public loc_664fd5
public loc_66501d
public loc_665035
public loc_665055
.text segment byte public use32 'CODE'
CTask_86FAC8__m28:
sub esp, 018h
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
push edi
jne short loc_664e8d
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_664e83
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [ecx]
push 0
push 2
push edx
call dword ptr [eax + 018h]
loc_664e83:
xor eax, eax
pop edi
pop esi
add esp, 018h
ret 4
loc_664e8d:
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [edi + 047Ch]
mov edx, dword ptr [eax + 0274h]
cmp edx, dword ptr ds:[unk_86c938]
jle short loc_664ec7
and byte ptr [ecx + 042Eh], 0FEh
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_664ebd
mov eax, dword ptr [ecx]
push 0
push 2
push edi
call dword ptr [eax + 018h]
loc_664ebd:
xor eax, eax
pop edi
pop esi
add esp, 018h
ret 4
loc_664ec7:
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_664ed4
lea edx, [ecx + 4]
loc_664ed4:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_664ee0
add eax, 030h
jmp short loc_664ee3
loc_664ee0:
lea eax, [edi + 4]
loc_664ee3:
fld dword ptr [eax]
sub esp, 0Ch
fsub dword ptr [edx]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 014h]
fsub dword ptr [edx + 8]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx + 4], eax
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], eax
lea edx, [esp + 020h]
push edx
call near ptr _ZN9CPhysical8GetSpeedE7CVector
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 0460h]
test edx, edx
jne short loc_664f5c
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_664f6d
loc_664f5c:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
jne short loc_664fc3
loc_664f6d:
push edi
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr sub_664770
fld dword ptr [esp + 8]
fsub dword ptr [esi + 018h]
fld dword ptr [esp + 0Ch]
fsub dword ptr [esi + 01Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [esi + 020h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86cd7c]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_664fd5
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_664fd5
loc_664fc3:
push edi
mov ecx, esi
call near ptr sub_660f60
xor eax, eax
pop edi
pop esi
add esp, 018h
ret 4
loc_664fd5:
mov al, byte ptr [esi + 014h]
test al, al
jne short loc_665035
call near ptr sub_65e7f0
test al, al
je short loc_665055
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, eax
shl ecx, 5
mov dl, byte ptr [ecx + unk_b5d4b0]
add esp, 4
cmp dl, 1
je short loc_66501d
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
mov eax, dword ptr [esi + 8]
add esp, 8
pop edi
pop esi
add esp, 018h
ret 4
loc_66501d:
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
mov eax, dword ptr [esi + 8]
add esp, 4
mov byte ptr [esi + 014h], 1
pop edi
pop esi
add esp, 018h
ret 4
loc_665035:
call near ptr sub_65e7f0
test al, al
jne short loc_665055
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
mov byte ptr [esi + 014h], 0
add esp, 8
loc_665055:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
add esp, 018h
ret 4
.text ends
end
