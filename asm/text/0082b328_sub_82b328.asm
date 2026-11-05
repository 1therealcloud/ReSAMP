.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __copysign:near
extern __ctrlfp:near
extern __frnd:near
extern __handle_qnan1:near
extern __sptype:near
extern sub_82e6ff:near
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_8e3448:byte
extern unk_8e35a0:byte
public sub_82b328
public loc_82b3a7
public loc_82b3cf
public loc_82b3ff
public loc_82b439
public loc_82b442
public loc_82b445
.text segment byte public use32 'CODE'
sub_82b328:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
push edi
push 0
push 0
call near ptr __ctrlfp
mov esi, 0FFFFh
push esi
push dword ptr ds:[unk_8e3448]
mov ebx, eax
call near ptr __ctrlfp
mov edi, dword ptr [ebp + 0Eh]
add esp, 010h
mov eax, edi
and ax, 07FF0h
cmp ax, 07FF0h
push ecx
push ecx
jne near ptr loc_82b3ff
fld qword ptr ds:[unk_8e35a0]
mov edi, dword ptr [ebp + 010h]
fstp qword ptr [edi]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
call near ptr __sptype
test eax, eax
pop ecx
pop ecx
jle short loc_82b3cf
cmp eax, 2
jle short loc_82b3a7
cmp eax, 3
jne short loc_82b3cf
fld qword ptr [ebp + 8]
push ebx
push ecx
fstp qword ptr [edi]
fld qword ptr [ebp + 8]
push ecx
fstp qword ptr [esp]
push 01Ch
call near ptr __handle_qnan1
add esp, 010h
jmp near ptr loc_82b445
loc_82b3a7:
fld qword ptr [ebp + 8]
sub esp, 010h
fstp qword ptr [edi]
fld qword ptr [ebp + 8]
fstp qword ptr [esp + 8]
fldz
fstp qword ptr [esp]
call near ptr __copysign
fstp qword ptr [ebp - 8]
push esi
push ebx
call near ptr __ctrlfp
add esp, 018h
jmp short loc_82b442
loc_82b3cf:
fld qword ptr [ebp + 8]
push ebx
fadd qword ptr ds:[unk_85a310]
sub esp, 010h
fstp qword ptr [ebp - 8]
fld qword ptr [ebp - 8]
fstp qword ptr [edi]
fld qword ptr [ebp - 8]
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 01Ch
push 8
call near ptr sub_82e6ff
add esp, 01Ch
jmp short loc_82b445
loc_82b3ff:
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
call near ptr __frnd
mov eax, dword ptr [ebp + 010h]
fstp qword ptr [ebp - 8]
fld qword ptr [ebp - 8]
pop ecx
fstp qword ptr [eax]
pop ecx
fld qword ptr [ebp + 8]
fsub qword ptr [ebp - 8]
fstp qword ptr [ebp - 8]
fld qword ptr [ebp - 8]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_82b439
and di, 08000h
or word ptr [ebp - 2], di
loc_82b439:
push esi
push ebx
call near ptr __ctrlfp
pop ecx
pop ecx
loc_82b442:
fld qword ptr [ebp - 8]
loc_82b445:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
