.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN9CIplStore8ms_pPoolE:byte
extern sub_404700:near
extern unk_858a20:byte
extern unk_858a24:byte
public _sub_405520
public loc_405550
public loc_4055d5
public loc_4055d7
public loc_4055e0
.text segment byte public use32 'CODE'
_sub_405520:
mov eax, dword ptr [esp + 8]
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
push edi
push eax
push ebx
call near ptr sub_404700
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
add esp, 8
mov ebp, 1
mov edi, 034h
jmp short loc_405550
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_405550:
mov ecx, dword ptr [eax + 4]
cmp byte ptr [ecx + ebp*1], 0
js near ptr loc_4055e0
mov esi, dword ptr [eax]
add esi, edi
je short loc_4055e0
mov cl, byte ptr [esi + 02Eh]
test cl, cl
je short loc_4055e0
fld dword ptr [ebx]
mov edx, dword ptr [ebx + 4]
fld dword ptr [esi]
mov dword ptr [esp + 014h], edx
fsub dword ptr ds:[unk_858a24]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jnp short loc_4055d5
fld dword ptr [esi + 8]
fsub dword ptr ds:[unk_858a20]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_4055d7
fld dword ptr [esi + 0Ch]
fsub dword ptr ds:[unk_858a24]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
je short loc_4055d7
fld dword ptr [esi + 4]
fsub dword ptr ds:[unk_858a20]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jnp short loc_4055d7
lea eax, [ebp + 062A7h]
push 018h
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp short loc_4055d7
loc_4055d5:
fstp st(0)
loc_4055d7:
mov byte ptr [esi + 02Eh], 0
mov eax, dword ptr ds:[_ZN9CIplStore8ms_pPoolE]
loc_4055e0:
add edi, 034h
inc ebp
cmp edi, 03400h
jl near ptr loc_405550
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
