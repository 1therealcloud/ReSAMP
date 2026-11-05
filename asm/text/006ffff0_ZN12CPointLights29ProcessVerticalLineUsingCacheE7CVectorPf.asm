.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern g_blendDist_:byte
extern unk_c3f050:byte
extern unk_c3f0d4:byte
extern unk_c3f6e0:byte
extern unk_c3f6e8:byte
extern unk_c3f868:byte
public _ZN12CPointLights29ProcessVerticalLineUsingCacheE7CVectorPf
public loc_700000
public loc_70002d
public loc_7000ab
public loc_7000c0
public loc_7000d3
.text segment byte public use32 'CODE'
_ZN12CPointLights29ProcessVerticalLineUsingCacheE7CVectorPf:
sub esp, 030h
xor edx, edx
mov ecx, offset unk_c3f6e8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_700000:
fld dword ptr [ecx - 8]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 044h
jp short loc_70002d
fld dword ptr [ecx - 4]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 044h
jp short loc_70002d
fld dword ptr [ecx]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 044h
jnp near ptr loc_7000c0
loc_70002d:
add ecx, 0Ch
inc edx
cmp ecx, offset unk_c3f868
jl short loc_700000
fld dword ptr [esp + 03Ch]
push 0
fsub dword ptr ds:[g_blendDist_]
push 0
push 1
push 0
push 0
push 0
push 1
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 024h]
push eax
push ecx
lea ecx, [esp + 05Ch]
fstp dword ptr [esp]
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_7000d3
mov eax, dword ptr ds:[unk_c3f0d4]
fld dword ptr [esp + 0Ch]
lea edx, [eax + eax*2]
fstp dword ptr [eax*4 + unk_c3f050]
lea ecx, [edx*4 + unk_c3f6e0]
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 03Ch]
inc eax
and eax, 08000001Fh
mov dword ptr [ecx + 8], edx
jns short loc_7000ab
dec eax
or eax, 0FFFFFFE0h
inc eax
loc_7000ab:
fld dword ptr [esp + 0Ch]
mov dword ptr ds:[unk_c3f0d4], eax
mov eax, dword ptr [esp + 040h]
fstp dword ptr [eax]
mov al, 1
add esp, 030h
ret
loc_7000c0:
mov eax, dword ptr [edx*4 + unk_c3f050]
mov ecx, dword ptr [esp + 040h]
mov dword ptr [ecx], eax
mov al, 1
add esp, 030h
ret
loc_7000d3:
xor al, al
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
