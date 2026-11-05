.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_794389:near
public sub_7944ad
public loc_7944e4
public loc_7944ec
public loc_7944f0
public loc_7944f4
public loc_7944f8
public loc_7944fa
public loc_794500
public loc_794504
public loc_79451a
.text segment byte public use32 'CODE'
sub_7944ad:
push esi
fldz
mov esi, dword ptr [esp + 8]
push edi
xor edi, edi
test esi, esi
push 5
lea eax, [ecx + 020h]
pop edx
je short loc_79451a
cmp dword ptr [esi + 4], 2
jne short loc_79451a
lea eax, [esi + 010h]
mov esi, dword ptr [eax]
dec esi
dec esi
je short loc_794504
dec esi
je short loc_794500
dec esi
je short loc_7944f8
dec esi
je short loc_7944f4
dec esi
je short loc_7944f0
dec esi
je short loc_7944ec
dec esi
jne short loc_79451a
push 0Ch
loc_7944e4:
fstp st(0)
pop edx
fld qword ptr [eax + 8]
jmp short loc_79451a
loc_7944ec:
push 0Bh
jmp short loc_7944e4
loc_7944f0:
push 0Ah
jmp short loc_7944e4
loc_7944f4:
push 9
jmp short loc_7944e4
loc_7944f8:
push 8
loc_7944fa:
mov edi, dword ptr [eax + 8]
pop edx
jmp short loc_79451a
loc_794500:
push 4
jmp short loc_7944fa
loc_794504:
mov esi, dword ptr [eax + 8]
mov edx, esi
and edx, 0BFFFFFFFh
or edx, 020000000h
shr edx, 01Dh
mov edi, esi
loc_79451a:
push eax
push ecx
push ecx
fstp qword ptr [esp]
push edi
push edx
call near ptr sub_794389
pop edi
pop esi
ret 4
.text ends
end
