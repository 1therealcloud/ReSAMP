.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fTrainPlaneLODDistance:byte
extern unk_858b34:byte
extern unk_85a5b8:byte
extern unk_85a5bc:byte
public sub_49d4d0
public loc_49d4f2
public loc_49d514
public loc_49d51a
.text segment byte public use32 'CODE'
sub_49d4d0:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
jne short loc_49d4f2
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 5
jnp short loc_49d514
loc_49d4f2:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_85a5bc]
fnstsw ax
test ah, 041h
jne short loc_49d51a
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_85a5b8]
fnstsw ax
test ah, 5
jp short loc_49d51a
loc_49d514:
mov eax, 1
ret
loc_49d51a:
mov eax, 2
ret
.text ends
end
