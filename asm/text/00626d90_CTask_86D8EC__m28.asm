.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN4CPed3SayEtjfhhh:near
extern fZero:byte
extern sub_621100:near
extern sub_626ac0:near
public CTask_86D8EC__m28
public loc_626dcd
public loc_626e12
public loc_626e1b
public loc_626e4e
public loc_626e85
public loc_626e88
public loc_626ef6
public loc_626f0b
public loc_626f16
public loc_626f3f
public loc_626f53
public loc_626f56
public loc_626f8a
public loc_626f8c
.text segment byte public use32 'CODE'
CTask_86D8EC__m28:
sub esp, 018h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 028h]
push 0
push 0
push 0
push 03F800000h
mov esi, ecx
mov ebx, dword ptr [esi + 8]
push 0
push 059h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
mov al, byte ptr [esi + 031h]
test al, al
je short loc_626dcd
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 024h]
pop edi
pop esi
pop ebx
add esp, 018h
ret 4
loc_626dcd:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_626f8a
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_626f8a
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0F4h
jg short loc_626e4e
je short loc_626e12
sub eax, 0CAh
je near ptr loc_626f0b
dec eax
jne near ptr loc_626f8c
loc_626e12:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 040h]
test ch, 1
loc_626e1b:
jne near ptr loc_626f8c
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je near ptr loc_626f8c
push edi
push 03FBh
mov ecx, esi
call near ptr sub_626ac0
pop edi
pop esi
mov ebx, eax
pop ebx
add esp, 018h
ret 4
loc_626e4e:
sub eax, 038Bh
je near ptr loc_626f0b
sub eax, 070h
jne near ptr loc_626f8c
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 040h]
test ch, 1
jne near ptr loc_626f16
push edi
mov ecx, esi
call near ptr sub_621100
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_626e85
add eax, 030h
jmp short loc_626e88
loc_626e85:
lea eax, [edi + 4]
loc_626e88:
mov ecx, dword ptr [esi + 020h]
push eax
lea edx, [esi + 010h]
push edx
lea eax, [esp + 014h]
push eax
mov dword ptr [esp + 034h], ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_626f8c
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je near ptr loc_626f8c
test dword ptr [edi + 046Ch], 0200000h
mov ecx, esi
push edi
jne short loc_626ef6
push 038Bh
call near ptr sub_626ac0
pop edi
pop esi
mov ebx, eax
pop ebx
add esp, 018h
ret 4
loc_626ef6:
push 0CAh
call near ptr sub_626ac0
pop edi
pop esi
mov ebx, eax
pop ebx
add esp, 018h
ret 4
loc_626f0b:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 040h]
test ch, 1
je short loc_626f3f
loc_626f16:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_626f8c
push edi
push 0F4h
mov ecx, esi
call near ptr sub_626ac0
pop edi
pop esi
mov ebx, eax
pop ebx
add esp, 018h
ret 4
loc_626f3f:
push edi
mov ecx, esi
call near ptr sub_621100
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_626f53
add eax, 030h
jmp short loc_626f56
loc_626f53:
lea eax, [edi + 4]
loc_626f56:
mov ecx, dword ptr [esi + 01Ch]
push eax
lea edx, [esi + 010h]
push edx
lea eax, [esp + 020h]
push eax
mov dword ptr [esp + 034h], ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 028h]
fmul dword ptr [esp + 028h]
fcompp
fnstsw ax
test ah, 041h
jmp near ptr loc_626e1b
loc_626f8a:
xor ebx, ebx
loc_626f8c:
pop edi
pop esi
mov eax, ebx
pop ebx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
