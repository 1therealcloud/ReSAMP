.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ctrlfp:near
extern __frnd:near
extern __handle_qnan1:near
extern __sptype:near
extern sub_82e6ff:near
extern unk_85a310:byte
extern unk_8e312c:byte
public _floor_0
public loc_828abb
public loc_828ac9
public loc_828ae6
public loc_828afd
public loc_828b0b
public loc_828b25
public loc_828b2d
.text segment byte public use32 'CODE'
_floor_0:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
mov esi, 0FFFFh
push esi
push dword ptr ds:[unk_8e312c]
call near ptr __ctrlfp
fld qword ptr [ebp + 8]
pop ecx
pop ecx
mov ebx, eax
mov eax, dword ptr [ebp + 0Eh]
push ecx
and ax, 07FF0h
cmp ax, 07FF0h
push ecx
fstp qword ptr [esp]
jne short loc_828ae6
call near ptr __sptype
test eax, eax
pop ecx
pop ecx
jle short loc_828ac9
cmp eax, 2
jle short loc_828abb
cmp eax, 3
jne short loc_828ac9
fld qword ptr [ebp + 8]
push ebx
push ecx
push ecx
fstp qword ptr [esp]
push 0Bh
call near ptr __handle_qnan1
add esp, 010h
jmp short loc_828b2d
loc_828abb:
push esi
push ebx
call near ptr __ctrlfp
fld qword ptr [ebp + 8]
pop ecx
pop ecx
jmp short loc_828b2d
loc_828ac9:
fld qword ptr [ebp + 8]
push ebx
fadd qword ptr ds:[unk_85a310]
sub esp, 010h
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 0Bh
push 8
jmp short loc_828b25
loc_828ae6:
call near ptr __frnd
fstp qword ptr [ebp - 8]
fld qword ptr [ebp - 8]
pop ecx
fcomp qword ptr [ebp + 8]
pop ecx
fnstsw ax
test ah, 044h
jp short loc_828b0b
loc_828afd:
push esi
push ebx
call near ptr __ctrlfp
fld qword ptr [ebp - 8]
pop ecx
pop ecx
jmp short loc_828b2d
loc_828b0b:
test bl, 020h
jne short loc_828afd
fld qword ptr [ebp - 8]
push ebx
sub esp, 010h
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 0Bh
push 010h
loc_828b25:
call near ptr sub_82e6ff
add esp, 01Ch
loc_828b2d:
pop esi
pop ebx
leave
ret
.text ends
end
