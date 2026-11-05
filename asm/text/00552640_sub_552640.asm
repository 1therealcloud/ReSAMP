.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public sub_552640
public loc_55265a
public loc_552678
public loc_55267a
public loc_552691
.text segment byte public use32 'CODE'
sub_552640:
fld dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 024h]
test eax, eax
fadd dword ptr [ecx]
fmul dword ptr ds:[unk_858b8c]
jne short loc_55265a
fstp st(0)
or eax, 0FFFFFFFFh
ret 4
loc_55265a:
fld dword ptr [ecx + 0Ch]
mov edx, dword ptr [esp + 4]
fadd dword ptr [ecx + 4]
fmul dword ptr ds:[unk_858b8c]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 041h
jne short loc_552678
xor cl, cl
jmp short loc_55267a
loc_552678:
mov cl, 1
loc_55267a:
fcomp dword ptr [edx]
fnstsw ax
test ah, 041h
jne short loc_552691
xor eax, eax
test cl, cl
setne al
dec eax
and eax, 2
ret 4
loc_552691:
xor eax, eax
test cl, cl
sete al
lea eax, [eax + eax*1 + 1]
ret 4
db 090h
.text ends
end
