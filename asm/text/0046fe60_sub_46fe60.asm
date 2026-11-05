.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_46fe60
public loc_46feac
public loc_46fed7
.text segment byte public use32 'CODE'
sub_46fe60:
mov al, byte ptr [esp + 010h]
test al, al
mov edx, dword ptr [esp + 4]
jne short loc_46feac
fld dword ptr [ecx + 010h]
fcomp dword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_46feac
fld dword ptr [ecx + 014h]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 044h
jp short loc_46feac
fld dword ptr [ecx + 018h]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 044h
jp short loc_46feac
fld dword ptr [ecx + 01Ch]
fcomp st(0)
fnstsw ax
test ah, 044h
jp short loc_46feac
fld dword ptr [ecx + 020h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 044h
jnp short loc_46fed7
loc_46feac:
push esi
mov esi, dword ptr [edx]
lea eax, [ecx + 010h]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 01Ch], eax
mov al, byte ptr [ecx + 024h]
or al, 4
mov dword ptr [ecx + 020h], edx
mov byte ptr [ecx + 024h], al
pop esi
loc_46fed7:
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
