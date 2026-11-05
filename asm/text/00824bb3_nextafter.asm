.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ctrlfp:near
extern __decomp:near
extern __handle_qnan2:near
extern __set_exp:near
extern sub_82e7bd:near
extern unk_859ef8:byte
public __nextafter
public loc_824bf1
public loc_824c0b
public loc_824c20
public loc_824c46
public loc_824c5d
public loc_824c81
public loc_824cab
public loc_824cb2
public loc_824cc9
public loc_824ce0
public loc_824cf7
public loc_824d0e
public loc_824d27
public loc_824d2b
public loc_824d3a
public loc_824d3f
public loc_824d41
public loc_824d56
public loc_824da9
public loc_824db8
public loc_824dc7
public loc_824e18
public loc_824e22
public loc_824e32
public loc_824e4f
.text segment byte public use32 'CODE'
__nextafter:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
push esi
push edi
mov esi, 0FFFFh
push esi
push 0133Fh
call near ptr __ctrlfp
mov edi, dword ptr [ebp + 0Eh]
mov edx, dword ptr [ebp + 8]
pop ecx
mov dword ptr [ebp - 4], eax
pop ecx
mov ecx, 07FF0h
mov eax, edi
and ax, cx
cmp ax, cx
je short loc_824bf1
mov eax, dword ptr [ebp + 016h]
and ax, cx
cmp ax, cx
jne short loc_824c5d
loc_824bf1:
mov eax, 07FF8h
and edi, eax
cmp di, cx
mov ebx, 07FFFFh
jne short loc_824c0b
test dword ptr [ebp + 0Ch], ebx
jne short loc_824c20
test edx, edx
jne short loc_824c20
loc_824c0b:
mov esi, dword ptr [ebp + 016h]
and esi, eax
cmp si, cx
jne short loc_824c46
test dword ptr [ebp + 014h], ebx
jne short loc_824c20
cmp dword ptr [ebp + 010h], 0
je short loc_824c46
loc_824c20:
push dword ptr [ebp - 4]
fld qword ptr [ebp + 8]
fadd qword ptr [ebp + 010h]
sub esp, 018h
fstp qword ptr [esp + 010h]
fld qword ptr [ebp + 010h]
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 026h
push 8
jmp near ptr loc_824e18
loc_824c46:
cmp di, ax
je near ptr loc_824e32
cmp si, ax
je near ptr loc_824e32
mov esi, 0FFFFh
loc_824c5d:
fld qword ptr [ebp + 8]
fld qword ptr [ebp + 010h]
fcomp st(1)
fnstsw ax
test ah, 044h
jp short loc_824c81
push esi
fstp st(0)
push dword ptr [ebp - 4]
call near ptr __ctrlfp
fld qword ptr [ebp + 8]
pop ecx
pop ecx
jmp near ptr loc_824e4f
loc_824c81:
fld qword ptr ds:[unk_859ef8]
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 044h
jp short loc_824cb2
fld qword ptr [ebp + 010h]
mov dword ptr [ebp - 01Ch], 1
fcomp st(2)
fnstsw ax
test ah, 041h
jne short loc_824cab
and dword ptr [ebp - 018h], 0
jmp short loc_824cb2
loc_824cab:
mov dword ptr [ebp - 018h], 080000000h
loc_824cb2:
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_824cc9
fld qword ptr [ebp + 010h]
fcomp st(2)
fnstsw ax
test ah, 5
jnp short loc_824ce0
loc_824cc9:
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_824cf7
fld qword ptr [ebp + 010h]
fcomp st(2)
fnstsw ax
test ah, 041h
jne short loc_824cf7
loc_824ce0:
test edx, edx
fstp st(0)
lea eax, [edx - 1]
fstp st(0)
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 018h], eax
jne short loc_824d41
dec eax
jmp short loc_824d3a
loc_824cf7:
fld st(1)
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_824d0e
fld qword ptr [ebp + 010h]
fcomp st(2)
fnstsw ax
test ah, 041h
je short loc_824d27
loc_824d0e:
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_824d3f
fld qword ptr [ebp + 010h]
fcompp
fnstsw ax
test ah, 5
jp short loc_824d41
jmp short loc_824d2b
loc_824d27:
fstp st(0)
fstp st(0)
loc_824d2b:
mov eax, dword ptr [ebp + 0Ch]
inc edx
test edx, edx
mov dword ptr [ebp - 01Ch], edx
mov dword ptr [ebp - 018h], eax
jne short loc_824d41
inc eax
loc_824d3a:
mov dword ptr [ebp - 018h], eax
jmp short loc_824d41
loc_824d3f:
fstp st(0)
loc_824d41:
test word ptr [ebp - 016h], cx
jne short loc_824da9
test dword ptr [ebp - 018h], 0FFFFFh
jne short loc_824d56
cmp dword ptr [ebp - 01Ch], 0
je short loc_824da9
loc_824d56:
fld qword ptr [ebp - 01Ch]
lea eax, [ebp - 8]
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __decomp
mov eax, dword ptr [ebp - 8]
fstp qword ptr [ebp - 010h]
fld qword ptr [ebp - 010h]
add esp, 0Ch
add eax, 0600h
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __set_exp
add esp, 0Ch
fstp qword ptr [ebp - 01Ch]
push dword ptr [ebp - 4]
fld qword ptr [ebp - 01Ch]
sub esp, 018h
fstp qword ptr [esp + 010h]
fld qword ptr [ebp + 010h]
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 026h
push 012h
jmp short loc_824e18
loc_824da9:
cmp dword ptr [ebp - 018h], 07FF00000h
jne short loc_824db8
cmp dword ptr [ebp - 01Ch], 0
je short loc_824dc7
loc_824db8:
cmp dword ptr [ebp - 018h], 0FFF00000h
jne short loc_824e22
cmp dword ptr [ebp - 01Ch], 0
jne short loc_824e22
loc_824dc7:
fld qword ptr [ebp - 01Ch]
lea eax, [ebp - 8]
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __decomp
mov eax, dword ptr [ebp - 8]
fstp qword ptr [ebp - 010h]
fld qword ptr [ebp - 010h]
add esp, 0Ch
add eax, 0FFFFFA00h
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __set_exp
add esp, 0Ch
fstp qword ptr [ebp - 01Ch]
push dword ptr [ebp - 4]
fld qword ptr [ebp - 01Ch]
sub esp, 018h
fstp qword ptr [esp + 010h]
fld qword ptr [ebp + 010h]
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 026h
push 011h
loc_824e18:
call near ptr sub_82e7bd
add esp, 024h
jmp short loc_824e4f
loc_824e22:
push esi
push dword ptr [ebp - 4]
call near ptr __ctrlfp
fld qword ptr [ebp - 01Ch]
pop ecx
pop ecx
jmp short loc_824e4f
loc_824e32:
push dword ptr [ebp - 4]
fld qword ptr [ebp + 010h]
sub esp, 010h
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 026h
call near ptr __handle_qnan2
add esp, 018h
loc_824e4f:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
