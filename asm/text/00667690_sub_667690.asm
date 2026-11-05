.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_667690
public loc_6676a3
public loc_6676b3
public loc_6676e3
public loc_6676eb
.text segment byte public use32 'CODE'
_sub_667690:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
push ebx
mov ebx, dword ptr [ecx]
cmp ebx, edx
je short loc_6676a3
xor al, al
pop ebx
ret 4
loc_6676a3:
push esi
push edi
xor edi, edi
test ebx, ebx
jle short loc_6676e3
lea esi, [ecx + 4]
lea edx, [eax + 8]
sub ecx, eax
loc_6676b3:
fld dword ptr [esi]
fcomp dword ptr [edx - 4]
fnstsw ax
test ah, 044h
jp short loc_6676eb
fld dword ptr [ecx + edx*1]
fcomp dword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_6676eb
fld dword ptr [esi + 8]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 044h
jp short loc_6676eb
inc edi
add edx, 0Ch
add esi, 0Ch
cmp edi, ebx
jl short loc_6676b3
loc_6676e3:
pop edi
pop esi
mov al, 1
pop ebx
ret 4
loc_6676eb:
pop edi
pop esi
xor al, al
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
