.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern unk_858c48:byte
extern unk_859b4c:byte
extern unk_9788c8:byte
extern unk_9788d2:byte
extern unk_97d652:byte
public sub_4555a0
public loc_4555c2
public loc_455645
public loc_45565d
.text segment byte public use32 'CODE'
sub_4555a0:
mov eax, dword ptr [esp + 010h]
sub esp, 01Ch
push ebx
push esi
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov esi, dword ptr [eax + 0Ch]
mov bl, byte ptr [esp + 040h]
add esp, 8
xor edx, edx
mov ecx, offset unk_9788d2
loc_4555c2:
cmp byte ptr [ecx + 0Ah], bl
jne short loc_455645
movzx eax, word ptr [ecx + 6]
cmp eax, esi
jne short loc_455645
movsx eax, word ptr [ecx - 2]
mov dword ptr [esp + 8], eax
movsx eax, word ptr [ecx]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], eax
movsx eax, word ptr [ecx + 2]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], eax
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 020h]
fxch st(1)
fsub dword ptr [esp + 028h]
fstp dword ptr [esp + 0Ch]
fsub dword ptr [esp + 02Ch]
fld dword ptr [esp + 020h]
fsub dword ptr [esp + 030h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_859b4c]
fnstsw ax
test ah, 5
jnp short loc_45565d
loc_455645:
add ecx, 020h
inc edx
cmp ecx, offset unk_97d652
jl near ptr loc_4555c2
pop esi
xor al, al
pop ebx
add esp, 01Ch
ret
loc_45565d:
mov ecx, dword ptr [esp + 03Ch]
shl edx, 5
lea eax, [edx + unk_9788c8]
mov edx, dword ptr [eax]
add edx, ecx
pop esi
mov dword ptr [eax], edx
mov al, 1
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
