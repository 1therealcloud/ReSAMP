.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __set_exp:near
extern unk_859ef8:byte
public __decomp
public loc_82dfd7
public loc_82dfef
public loc_82e009
public loc_82e00d
public loc_82e01a
public loc_82e01e
public loc_82e030
public loc_82e043
public loc_82e066
.text segment byte public use32 'CODE'
__decomp:
push ebp
mov ebp, esp
push ecx
push ecx
fld qword ptr [ebp + 8]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_82dfd7
fldz
xor edx, edx
jmp near ptr loc_82e066
loc_82dfd7:
xor ecx, ecx
test word ptr [ebp + 0Eh], 07FF0h
jne short loc_82e043
test dword ptr [ebp + 0Ch], 0FFFFFh
jne short loc_82dfef
cmp dword ptr [ebp + 8], ecx
je short loc_82e043
loc_82dfef:
fld qword ptr [ebp + 8]
mov edx, 0FFFFFC03h
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jp short loc_82e009
xor eax, eax
inc eax
jmp short loc_82e01e
loc_82e009:
xor eax, eax
jmp short loc_82e01e
loc_82e00d:
shl dword ptr [ebp + 0Ch], 1
test byte ptr [ebp + 0Bh], 080h
je short loc_82e01a
or dword ptr [ebp + 0Ch], 1
loc_82e01a:
shl dword ptr [ebp + 8], 1
dec edx
loc_82e01e:
test byte ptr [ebp + 0Eh], 010h
je short loc_82e00d
and byte ptr [ebp + 0Eh], 0EFh
cmp eax, ecx
je short loc_82e030
or byte ptr [ebp + 0Fh], 080h
loc_82e030:
fld qword ptr [ebp + 8]
push ecx
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __set_exp
add esp, 0Ch
jmp short loc_82e066
loc_82e043:
fld qword ptr [ebp + 8]
push ecx
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __set_exp
mov edx, dword ptr [ebp + 0Eh]
shr edx, 4
and edx, 07FFh
add esp, 0Ch
sub edx, 03FEh
loc_82e066:
mov eax, dword ptr [ebp + 010h]
fstp qword ptr [ebp - 8]
fld qword ptr [ebp - 8]
mov dword ptr [eax], edx
leave
ret
.text ends
end
