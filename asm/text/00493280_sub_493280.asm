.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CVector15NormaliseAndMagEv:near
extern fOne:byte
extern unk_a94dc0:byte
extern unk_a94dc4:byte
extern unk_a94dc8:byte
extern unk_a94dcc:byte
extern unk_a94dd8:byte
public sub_493280
public loc_493353
.text segment byte public use32 'CODE'
sub_493280:
sub esp, 018h
push ebx
push esi
mov esi, dword ptr [esp + 028h]
imul esi, esi, 07Ch
lea eax, [esi + unk_a94dcc]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 8], ecx
lea ecx, [esi + unk_a94dd8]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 01Ch], ecx
lea ecx, [esp + 8]
xor bl, bl
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
call near ptr _ZN7CVector15NormaliseAndMagEv
lea ecx, [esp + 014h]
fstp dword ptr [esp + 028h]
call near ptr _ZN7CVector15NormaliseAndMagEv
mov eax, dword ptr [esp + 024h]
fld dword ptr [eax]
fsub dword ptr [esi + unk_a94dc0]
fld dword ptr [eax + 4]
fsub dword ptr [esi + unk_a94dc4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + unk_a94dc8]
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fld dword ptr [esp + 0Ch]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 8]
fmul st(0), st(4)
faddp st(1), st(0)
fdiv dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul st(0), st(4)
faddp st(1), st(0)
fdivrp st(4), st(0)
fstp st(0)
fstp st(0)
fstp st(0)
fld st(0)
fmul st(0), st(1)
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
faddp st(1), st(0)
fcomp dword ptr ds:[fOne]
fnstsw ax
mov al, 1
fstp st(0)
test ah, 041h
jnp short loc_493353
mov al, bl
loc_493353:
pop esi
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
