.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public _sub_5525A0
public loc_5525df
public loc_5525ef
public loc_55260e
public loc_55262c
.text segment byte public use32 'CODE'
_sub_5525A0:
sub esp, 8
fld dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 024h]
test eax, eax
fadd dword ptr [ecx]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
fld dword ptr [ecx + 0Ch]
fadd dword ptr [ecx + 4]
fmul dword ptr ds:[unk_858b8c]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
je short loc_55262c
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [edx + 4]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 5
jp short loc_5525df
xor cl, cl
jmp short loc_5525ef
loc_5525df:
fld dword ptr [edx + 0Ch]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_55262c
mov cl, 1
loc_5525ef:
fld dword ptr [edx + 8]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_55260e
xor eax, eax
test cl, cl
setne al
dec eax
and eax, 2
add esp, 8
ret 4
loc_55260e:
fld dword ptr [edx]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_55262c
xor eax, eax
test cl, cl
sete al
lea eax, [eax + eax*1 + 1]
add esp, 8
ret 4
loc_55262c:
or eax, 0FFFFFFFFh
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
