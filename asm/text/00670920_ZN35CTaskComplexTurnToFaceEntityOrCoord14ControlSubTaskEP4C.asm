.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK35CTaskComplexTurnToFaceEntityOrCoord20ComputeTargetHeadingEP4CPed:near
public _ZN35CTaskComplexTurnToFaceEntityOrCoord14ControlSubTaskEP4CPed
public loc_67098e
public loc_6709cb
public loc_6709e4
public loc_6709e6
.text segment byte public use32 'CODE'
_ZN35CTaskComplexTurnToFaceEntityOrCoord14ControlSubTaskEP4CPed:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 010h]
test al, al
je near ptr loc_6709e6
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov eax, dword ptr [esp + 0Ch]
je short loc_67098e
push eax
call near ptr _ZNK35CTaskComplexTurnToFaceEntityOrCoord20ComputeTargetHeadingEP4CPed
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [esi + 020h]
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr [esi + 8]
fcom dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], edx
fnstsw ax
test ah, 044h
jp short loc_6709cb
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 044h
jp short loc_6709cb
fld dword ptr [ecx + 010h]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 044h
jnp short loc_6709e4
mov eax, edx
fstp dword ptr [ecx + 8]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 010h], edx
mov eax, dword ptr [esi + 8]
pop esi
pop ecx
ret 4
loc_67098e:
mov ecx, dword ptr [esi + 024h]
fld dword ptr [eax + 0558h]
mov edx, dword ptr [esi + 020h]
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr [esi + 8]
fcom dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], edx
fnstsw ax
test ah, 044h
jp short loc_6709cb
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 044h
jp short loc_6709cb
fld dword ptr [ecx + 010h]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 044h
jnp short loc_6709e4
loc_6709cb:
mov eax, dword ptr [esp + 0Ch]
fstp dword ptr [ecx + 8]
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 010h], edx
mov eax, dword ptr [esi + 8]
pop esi
pop ecx
ret 4
loc_6709e4:
fstp st(0)
loc_6709e6:
mov eax, dword ptr [esi + 8]
pop esi
pop ecx
ret 4
db 090h,090h
.text ends
end
