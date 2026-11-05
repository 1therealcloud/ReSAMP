.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _rand:near
extern fZero:byte
public _sub_552EE0
public loc_552efb
public loc_552f17
.text segment byte public use32 'CODE'
_sub_552EE0:
sub esp, 010h
push esi
mov esi, ecx
fld dword ptr [esi + 8]
push edi
fsub dword ptr [esi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_552efb
fchs
loc_552efb:
call near ptr __ftol2
fld dword ptr [esi + 0Ch]
fsub dword ptr [esi + 4]
mov edi, eax
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_552f17
fchs
loc_552f17:
fstp dword ptr [esp + 8]
call near ptr _rand
cdq
idiv edi
mov dword ptr [esp + 0Ch], edx
fild dword ptr [esp + 0Ch]
fadd dword ptr [esi]
fstp dword ptr [esp + 010h]
call near ptr _rand
fld dword ptr [esp + 8]
mov edi, eax
call near ptr __ftol2
mov ecx, eax
mov eax, edi
cdq
idiv ecx
mov eax, dword ptr [esp + 01Ch]
pop edi
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
fadd dword ptr [esi + 4]
mov dword ptr [eax], edx
pop esi
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 4], ecx
add esp, 010h
ret 4
.text ends
end
