.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern fZero:byte
extern unk_858f34:byte
extern unk_86c69c:byte
public sub_5f1b70
public loc_5f1b85
public loc_5f1bc7
public loc_5f1bce
public loc_5f1c03
.text segment byte public use32 'CODE'
sub_5f1b70:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5f1b85
lea eax, [esi + 4]
loc_5f1b85:
mov edx, dword ptr [esp + 018h]
fld dword ptr [edx]
fsub dword ptr [eax]
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [edx + 8]
fsub dword ptr [eax + 8]
mov al, byte ptr [esp + 01Ch]
test al, al
je short loc_5f1bce
fld st(0)
fmul dword ptr [ecx + 018h]
fld st(2)
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
fld st(3)
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5f1bce
fstp st(0)
fstp st(0)
fstp st(0)
loc_5f1bc7:
xor al, al
pop esi
add esp, 0Ch
ret
loc_5f1bce:
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr ds:[unk_86c69c]
fmul dword ptr ds:[unk_86c69c]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jnp short loc_5f1bc7
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_5f1c03
lea eax, [esi + 4]
loc_5f1c03:
fld dword ptr [eax + 8]
push 0
fadd dword ptr ds:[unk_858f34]
push 1
fld dword ptr [eax + 4]
mov eax, dword ptr [eax]
push 0
fstp dword ptr [esp + 014h]
push 1
push 0
fstp dword ptr [esp + 020h]
push 0
push 1
push edx
lea ecx, [esp + 024h]
push ecx
mov dword ptr [esp + 028h], eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
pop esi
add esp, 0Ch
ret
db 090h,090h
.text ends
end
