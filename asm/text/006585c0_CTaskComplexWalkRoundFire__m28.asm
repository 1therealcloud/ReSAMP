.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern sub_5f1890:near
extern unk_86fc78:byte
public CTaskComplexWalkRoundFire__m28
public loc_658647
public loc_658673
.text segment byte public use32 'CODE'
CTaskComplexWalkRoundFire__m28:
sub esp, 02Ch
push esi
push 0FFh
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
push 0
push 0
lea eax, [esi + 010h]
push eax
push ecx
lea ecx, [esp + 030h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea edx, [esp + 4]
push edx
lea eax, [esp + 014h]
push eax
lea ecx, [esi + 020h]
push ecx
mov ecx, dword ptr [esp + 040h]
lea edx, [esi + 02Ch]
push edx
lea eax, [esp + 02Ch]
push eax
push ecx
call near ptr sub_5f1890
fld dword ptr ds:[unk_86fc78]
mov ecx, dword ptr [esi + 8]
fld dword ptr [ecx + 0Ch]
add esp, 018h
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 044h
jp short loc_658647
fld dword ptr [ecx + 010h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 044h
jp short loc_658647
fld dword ptr [ecx + 014h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 044h
jp short loc_658647
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_86fc78]
fnstsw ax
test ah, 044h
jnp short loc_658673
loc_658647:
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 0Ch], edx
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 010h], eax
mov al, byte ptr [ecx + 01Ch]
mov edx, dword ptr [esp + 0Ch]
fstp dword ptr [ecx + 018h]
and al, 0F0h
or al, 020h
mov dword ptr [ecx + 014h], edx
mov byte ptr [ecx + 01Ch], al
mov eax, dword ptr [esi + 8]
pop esi
add esp, 02Ch
ret 4
loc_658673:
mov eax, dword ptr [esi + 8]
fstp st(0)
pop esi
add esp, 02Ch
ret 4
db 090h
.text ends
end
