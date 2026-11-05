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
extern unk_8e344c:byte
public _floor_1
public loc_82ba8c
public loc_82ba9a
public loc_82bab7
public loc_82bace
public loc_82badc
public loc_82baf6
public loc_82bafe
.text segment byte public use32 'CODE'
_floor_1:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
mov esi, 0FFFFh
push esi
push dword ptr ds:[unk_8e344c]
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
jne short loc_82bab7
call near ptr __sptype
test eax, eax
pop ecx
pop ecx
jle short loc_82ba9a
cmp eax, 2
jle short loc_82ba8c
cmp eax, 3
jne short loc_82ba9a
fld qword ptr [ebp + 8]
push ebx
push ecx
push ecx
fstp qword ptr [esp]
push 0Ch
call near ptr __handle_qnan1
add esp, 010h
jmp short loc_82bafe
loc_82ba8c:
push esi
push ebx
call near ptr __ctrlfp
fld qword ptr [ebp + 8]
pop ecx
pop ecx
jmp short loc_82bafe
loc_82ba9a:
fld qword ptr [ebp + 8]
push ebx
fadd qword ptr ds:[unk_85a310]
sub esp, 010h
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 0Ch
push 8
jmp short loc_82baf6
loc_82bab7:
call near ptr __frnd
fstp qword ptr [ebp - 8]
fld qword ptr [ebp - 8]
pop ecx
fcomp qword ptr [ebp + 8]
pop ecx
fnstsw ax
test ah, 044h
jp short loc_82badc
loc_82bace:
push esi
push ebx
call near ptr __ctrlfp
fld qword ptr [ebp - 8]
pop ecx
pop ecx
jmp short loc_82bafe
loc_82badc:
test bl, 020h
jne short loc_82bace
fld qword ptr [ebp - 8]
push ebx
sub esp, 010h
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 0Ch
push 010h
loc_82baf6:
call near ptr sub_82e6ff
add esp, 01Ch
loc_82bafe:
pop esi
pop ebx
leave
ret
.text ends
end
