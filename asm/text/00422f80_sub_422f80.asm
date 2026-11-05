.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_422e10:near
extern unk_858ef8:byte
extern unk_8a5b2c:byte
extern unk_8a5b44:byte
public sub_422f80
public loc_422fa0
public loc_422fd5
public loc_422feb
.text segment byte public use32 'CODE'
sub_422f80:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [esp + 0Ch], 0
mov esi, offset unk_8a5b2c
jmp short loc_422fa0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_422fa0:
mov ecx, dword ptr [esi]
lea eax, [esp + 010h]
push eax
push edi
push ecx
push ebx
call near ptr sub_422e10
add esp, 010h
test al, al
je short loc_422fd5
cmp esi, offset unk_8a5b2c
je short loc_422feb
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_422fd5
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 0Ch], edx
loc_422fd5:
add esi, 4
cmp esi, offset unk_8a5b44
jl short loc_422fa0
fld dword ptr [esp + 0Ch]
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_422feb:
fld dword ptr ds:[unk_858ef8]
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
