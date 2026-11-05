.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_601180:near
extern unk_858cdc:byte
extern unk_85ba50:byte
public _ZN4CPed30SpecialEntityPreCollisionStuffEP9CPhysicalbRbS2_S2_S2_
public loc_5e3c65
public loc_5e3cad
public loc_5e3cd6
public loc_5e3cef
public loc_5e3cfb
public loc_5e3d07
public loc_5e3d42
public loc_5e3d69
public loc_5e3d84
public loc_5e3dc6
public loc_5e3de1
public loc_5e3e0b
public loc_5e3e14
public loc_5e3e25
public loc_5e3e3a
public loc_5e3e43
public loc_5e3e4c
public loc_5e3e61
public loc_5e3e64
public loc_5e3e73
public loc_5e3e85
.text segment byte public use32 'CODE'
_ZN4CPed30SpecialEntityPreCollisionStuffEP9CPhysicalbRbS2_S2_S2_:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 2
push edi
mov ebx, 01000h
jne short loc_5e3c65
mov edx, dword ptr [esi + 0470h]
test edx, edx
jns short loc_5e3c65
cmp dword ptr [esi + 058Ch], ecx
jne short loc_5e3c65
mov eax, dword ptr [esp + 018h]
mov byte ptr [eax], 1
jmp near ptr loc_5e3e64
loc_5e3c65:
cmp dword ptr [esi + 0128h], ecx
je near ptr loc_5e3e4c
cmp dword ptr [ecx + 0128h], esi
je near ptr loc_5e3e4c
mov edi, dword ptr [esi + 0FCh]
cmp edi, ecx
je near ptr loc_5e3e43
mov edx, dword ptr [ecx + 0FCh]
cmp edx, esi
je near ptr loc_5e3e43
test edi, edi
je short loc_5e3cad
test edx, edx
je short loc_5e3cad
mov ecx, dword ptr [esp + 018h]
mov byte ptr [ecx], 1
jmp near ptr loc_5e3e64
loc_5e3cad:
mov edx, dword ptr [ecx + 040h]
test dl, 020h
je short loc_5e3d07
test dl, 4
jne short loc_5e3cfb
test edx, 040000000h
jne short loc_5e3cfb
mov al, byte ptr [esp + 014h]
test al, al
je short loc_5e3cd6
mov edx, dword ptr [esp + 018h]
mov byte ptr [edx], 1
jmp near ptr loc_5e3e61
loc_5e3cd6:
mov eax, dword ptr [esi + 01Ch]
shr eax, 4
test al, 1
jne short loc_5e3cef
mov ecx, dword ptr [ecx + 01Ch]
shr ecx, 4
test cl, 1
je near ptr loc_5e3e61
loc_5e3cef:
mov edx, dword ptr [esp + 024h]
mov byte ptr [edx], 1
jmp near ptr loc_5e3e61
loc_5e3cfb:
mov eax, dword ptr [esp + 020h]
mov byte ptr [eax], 1
jmp near ptr loc_5e3e61
loc_5e3d07:
test dl, 0C0h
jne near ptr loc_5e3e14
cmp al, 4
jne near ptr loc_5e3de1
mov eax, dword ptr [ecx + 0140h]
test ah, 1
je short loc_5e3d42
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_85ba50]
fnstsw ax
test ah, 5
jp short loc_5e3d42
mov ecx, dword ptr [esp + 01Ch]
mov byte ptr [ecx], 1
jmp near ptr loc_5e3e61
loc_5e3d42:
cmp word ptr [ecx + 022h], 0156h
jne short loc_5e3d69
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 038h]
mov edi, dword ptr [esi + 014h]
fcomp dword ptr [edi + 038h]
fnstsw ax
test ah, 5
jp short loc_5e3d69
mov ecx, dword ptr [esp + 01Ch]
mov byte ptr [ecx], 1
jmp near ptr loc_5e3e61
loc_5e3d69:
mov eax, dword ptr [ecx + 0160h]
fld dword ptr [eax + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
je short loc_5e3d84
test dl, 4
je short loc_5e3dc6
loc_5e3d84:
fld dword ptr [ecx + 044h]
fabs
fcomp dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 5
jp short loc_5e3dc6
fld dword ptr [ecx + 048h]
fabs
fcomp dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 5
jp short loc_5e3dc6
fld dword ptr [ecx + 04Ch]
fabs
fcomp dword ptr ds:[unk_858cdc]
fnstsw ax
test ah, 5
jp short loc_5e3dc6
mov ecx, dword ptr [esp + 020h]
mov byte ptr [ecx], 1
jmp near ptr loc_5e3e64
loc_5e3dc6:
mov edx, dword ptr [ecx + 01Ch]
shr edx, 4
test dl, 1
je near ptr loc_5e3e64
mov eax, dword ptr [esp + 020h]
mov byte ptr [eax], 1
jmp near ptr loc_5e3e64
loc_5e3de1:
mov ax, word ptr [ecx + 022h]
cmp ax, 01B9h
je short loc_5e3e0b
cmp ax, 0234h
je short loc_5e3e0b
cmp ax, 0252h
je short loc_5e3e0b
mov ecx, dword ptr [ecx + 01Ch]
shr ecx, 4
test cl, 1
je short loc_5e3e64
mov edx, dword ptr [esp + 020h]
mov byte ptr [edx], 1
jmp short loc_5e3e64
loc_5e3e0b:
mov eax, dword ptr [esp + 01Ch]
mov byte ptr [eax], 1
jmp short loc_5e3e61
loc_5e3e14:
mov al, byte ptr [esp + 014h]
test al, al
je short loc_5e3e25
mov ecx, dword ptr [esp + 01Ch]
mov byte ptr [ecx], 1
jmp short loc_5e3e61
loc_5e3e25:
mov edx, dword ptr [esi + 01Ch]
shr edx, 4
test dl, 1
jne short loc_5e3e3a
mov eax, dword ptr [ecx + 01Ch]
shr eax, 4
test al, 1
je short loc_5e3e61
loc_5e3e3a:
mov ecx, dword ptr [esp + 024h]
mov byte ptr [ecx], 1
jmp short loc_5e3e61
loc_5e3e43:
mov edx, dword ptr [esp + 018h]
mov byte ptr [edx], 1
jmp short loc_5e3e64
loc_5e3e4c:
mov eax, dword ptr [esp + 01Ch]
mov byte ptr [eax], 1
mov eax, dword ptr [esi + 0470h]
test al, 010h
je short loc_5e3e61
test eax, eax
jns short loc_5e3e64
loc_5e3e61:
or dword ptr [esi + 040h], ebx
loc_5e3e64:
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e3e73
cmp eax, 1
jne short loc_5e3e85
loc_5e3e73:
mov ecx, dword ptr [esi + 047Ch]
call near ptr sub_601180
test eax, eax
je short loc_5e3e85
or dword ptr [esi + 040h], ebx
loc_5e3e85:
pop edi
pop esi
pop ebx
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
