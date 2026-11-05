.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _free:near
extern _sub_72EEF0:near
extern _sub_72F3F0:near
extern unk_858c54:byte
extern unk_c87b40:byte
extern unk_c87b88:byte
extern unk_c87b8c:byte
extern unk_c87bd0:byte
extern unk_c87bd4:byte
public _sub_72F640
public loc_72f66a
public loc_72f699
public loc_72f6c0
public loc_72f6d3
public loc_72f6e9
public loc_72f706
public loc_72f729
public loc_72f73c
public loc_72f74e
public loc_72f75c
.text segment byte public use32 'CODE'
_sub_72F640:
mov eax, dword ptr ds:[unk_c87bd0]
push ebx
mov ebx, dword ptr [esp + 8]
cmp ebx, eax
push edi
jb short loc_72f66a
cmp ebx, dword ptr ds:[unk_c87bd4]
jae short loc_72f66a
mov eax, dword ptr [esp + 010h]
push eax
push ebx
mov ecx, offset unk_c87bd0
call near ptr _sub_72EEF0
pop edi
pop ebx
ret
loc_72f66a:
cmp ebx, dword ptr ds:[unk_c87b88]
push ebp
push esi
jb short loc_72f6e9
cmp ebx, dword ptr ds:[unk_c87b8c]
jae short loc_72f6e9
mov esi, dword ptr [esp + 018h]
cmp esi, 0800h
push esi
ja short loc_72f699
push ebx
mov ecx, offset unk_c87b88
call near ptr _sub_72EEF0
pop esi
pop ebp
pop edi
pop ebx
ret
loc_72f699:
call near ptr _sub_72F3F0
mov ebp, eax
add esp, 4
test ebp, ebp
je near ptr loc_72f75c
test esi, esi
fild dword ptr [ebx - 010h]
mov dword ptr [esp + 014h], esi
fild dword ptr [esp + 014h]
jge short loc_72f6c0
fadd dword ptr ds:[unk_858c54]
loc_72f6c0:
fst dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_72f6d3
fstp st(0)
fld dword ptr [esp + 014h]
loc_72f6d3:
call near ptr __ftol2
mov ecx, eax
mov edx, ecx
shr ecx, 2
mov esi, ebx
mov edi, ebp
rep movsd
mov ecx, edx
jmp short loc_72f74e
loc_72f6e9:
mov esi, dword ptr [esp + 018h]
cmp esi, 0800h
push esi
jbe short loc_72f706
push ebx
mov ecx, offset unk_c87b40
call near ptr _sub_72EEF0
pop esi
pop ebp
pop edi
pop ebx
ret
loc_72f706:
call near ptr _sub_72F3F0
mov ebp, eax
add esp, 4
test ebp, ebp
je short loc_72f75c
test esi, esi
fild dword ptr [ebx - 010h]
mov dword ptr [esp + 014h], esi
fild dword ptr [esp + 014h]
jge short loc_72f729
fadd dword ptr ds:[unk_858c54]
loc_72f729:
fst dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_72f73c
fstp st(0)
fld dword ptr [esp + 014h]
loc_72f73c:
call near ptr __ftol2
mov ecx, eax
shr ecx, 2
mov esi, ebx
mov edi, ebp
rep movsd
mov ecx, eax
loc_72f74e:
and ecx, 3
push ebx
rep movsb
call near ptr _free
add esp, 4
loc_72f75c:
pop esi
mov eax, ebp
pop ebp
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
