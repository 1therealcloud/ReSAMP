.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad16GetPedWalkUpDownEv:near
extern _ZN4CPad19GetPedWalkLeftRightEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern fZero:byte
public _sub_5E1A00
public loc_5e1a19
public loc_5e1a94
public loc_5e1ab4
public loc_5e1ad6
public loc_5e1af6
.text segment byte public use32 'CODE'
_sub_5E1A00:
sub esp, 8
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e1a19
cmp eax, 1
jne near ptr loc_5e1af6
loc_5e1a19:
mov eax, dword ptr [esi + 0480h]
test eax, eax
je near ptr loc_5e1af6
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad19GetPedWalkLeftRightEv
movsx eax, ax
mov dword ptr [esp + 8], eax
push 0
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp + 8]
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad16GetPedWalkUpDownEv
movsx ecx, ax
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fst dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fld dword ptr [esp + 4]
fnstsw ax
test ah, 044h
jp short loc_5e1ab4
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5e1a94
mov edx, dword ptr [esi + 0480h]
mov dword ptr [edx + 050h], 0BFC90FDBh
jmp short loc_5e1ad6
loc_5e1a94:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5e1ad6
mov eax, dword ptr [esi + 0480h]
mov dword ptr [eax + 050h], 03FC90FDBh
jmp short loc_5e1ad6
loc_5e1ab4:
mov ecx, dword ptr [esp + 8]
fchs
push edi
mov edi, dword ptr [esi + 0480h]
push ecx
push ecx
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [edi + 050h]
add esp, 010h
pop edi
loc_5e1ad6:
mov esi, dword ptr [esi + 0480h]
fld dword ptr [esp + 010h]
fadd dword ptr [esi + 050h]
push ecx
fstp dword ptr [esp]
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 4
pop esi
add esp, 8
ret 4
loc_5e1af6:
fld dword ptr ds:[fZero]
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
