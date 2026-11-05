.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CPickup6RemoveEv:near
extern unk_858c48:byte
extern unk_9788d2:byte
extern unk_97d652:byte
public _ZN8CPickups24RemoveUnnecessaryPickupsERK7CVectorf
public loc_4563b0
public loc_4563bb
public loc_456433
.text segment byte public use32 'CODE'
_ZN8CPickups24RemoveUnnecessaryPickupsERK7CVectorf:
sub esp, 01Ch
push esi
push edi
mov edi, dword ptr [esp + 028h]
mov esi, offset unk_9788d2
mov edi, edi
loc_4563b0:
mov al, byte ptr [esi + 0Ah]
cmp al, 4
je short loc_4563bb
cmp al, 8
jne short loc_456433
loc_4563bb:
movsx eax, word ptr [esi - 2]
movsx ecx, word ptr [esi]
movsx edx, word ptr [esi + 2]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], ecx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], edx
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 020h]
fxch st(1)
fsub dword ptr [edi]
fstp dword ptr [esp + 0Ch]
fsub dword ptr [edi + 4]
fld dword ptr [esp + 020h]
fsub dword ptr [edi + 8]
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
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jp short loc_456433
lea ecx, [esi - 012h]
call near ptr _ZN7CPickup6RemoveEv
loc_456433:
add esi, 020h
cmp esi, offset unk_97d652
jl near ptr loc_4563b0
pop edi
pop esi
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
