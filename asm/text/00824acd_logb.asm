.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ctrlfp:near
extern __decomp:near
extern __handle_qnan1:near
extern __sptype:near
extern sub_82e6ff:near
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_8e3598:byte
public __logb
public loc_824b29
public loc_824b34
public loc_824b51
public loc_824b78
public loc_824b82
public loc_824bac
public loc_824baf
.text segment byte public use32 'CODE'
__logb:
push ebp
mov ebp, esp
push ecx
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
jne short loc_824b51
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __sptype
test eax, eax
pop ecx
pop ecx
jle short loc_824b34
cmp eax, 2
jle short loc_824b29
cmp eax, 3
jne short loc_824b34
fld qword ptr [ebp + 8]
push edi
push ecx
push ecx
fstp qword ptr [esp]
push 025h
call near ptr __handle_qnan1
add esp, 010h
jmp near ptr loc_824baf
loc_824b29:
push esi
push edi
call near ptr __ctrlfp
pop ecx
pop ecx
jmp short loc_824bac
loc_824b34:
fld qword ptr [ebp + 8]
push edi
fadd qword ptr ds:[unk_85a310]
sub esp, 010h
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 025h
push 8
jmp short loc_824b78
loc_824b51:
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp short loc_824b82
fld qword ptr ds:[unk_8e3598]
push edi
sub esp, 010h
fchs
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 8]
fstp qword ptr [esp]
push 025h
push 4
loc_824b78:
call near ptr sub_82e6ff
add esp, 01Ch
jmp short loc_824baf
loc_824b82:
fld qword ptr [ebp + 8]
lea eax, [ebp - 4]
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __decomp
mov eax, dword ptr [ebp - 4]
fstp st(0)
dec eax
mov dword ptr [ebp + 0Ch], eax
fild dword ptr [ebp + 0Ch]
push esi
push edi
fstp qword ptr [ebp + 8]
call near ptr __ctrlfp
add esp, 014h
loc_824bac:
fld qword ptr [ebp + 8]
loc_824baf:
pop edi
pop esi
leave
ret
.text ends
end
