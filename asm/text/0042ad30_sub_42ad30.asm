.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral11GetATanOfXYEff:near
extern g_blendDistInv_:byte
extern sub_429a70:near
extern unk_85862c:byte
extern unk_858d00:byte
public sub_42ad30
public loc_42ad4d
public loc_42ad89
public loc_42ad9a
public loc_42ae6e
public loc_42ae86
public loc_42ae8a
public loc_42ae92
public loc_42ae9a
.text segment byte public use32 'CODE'
sub_42ad30:
push ecx
push ebx
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 014h]
xor ebx, ebx
cmp eax, ebx
lea ecx, [eax + 030h]
jne near ptr loc_42ae8a
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_42ad4d:
fld dword ptr [esi + 03F0h]
push edi
fsub dword ptr [ecx + 4]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esi + 03ECh]
fsub dword ptr [eax]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
mov eax, dword ptr [esi + 014h]
fstp dword ptr [esp + 014h]
add esp, 8
cmp eax, ebx
lea edi, [eax + 030h]
jne near ptr loc_42ae92
lea edi, [esi + 4]
lea edx, [esi + 4]
loc_42ad89:
cmp eax, ebx
lea ecx, [eax + 030h]
jne near ptr loc_42ae9a
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_42ad9a:
fld dword ptr [esi + 03F0h]
push 1
fsub dword ptr [eax + 4]
fld dword ptr [esi + 03F0h]
fsub dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 010h]
fmulp st(1), st(0)
fld dword ptr [esi + 03ECh]
fsub dword ptr [edx]
fld dword ptr [esi + 03ECh]
fsub dword ptr [edi]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
push ecx
push esi
call near ptr sub_429a70
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_85862c]
add esp, 010h
pop edi
fnstsw ax
test ah, 5
jp near ptr loc_42ae86
fld dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_42ae86
fld dword ptr [esi + 07D4h]
mov dword ptr [esi + 09B0h], ebx
fcomp dword ptr ds:[unk_858d00]
mov dword ptr [esi + 09A8h], ebx
fnstsw ax
test ah, 5
jnp short loc_42ae6e
fld dword ptr [esi + 07D8h]
fcomp dword ptr ds:[unk_858d00]
fnstsw ax
test ah, 5
jnp short loc_42ae6e
fld dword ptr [esi + 07DCh]
fcomp dword ptr ds:[unk_858d00]
fnstsw ax
test ah, 5
jnp short loc_42ae6e
fld dword ptr [esi + 07E0h]
fcomp dword ptr ds:[unk_858d00]
fnstsw ax
test ah, 5
jp short loc_42ae86
loc_42ae6e:
mov dword ptr [esi + 0998h], ebx
mov dword ptr [esi + 098Ch], ebx
mov dword ptr [esi + 0990h], ebx
mov dword ptr [esi + 0994h], ebx
loc_42ae86:
pop esi
pop ebx
pop ecx
ret
loc_42ae8a:
add eax, 030h
jmp near ptr loc_42ad4d
loc_42ae92:
lea edx, [eax + 030h]
jmp near ptr loc_42ad89
loc_42ae9a:
add eax, 030h
jmp near ptr loc_42ad9a
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
