.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __d_inttype:near
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_8e3598:byte
extern unk_8e35a0:byte
extern unk_8e35b8:byte
public __powhlp
public loc_82a95d
public loc_82a99f
public loc_82a9ad
public loc_82a9ce
public loc_82a9ec
public loc_82aa0a
public loc_82aa15
public loc_82aa28
public loc_82aa2c
public loc_82aa30
public loc_82aa68
public loc_82aa70
public loc_82aa8d
public loc_82aa8f
public loc_82aa97
public loc_82aa99
public loc_82aa9c
public loc_82aa9e
.text segment byte public use32 'CODE'
__powhlp:
push ebp
mov ebp, esp
push ecx
push ecx
fld qword ptr [ebp + 8]
push esi
fcom qword ptr ds:[unk_859ef8]
xor edx, edx
xor esi, esi
fnstsw ax
test ah, 5
jp short loc_82a95d
fchs
loc_82a95d:
mov eax, 07FF00000h
fstp qword ptr [ebp - 8]
cmp dword ptr [ebp + 014h], eax
mov ecx, 0FFF00000h
jne short loc_82a9ad
cmp dword ptr [ebp + 010h], edx
jne short loc_82a9ec
fld qword ptr [ebp - 8]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
je near ptr loc_82aa0a
fld qword ptr [ebp - 8]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 5
mov eax, dword ptr [ebp + 018h]
jnp near ptr loc_82aa28
loc_82a99f:
fld qword ptr ds:[unk_8e35a0]
xor esi, esi
inc esi
jmp near ptr loc_82aa9c
loc_82a9ad:
cmp dword ptr [ebp + 014h], ecx
jne short loc_82a9ec
cmp dword ptr [ebp + 010h], edx
jne short loc_82a9ec
fld qword ptr [ebp - 8]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_82a9ce
fldz
jmp near ptr loc_82aa99
loc_82a9ce:
fld qword ptr [ebp - 8]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 5
mov eax, dword ptr [ebp + 018h]
jp short loc_82a99f
fld qword ptr ds:[unk_8e3598]
jmp near ptr loc_82aa9c
loc_82a9ec:
cmp dword ptr [ebp + 0Ch], eax
jne short loc_82aa30
cmp dword ptr [ebp + 8], edx
jne near ptr loc_82aa9e
fld qword ptr [ebp + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_82aa15
loc_82aa0a:
fld qword ptr ds:[unk_8e3598]
jmp near ptr loc_82aa99
loc_82aa15:
fld qword ptr [ebp + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
mov eax, dword ptr [ebp + 018h]
jp short loc_82aa2c
loc_82aa28:
fldz
jmp short loc_82aa9c
loc_82aa2c:
fld1
jmp short loc_82aa9c
loc_82aa30:
cmp dword ptr [ebp + 0Ch], ecx
jne short loc_82aa9e
cmp dword ptr [ebp + 8], edx
jne short loc_82aa9e
fld qword ptr [ebp + 010h]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __d_inttype
fld qword ptr [ebp + 010h]
pop ecx
fcomp qword ptr ds:[unk_859ef8]
pop ecx
mov ecx, eax
fnstsw ax
test ah, 041h
jne short loc_82aa70
cmp ecx, 1
fld qword ptr ds:[unk_8e3598]
jne short loc_82aa68
fchs
loc_82aa68:
fstp qword ptr [ebp + 010h]
fld qword ptr [ebp + 010h]
jmp short loc_82aa99
loc_82aa70:
fld qword ptr [ebp + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_82aa97
cmp ecx, 1
jne short loc_82aa8d
fld qword ptr ds:[unk_8e35b8]
jmp short loc_82aa8f
loc_82aa8d:
fldz
loc_82aa8f:
fstp qword ptr [ebp + 010h]
fld qword ptr [ebp + 010h]
jmp short loc_82aa99
loc_82aa97:
fld1
loc_82aa99:
mov eax, dword ptr [ebp + 018h]
loc_82aa9c:
fstp qword ptr [eax]
loc_82aa9e:
mov eax, esi
pop esi
leave
ret
.text ends
end
