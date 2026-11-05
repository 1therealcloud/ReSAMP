.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858ca0:byte
public sub_667a10
public loc_667a23
public loc_667a26
public loc_667a5b
public loc_667a70
public loc_667a83
public loc_667a86
public loc_667a9b
public loc_667aae
public loc_667ab1
public loc_667ac4
.text segment byte public use32 'CODE'
sub_667a10:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 014h]
sub esp, 0Ch
test eax, eax
je short loc_667a23
add eax, 030h
jmp short loc_667a26
loc_667a23:
lea eax, [edx + 4]
loc_667a26:
push esi
mov esi, dword ptr [eax]
mov dword ptr [esp + 4], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], eax
test byte ptr [edx + 0478h], 040h
mov dword ptr [esp + 8], esi
pop esi
jne short loc_667a5b
fld dword ptr [esp + 8]
fsub dword ptr [ecx + 014h]
fabs
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_667ac4
loc_667a5b:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_667a70
mov al, byte ptr [ecx + 01Ch]
or al, 1
jmp short loc_667a83
loc_667a70:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_667a86
mov al, byte ptr [ecx + 01Ch]
or al, 2
loc_667a83:
mov byte ptr [ecx + 01Ch], al
loc_667a86:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 5
jp short loc_667a9b
mov al, byte ptr [ecx + 01Ch]
or al, 4
jmp short loc_667aae
loc_667a9b:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
jne short loc_667ab1
mov al, byte ptr [ecx + 01Ch]
or al, 8
loc_667aae:
mov byte ptr [ecx + 01Ch], al
loc_667ab1:
mov cl, byte ptr [ecx + 01Ch]
and cl, 0Fh
cmp cl, 0Fh
jne short loc_667ac4
mov al, 1
add esp, 0Ch
ret 4
loc_667ac4:
xor al, al
add esp, 0Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
