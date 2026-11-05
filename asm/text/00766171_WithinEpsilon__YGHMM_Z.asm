.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_877720:byte
extern unk_877724:byte
public ?WithinEpsilon@@YGHMM@Z
public loc_76619a
public loc_76619c
public loc_76619e
.text segment byte public use32 'CODE'
?WithinEpsilon@@YGHMM@Z:
fld dword ptr [esp + 4]
fsub dword ptr [esp + 8]
fld dword ptr ds:[unk_877724]
fcomp st(1)
fnstsw ax
test ah, 041h
jp short loc_76619a
fcomp dword ptr ds:[unk_877720]
fnstsw ax
test ah, 041h
jp short loc_76619c
xor eax, eax
inc eax
jmp short loc_76619e
loc_76619a:
fstp st(0)
loc_76619c:
xor eax, eax
loc_76619e:
ret 8
.text ends
end
