.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity11GetColModelEv:near
public sub_6d84d0
public loc_6d84e3
public loc_6d84f7
public loc_6d850b
public loc_6d850e
public loc_6d85c9
public loc_6d85cb
public loc_6d85d3
.text segment byte public use32 'CODE'
sub_6d84d0:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6d84e3
lea ecx, [esi + 4]
loc_6d84e3:
test eax, eax
fld dword ptr [esp + 014h]
fsub dword ptr [ecx]
lea ecx, [eax + 030h]
fstp dword ptr [esp + 4]
jne short loc_6d84f7
lea ecx, [esi + 4]
loc_6d84f7:
test eax, eax
fld dword ptr [esp + 018h]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 8]
je short loc_6d850b
add eax, 030h
jmp short loc_6d850e
loc_6d850b:
lea eax, [esi + 4]
loc_6d850e:
fld dword ptr [esp + 01Ch]
mov ecx, esi
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 0Ch]
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, dword ptr [esi + 014h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 8]
mov edx, eax
fld dword ptr [esp + 8]
pop esi
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [edx]
fsub dword ptr [esp + 01Ch]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jnp short loc_6d85c9
fld dword ptr [esp + 01Ch]
fadd dword ptr [edx + 0Ch]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_6d85cb
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 018h]
fld dword ptr [esp + 4]
fmul dword ptr [ecx + 014h]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fld dword ptr [edx + 4]
fsub dword ptr [esp + 01Ch]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jnp short loc_6d85c9
fld dword ptr [esp + 01Ch]
fadd dword ptr [edx + 010h]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_6d85cb
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 028h]
fld dword ptr [esp + 4]
fmul dword ptr [ecx + 024h]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fld dword ptr [edx + 8]
fsub dword ptr [esp + 01Ch]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6d85d3
loc_6d85c9:
fstp st(0)
loc_6d85cb:
xor al, al
add esp, 0Ch
ret 010h
loc_6d85d3:
fld dword ptr [esp + 01Ch]
fadd dword ptr [edx + 014h]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_6d85cb
mov al, 1
add esp, 0Ch
ret 010h
db 090h,090h,090h
.text ends
end
