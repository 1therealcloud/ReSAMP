.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZmlRK7CMatrixRK7CVector:near
extern fOne:byte
extern unk_859a94:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f104:byte
extern unk_b6f108:byte
extern unk_b6fa2c:byte
extern unk_c17048:byte
public _ZN7CSprite16CalcHorizonCoorsEv
public loc_70e3f4
public loc_70e403
public loc_70e408
.text segment byte public use32 'CODE'
_ZN7CSprite16CalcHorizonCoorsEv:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 024h
test eax, eax
lea ecx, [eax + 030h]
jne short loc_70e3f4
mov ecx, offset unk_b6f02c
loc_70e3f4:
test eax, eax
mov ecx, dword ptr [ecx]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
je short loc_70e403
add eax, 030h
jmp short loc_70e408
loc_70e403:
mov eax, offset unk_b6f02c
loc_70e408:
fld dword ptr [eax + 4]
db 08Dh,054h,024h,00h ; lea edx, [esp]
fld dword ptr ds:[unk_b6f104]
push edx
fmul dword ptr ds:[unk_859a94]
lea eax, [esp + 01Ch]
push offset unk_b6fa2c
push eax
fadd dword ptr [esp + 0Ch]
mov dword ptr [esp + 014h], 0
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_b6f108]
fmul dword ptr ds:[unk_859a94]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
fld dword ptr ds:[fOne]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], eax
fdiv dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 018h], ecx
fimul dword ptr ds:[unk_c17048]
fmul dword ptr [esp + 01Ch]
add esp, 030h
ret
db 090h,090h,090h,090h,090h
.text ends
end
