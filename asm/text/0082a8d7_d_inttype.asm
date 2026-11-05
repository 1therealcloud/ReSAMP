.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __fpclass:near
extern __frnd:near
extern unk_86f990:byte
public __d_inttype
public loc_82a938
public loc_82a93d
.text segment byte public use32 'CODE'
__d_inttype:
push ebp
mov ebp, esp
push ecx
push ecx
fld qword ptr [ebp + 8]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __fpclass
test al, 090h
pop ecx
pop ecx
jne short loc_82a93d
fld qword ptr [ebp + 8]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __frnd
fstp qword ptr [ebp - 8]
pop ecx
fld qword ptr [ebp - 8]
pop ecx
fcomp qword ptr [ebp + 8]
fnstsw ax
test ah, 044h
jp short loc_82a93d
fld qword ptr [ebp + 8]
push ecx
fdiv qword ptr ds:[unk_86f990]
push ecx
fstp qword ptr [ebp - 8]
fld qword ptr [ebp - 8]
fstp qword ptr [esp]
call near ptr __frnd
fcomp qword ptr [ebp - 8]
pop ecx
pop ecx
fnstsw ax
test ah, 044h
jp short loc_82a938
push 2
pop eax
leave
ret
loc_82a938:
xor eax, eax
inc eax
leave
ret
loc_82a93d:
xor eax, eax
leave
ret
.text ends
end
