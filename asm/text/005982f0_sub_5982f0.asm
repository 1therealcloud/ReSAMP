.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5982f0
public loc_598310
public loc_598343
public loc_59834b
public loc_598354
.text segment byte public use32 'CODE'
sub_5982f0:
push ebx
push esi
mov esi, dword ptr [ecx + 043A8h]
xor edx, edx
test esi, esi
push edi
jle short loc_59834b
mov edi, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 010h]
add ecx, 043B0h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_598310:
cmp dword ptr [ecx + 4], ebx
jne short loc_598343
cmp dword ptr [ecx], edi
jne short loc_598343
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 044h
jp short loc_598343
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 044h
jp short loc_598343
fld dword ptr [ecx + 010h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 044h
jnp short loc_598354
loc_598343:
inc edx
add ecx, 01Ch
cmp edx, esi
jl short loc_598310
loc_59834b:
pop edi
pop esi
or eax, 0FFFFFFFFh
pop ebx
ret 014h
loc_598354:
pop edi
pop esi
mov eax, edx
pop ebx
ret 014h
db 090h,090h,090h,090h
.text ends
end
