.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern fZero:byte
public _sub_553010
public loc_55302c
public loc_553048
public loc_553064
.text segment byte public use32 'CODE'
_sub_553010:
sub esp, 014h
push ebx
push esi
mov esi, ecx
fld dword ptr [esi + 0Ch]
push edi
fsub dword ptr [esi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_55302c
fchs
loc_55302c:
call near ptr __ftol2
fld dword ptr [esi + 010h]
fsub dword ptr [esi + 4]
mov ebx, eax
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_553048
fchs
loc_553048:
call near ptr __ftol2
fld dword ptr [esi + 014h]
fsub dword ptr [esi + 8]
mov edi, eax
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_553064
fchs
loc_553064:
fstp dword ptr [esp + 0Ch]
call near ptr _rand
cdq
idiv ebx
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fadd dword ptr [esi]
fstp dword ptr [esp + 014h]
call near ptr _rand
cdq
idiv edi
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 018h]
call near ptr _rand
fld dword ptr [esp + 0Ch]
mov edi, eax
call near ptr __ftol2
mov ecx, eax
mov eax, edi
cdq
idiv ecx
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 014h]
pop edi
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
mov edx, eax
fadd dword ptr [esi + 8]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
pop esi
mov dword ptr [edx + 8], ecx
pop ebx
add esp, 014h
ret 4
db 090h,090h
.text ends
end
