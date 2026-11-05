.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_4ac050:near
extern sub_4b2850:near
public sub_4ab900
public loc_4ab920
public loc_4ab92f
public loc_4ab967
public loc_4ab974
.text segment byte public use32 'CODE'
sub_4ab900:
push ecx
push ebx
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 8]
xor ebx, ebx
test eax, eax
mov dword ptr [esp + 8], 0
jle short loc_4ab974
push esi
push edi
mov edi, dword ptr [esp + 018h]
lea esi, [ebp + 0Ch]
nop
loc_4ab920:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx]
call dword ptr [eax + 028h]
cmp eax, edi
je short loc_4ab92f
test edi, edi
jne short loc_4ab967
loc_4ab92f:
mov ecx, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [esi]
push edi
call near ptr sub_4b2850
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4ab967
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
push edx
push eax
call near ptr sub_4ac050
fadd dword ptr [esp + 018h]
add esp, 8
fstp dword ptr [esp + 010h]
loc_4ab967:
mov eax, dword ptr [ebp + 8]
inc ebx
add esi, 4
cmp ebx, eax
jl short loc_4ab920
pop edi
pop esi
loc_4ab974:
fld dword ptr [esp + 8]
pop ebp
pop ebx
pop ecx
ret 8
db 090h,090h
.text ends
end
