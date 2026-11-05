.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __copysign:near
extern __ctrlfp:near
extern __decomp:near
extern __handle_qnan2:near
extern __set_exp:near
extern __sptype:near
extern sub_82e7bd:near
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_8e3598:byte
public _ldexp
public loc_82dd56
public loc_82dd83
public loc_82dd90
public loc_82dda1
public loc_82ddc3
public loc_82ddd0
public loc_82de02
public loc_82de11
public loc_82de48
public loc_82de68
public loc_82de99
public loc_82dea7
public loc_82deb1
public loc_82decc
.text segment byte public use32 'CODE'
_ldexp:
push ebp
mov ebp, esp
sub esp, 0Ch
push esi
push edi
mov esi, 0FFFFh
push esi
push 0133Fh
call near ptr __ctrlfp
fld qword ptr [ebp + 8]
mov edi, eax
mov eax, dword ptr [ebp + 0Eh]
and ax, 07FF0h
cmp ax, 07FF0h
pop ecx
pop ecx
jne short loc_82dd83
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __sptype
test eax, eax
pop ecx
pop ecx
jle short loc_82dd56
cmp eax, 2
jle short loc_82dd90
cmp eax, 3
jne short loc_82dd56
fild dword ptr [ebp + 010h]
push edi
sub esp, 010h
fstp qword ptr [ebp - 0Ch]
fld qword ptr [ebp - 0Ch]
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 019h
call near ptr __handle_qnan2
add esp, 018h
jmp near ptr loc_82decc
loc_82dd56:
fld qword ptr [ebp + 8]
push edi
fadd qword ptr ds:[unk_85a310]
sub esp, 018h
fstp qword ptr [esp + 010h]
fild dword ptr [ebp + 010h]
fstp qword ptr [ebp - 0Ch]
fld qword ptr [ebp - 0Ch]
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 019h
push 8
jmp near ptr loc_82dea7
loc_82dd83:
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_82dda1
loc_82dd90:
push esi
push edi
call near ptr __ctrlfp
fld qword ptr [ebp + 8]
pop ecx
pop ecx
jmp near ptr loc_82decc
loc_82dda1:
fld qword ptr [ebp + 8]
lea eax, [ebp - 4]
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __decomp
mov eax, dword ptr [ebp + 010h]
fstp qword ptr [ebp - 0Ch]
add esp, 0Ch
test eax, eax
mov ecx, eax
jge short loc_82ddc3
neg ecx
loc_82ddc3:
cmp ecx, 07FFFFFFFh
jg short loc_82ddd0
mov ecx, dword ptr [ebp - 4]
add eax, ecx
loc_82ddd0:
cmp eax, 0A00h
fld qword ptr [ebp - 0Ch]
jle short loc_82de11
push edi
sub esp, 010h
fstp qword ptr [esp + 8]
fld qword ptr ds:[unk_8e3598]
fstp qword ptr [esp]
call near ptr __copysign
fstp qword ptr [esp + 8]
fild dword ptr [ebp + 010h]
fstp qword ptr [ebp - 0Ch]
fld qword ptr [ebp - 0Ch]
fstp qword ptr [esp]
push ecx
push ecx
loc_82de02:
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 019h
push 011h
jmp near ptr loc_82dea7
loc_82de11:
cmp eax, 0400h
jle short loc_82de48
add eax, 0FFFFFA00h
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __set_exp
fstp qword ptr [ebp - 0Ch]
add esp, 0Ch
fld qword ptr [ebp - 0Ch]
push edi
sub esp, 018h
fstp qword ptr [esp + 010h]
fild dword ptr [ebp + 010h]
fstp qword ptr [ebp - 0Ch]
fld qword ptr [ebp - 0Ch]
fstp qword ptr [esp + 8]
jmp short loc_82de02
loc_82de48:
cmp eax, 0FFFFF603h
jge short loc_82de68
fmul qword ptr ds:[unk_859ef8]
push edi
sub esp, 018h
fstp qword ptr [esp + 010h]
fild dword ptr [ebp + 010h]
fstp qword ptr [ebp - 0Ch]
fld qword ptr [ebp - 0Ch]
jmp short loc_82de99
loc_82de68:
cmp eax, 0FFFFFC03h
jge short loc_82deb1
add eax, 0600h
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __set_exp
fstp qword ptr [ebp - 0Ch]
add esp, 0Ch
fld qword ptr [ebp - 0Ch]
push edi
sub esp, 018h
fstp qword ptr [esp + 010h]
fild dword ptr [ebp + 010h]
fstp qword ptr [ebp - 0Ch]
fld qword ptr [ebp - 0Ch]
loc_82de99:
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 019h
push 012h
loc_82dea7:
call near ptr sub_82e7bd
add esp, 024h
jmp short loc_82decc
loc_82deb1:
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __set_exp
push esi
fstp qword ptr [ebp - 0Ch]
push edi
call near ptr __ctrlfp
fld qword ptr [ebp - 0Ch]
add esp, 014h
loc_82decc:
pop edi
pop esi
leave
ret
.text ends
end
