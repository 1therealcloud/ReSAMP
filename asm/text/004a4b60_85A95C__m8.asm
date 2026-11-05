.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19FxInterpInfoFloat_c6GetValEPff:near
extern fZero:byte
extern sub_4a85c0:near
public _85A95C__m8
public loc_4a4ba3
public loc_4a4bf6
.text segment byte public use32 'CODE'
_85A95C__m8:
sub esp, 044h
fld dword ptr [esp + 048h]
push ebx
mov ebx, dword ptr [esp + 04Ch]
fsub dword ptr [esp + 054h]
push esi
lea esi, [ecx + 8]
push ebx
fstp dword ptr [esp + 0Ch]
lea eax, [esp + 010h]
push eax
mov ecx, esi
call near ptr _ZN19FxInterpInfoFloat_c6GetValEPff
mov al, byte ptr [esp + 060h]
test al, al
je short loc_4a4ba3
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 064h]
fmul dword ptr [esp + 058h]
pop esi
pop ebx
fstp dword ptr [ecx]
add esp, 044h
ret 018h
loc_4a4ba3:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4a4bf6
fld dword ptr [esp + 8]
mov edx, dword ptr [esp + 05Ch]
push edi
fchs
push ecx
fstp dword ptr [esp]
push edx
push 0
mov ecx, esi
call near ptr sub_4a85c0
mov edi, dword ptr [esp + 068h]
fstp dword ptr [edi]
push ecx
fld dword ptr [esp + 010h]
mov ecx, esi
fadd dword ptr [esp + 060h]
fstp dword ptr [esp]
push ebx
push 0
call near ptr sub_4a85c0
fadd dword ptr [edi]
fstp dword ptr [edi]
pop edi
pop esi
pop ebx
add esp, 044h
ret 018h
loc_4a4bf6:
mov eax, dword ptr [esp + 058h]
push eax
push ebx
push 0
mov ecx, esi
call near ptr sub_4a85c0
mov ecx, dword ptr [esp + 064h]
pop esi
fstp dword ptr [ecx]
pop ebx
add esp, 044h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
