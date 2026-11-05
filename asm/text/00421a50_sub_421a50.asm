.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern _ZN10CCollision23Test2DLineAgainst2DLineEffffffff:near
extern unk_858628:byte
public sub_421a50
public loc_421af3
public loc_421b07
public loc_421bab
public loc_421bb5
.text segment byte public use32 'CODE'
sub_421a50:
sub esp, 03Ch
fld dword ptr [esp + 040h]
mov al, byte ptr [esp + 070h]
test al, al
fcos
push ebx
push ebp
push esi
push edi
fmul dword ptr [esp + 07Ch]
fsubr dword ptr [esp + 074h]
fld dword ptr [esp + 050h]
fsin
fmul dword ptr [esp + 07Ch]
fsubr dword ptr [esp + 078h]
fxch st(1)
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp + 020h]
je short loc_421af3
mov ecx, dword ptr [esp + 058h]
fld dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 068h]
fchs
mov ebp, dword ptr [esp + 06Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 020h]
mov ebx, dword ptr [esp + 070h]
mov eax, dword ptr [esp + 054h]
fchs
mov edi, dword ptr [esp + 064h]
mov dword ptr [esp + 068h], ecx
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 06Ch], ecx
mov ecx, dword ptr [esp + 060h]
mov dword ptr [esp + 070h], ecx
mov ecx, dword ptr [esp + 040h]
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], ecx
jmp short loc_421b07
loc_421af3:
mov eax, dword ptr [esp + 064h]
mov ebx, dword ptr [esp + 060h]
mov ebp, dword ptr [esp + 05Ch]
mov esi, dword ptr [esp + 058h]
mov edi, dword ptr [esp + 054h]
loc_421b07:
mov edx, eax
mov ecx, dword ptr [edx]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 068h]
fld dword ptr [edx]
mov dword ptr [esp + 014h], ecx
fadd dword ptr [eax]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 4]
fadd dword ptr [edx + 4]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 01Ch]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 020h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 080h]
fld dword ptr [esp + 028h]
mov eax, dword ptr [esp + 080h]
fsub dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esp + 014h]
fstp dword ptr [esp + 06Ch]
mov edx, dword ptr [esp + 06Ch]
push edx
mov edx, dword ptr [esi]
push ecx
mov ecx, dword ptr [esi + 4]
push eax
mov eax, dword ptr [edi + 4]
push ecx
mov ecx, dword ptr [edi]
push edx
push eax
push ecx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
je short loc_421bb5
loc_421bab:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 03Ch
ret
loc_421bb5:
fld dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 02Ch]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 050h]
fsub dword ptr [esp + 028h]
push edx
mov edx, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 080h]
mov eax, dword ptr [esp + 080h]
push eax
mov eax, dword ptr [esi + 4]
push ecx
mov ecx, dword ptr [esi]
push edx
mov edx, dword ptr [edi + 4]
push eax
mov eax, dword ptr [edi]
push ecx
push edx
push eax
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne short loc_421bab
fld dword ptr [esp + 044h]
mov eax, dword ptr [esp + 038h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 064h]
fsub dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 038h]
fstp dword ptr [esp + 05Ch]
mov edx, dword ptr [esp + 05Ch]
push edx
mov edx, dword ptr [esi + 4]
push eax
mov eax, dword ptr [esi]
push ecx
mov ecx, dword ptr [edi + 4]
push edx
mov edx, dword ptr [edi]
push eax
push ecx
push edx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
fld dword ptr [esp + 014h]
mov edx, dword ptr [esp + 044h]
fsub dword ptr [esp + 044h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 010h]
mov eax, dword ptr [esp + 054h]
fsub dword ptr [esp + 040h]
push eax
mov eax, dword ptr [esp + 044h]
fstp dword ptr [esp + 078h]
mov ecx, dword ptr [esp + 078h]
push ecx
mov ecx, dword ptr [esi + 4]
push edx
mov edx, dword ptr [esi]
push eax
mov eax, dword ptr [edi + 4]
push ecx
mov ecx, dword ptr [edi]
push edx
push eax
push ecx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov edx, dword ptr [esp + 080h]
mov eax, dword ptr [esp + 068h]
mov ecx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [ebx + 4]
push ecx
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [ebp + 4]
push eax
mov eax, dword ptr [ebp]
push ecx
push edx
push eax
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov ecx, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 07Ch]
mov eax, dword ptr [esp + 02Ch]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [ebx + 4]
push eax
mov eax, dword ptr [ebx]
push ecx
mov ecx, dword ptr [ebp + 4]
push edx
mov edx, dword ptr [ebp]
push eax
push ecx
push edx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov eax, dword ptr [esp + 064h]
mov ecx, dword ptr [esp + 058h]
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [ebx + 4]
push edx
mov edx, dword ptr [ebx]
push eax
mov eax, dword ptr [ebp + 4]
push ecx
mov ecx, dword ptr [ebp]
push edx
push eax
push ecx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov edx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [esp + 044h]
push edx
mov edx, dword ptr [esp + 044h]
push eax
mov eax, dword ptr [ebx + 4]
push ecx
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [ebp + 4]
push eax
mov eax, dword ptr [ebp]
push ecx
push edx
push eax
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov eax, dword ptr [esp + 06Ch]
mov ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esp + 070h]
push edx
push eax
lea eax, [esp + 048h]
push eax
mov dword ptr [esp + 024h], ecx
call near ptr CVector__Add
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
fstp dword ptr [esp + 04Ch]
mov dword ptr [esp + 034h], ecx
fld dword ptr [esp + 02Ch]
mov dword ptr [esp + 038h], edx
fadd dword ptr [esp + 020h]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esp + 020h]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 08Ch]
fld dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 08Ch]
fsub dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 020h]
fstp dword ptr [esp + 078h]
mov edx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esi + 4]
push eax
mov eax, dword ptr [esi]
push ecx
mov ecx, dword ptr [edi + 4]
push edx
mov edx, dword ptr [edi]
push eax
push ecx
push edx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 02Ch
test al, al
jne near ptr loc_421bab
fld dword ptr [esp + 044h]
mov edx, dword ptr [esp + 02Ch]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 040h]
mov eax, dword ptr [esp + 050h]
fsub dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 080h]
mov ecx, dword ptr [esp + 080h]
push ecx
mov ecx, dword ptr [esi + 4]
push edx
mov edx, dword ptr [esi]
push eax
mov eax, dword ptr [edi + 4]
push ecx
mov ecx, dword ptr [edi]
push edx
push eax
push ecx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
fld dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 044h]
fsub dword ptr [esp + 044h]
fstp dword ptr [esp + 064h]
fld dword ptr [esp + 034h]
mov edx, dword ptr [esp + 064h]
fsub dword ptr [esp + 040h]
push edx
mov edx, dword ptr [esp + 044h]
fstp dword ptr [esp + 05Ch]
mov eax, dword ptr [esp + 05Ch]
push eax
mov eax, dword ptr [esi + 4]
push ecx
mov ecx, dword ptr [esi]
push edx
mov edx, dword ptr [edi + 4]
push eax
mov eax, dword ptr [edi]
push ecx
push edx
push eax
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
fld dword ptr [esp + 014h]
mov eax, dword ptr [esp + 038h]
fsub dword ptr [esp + 038h]
fstp dword ptr [esp + 054h]
fld dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 054h]
fsub dword ptr [esp + 034h]
push ecx
mov ecx, dword ptr [esp + 038h]
fstp dword ptr [esp + 078h]
mov edx, dword ptr [esp + 078h]
push edx
mov edx, dword ptr [esi + 4]
push eax
mov eax, dword ptr [esi]
push ecx
mov ecx, dword ptr [edi + 4]
push edx
mov edx, dword ptr [edi]
push eax
push ecx
push edx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov eax, dword ptr [esp + 080h]
mov ecx, dword ptr [esp + 068h]
mov edx, dword ptr [esp + 014h]
push eax
mov eax, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [ebx + 4]
push edx
mov edx, dword ptr [ebx]
push eax
mov eax, dword ptr [ebp + 4]
push ecx
mov ecx, dword ptr [ebp]
push edx
push eax
push ecx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [ebx + 4]
push ecx
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [ebp + 4]
push eax
mov eax, dword ptr [ebp]
push ecx
push edx
push eax
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 044h]
push ecx
mov ecx, dword ptr [esp + 044h]
push edx
mov edx, dword ptr [ebx + 4]
push eax
mov eax, dword ptr [ebx]
push ecx
mov ecx, dword ptr [ebp + 4]
push edx
mov edx, dword ptr [ebp]
push eax
push ecx
push edx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
jne near ptr loc_421bab
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 074h]
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [ebx + 4]
push edx
mov edx, dword ptr [ebx]
push eax
mov eax, dword ptr [ebp + 4]
push ecx
mov ecx, dword ptr [ebp]
push edx
push eax
push ecx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
pop edi
pop esi
test al, al
pop ebp
setne al
pop ebx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
