.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6673b0:near
public sub_6677c0
public loc_6677db
public loc_667801
public loc_667850
public loc_66785c
.text segment byte public use32 'CODE'
sub_6677c0:
sub esp, 8
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx]
push esi
cmp edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
je short loc_6677db
xor al, al
pop esi
add esp, 8
ret 4
loc_6677db:
push ebx
push ebp
xor ebp, ebp
test edx, edx
push edi
jle short loc_66785c
mov edx, ecx
sub edx, eax
lea esi, [eax + 0148h]
sub eax, ecx
lea ebx, [ecx + 4]
lea edi, [ecx + 0144h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 01Ch], eax
loc_667801:
fld dword ptr [edi]
fcomp dword ptr [esi - 4]
fnstsw ax
test ah, 044h
jp short loc_667850
fld dword ptr [edx + esi*1]
fcomp dword ptr [esi]
fnstsw ax
test ah, 044h
jp short loc_667850
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 044h
jp short loc_667850
mov eax, dword ptr [esp + 01Ch]
add eax, ebx
push eax
mov ecx, ebx
call near ptr sub_6673b0
test al, al
je short loc_667850
mov eax, dword ptr [esp + 010h]
inc ebp
add esi, 0Ch
add edi, 0Ch
add ebx, 028h
cmp ebp, eax
jge short loc_66785c
mov edx, dword ptr [esp + 014h]
jmp short loc_667801
loc_667850:
pop edi
pop ebp
pop ebx
xor al, al
pop esi
add esp, 8
ret 4
loc_66785c:
pop edi
pop ebp
pop ebx
mov al, 1
pop esi
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
