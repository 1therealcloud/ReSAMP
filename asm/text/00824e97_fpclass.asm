.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __sptype:near
extern unk_859ef8:byte
public __fpclass
public loc_824ec8
public loc_824eca
public loc_824ecd
public loc_824ed1
public loc_824ed8
public loc_824ef3
public loc_824f03
public loc_824f21
.text segment byte public use32 'CODE'
__fpclass:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 0Eh]
mov ecx, 07FF0h
mov edx, eax
and edx, ecx
cmp dx, cx
jne short loc_824ed8
fld qword ptr [ebp + 8]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __sptype
dec eax
pop ecx
pop ecx
je short loc_824ed1
dec eax
je short loc_824ecd
dec eax
je short loc_824ec8
xor eax, eax
inc eax
pop ebp
ret
loc_824ec8:
push 2
loc_824eca:
pop eax
pop ebp
ret
loc_824ecd:
push 4
jmp short loc_824eca
loc_824ed1:
mov eax, 0200h
pop ebp
ret
loc_824ed8:
and eax, 08000h
test dx, dx
mov ecx, eax
jne short loc_824f03
test dword ptr [ebp + 0Ch], 0FFFFFh
jne short loc_824ef3
cmp dword ptr [ebp + 8], 0
je short loc_824f03
loc_824ef3:
mov eax, ecx
neg eax
sbb eax, eax
and eax, 0FFFFFF90h
add eax, 080h
pop ebp
ret
loc_824f03:
fld qword ptr [ebp + 8]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
mov eax, ecx
jp short loc_824f21
neg eax
sbb eax, eax
and eax, 0FFFFFFE0h
add eax, 040h
pop ebp
ret
loc_824f21:
neg eax
sbb eax, eax
and eax, 0FFFFFF08h
add eax, 0100h
pop ebp
ret
db 0CCh,0CCh,0CCh
.text ends
end
