.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CFireManager9StartFireEP7CEntityS1_fhja:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern fZero:byte
extern gFireManager:byte
extern unk_858c80:byte
public sub_5659f0
public loc_565a11
public loc_565a68
public loc_565a86
public loc_565a91
public loc_565a98
public loc_565a9f
public loc_565aba
public loc_565ad7
public loc_565ae1
public loc_565ae8
public loc_565aee
public loc_565b03
public loc_565b21
public loc_565b2c
public loc_565b33
public loc_565b3a
public loc_565b5f
public loc_565b69
.text segment byte public use32 'CODE'
sub_5659f0:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push esi
mov esi, dword ptr [ebx + 8]
test esi, esi
je near ptr loc_565b69
push ebp
mov ebp, dword ptr [esp + 020h]
push edi
mov edi, esi
imul edi, edi, 0A18h
loc_565a11:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub edi, 0A18h
test cl, cl
js near ptr loc_565b5f
mov edx, dword ptr [ebx]
add edx, edi
je near ptr loc_565b5f
mov cl, byte ptr [edx + 036h]
and cl, 0F8h
cmp cl, 028h
je near ptr loc_565b5f
mov eax, dword ptr [edx + 0490h]
test eax, eax
jne near ptr loc_565b5f
test dword ptr [edx + 040h], 080000h
jne near ptr loc_565b5f
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_565a68
lea eax, [edx + 4]
loc_565a68:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_565a91
test ecx, ecx
jne short loc_565a86
lea eax, [edx + 4]
loc_565a86:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 01Ch]
fchs
jmp short loc_565a9f
loc_565a91:
test ecx, ecx
jne short loc_565a98
lea eax, [edx + 4]
loc_565a98:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 01Ch]
loc_565a9f:
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 5
jp near ptr loc_565b5f
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_565aba
lea eax, [edx + 4]
loc_565aba:
fld dword ptr [eax]
fsub dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_565ae1
test ecx, ecx
jne short loc_565ad7
lea eax, [edx + 4]
loc_565ad7:
fld dword ptr [eax]
fsub dword ptr [esp + 014h]
fchs
jmp short loc_565aee
loc_565ae1:
test ecx, ecx
jne short loc_565ae8
lea eax, [edx + 4]
loc_565ae8:
fld dword ptr [eax]
fsub dword ptr [esp + 014h]
loc_565aee:
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_565b5f
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_565b03
lea eax, [edx + 4]
loc_565b03:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_565b2c
test ecx, ecx
jne short loc_565b21
lea eax, [edx + 4]
loc_565b21:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 018h]
fchs
jmp short loc_565b3a
loc_565b2c:
test ecx, ecx
jne short loc_565b33
lea eax, [edx + 4]
loc_565b33:
fld dword ptr [eax + 4]
fsub dword ptr [esp + 018h]
loc_565b3a:
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_565b5f
push 064h
push 01B58h
push 1
push 03F4CCCCDh
push ebp
push edx
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager9StartFireEP7CEntityS1_fhja
loc_565b5f:
test esi, esi
jne near ptr loc_565a11
pop edi
pop ebp
loc_565b69:
pop esi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
