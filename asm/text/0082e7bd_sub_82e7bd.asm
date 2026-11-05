.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ctrlfp:near
extern __errcode:near
extern __handle_exc:near
extern __raise_exc:near
extern __umatherr:near
extern sub_82aad4:near
extern unk_8e31bc:byte
extern unk_8e3ae0:byte
extern unknown_libname_80:near
public sub_82e7bd
public loc_82e822
public loc_82e862
public loc_82e87c
.text segment byte public use32 'CODE'
sub_82e7bd:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 080h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push dword ptr [ebp + 028h]
mov dword ptr [esp + 080h], eax
lea eax, [ebp + 020h]
push eax
push dword ptr [ebp + 8]
call near ptr __handle_exc
add esp, 0Ch
test eax, eax
jne short loc_82e822
mov eax, dword ptr [esp + 040h]
fld qword ptr [ebp + 018h]
and eax, 0FFFFFFE3h
fstp qword ptr [esp + 030h]
or eax, 3
mov dword ptr [esp + 040h], eax
lea eax, [ebp + 020h]
push eax
lea eax, [ebp + 010h]
push eax
push dword ptr [ebp + 0Ch]
lea eax, [ebp + 028h]
push dword ptr [ebp + 8]
push eax
lea eax, [esp + 014h]
push eax
call near ptr __raise_exc
add esp, 018h
loc_82e822:
push dword ptr [ebp + 8]
call near ptr __errcode
add esp, 4
cmp dword ptr ds:[unk_8e3ae0], 0
jne short loc_82e862
test eax, eax
je short loc_82e862
push dword ptr [ebp + 028h]
fld qword ptr [ebp + 020h]
sub esp, 018h
fstp qword ptr [esp + 010h]
fld qword ptr [ebp + 018h]
fstp qword ptr [esp + 8]
fld qword ptr [ebp + 010h]
fstp qword ptr [esp]
push dword ptr [ebp + 0Ch]
push eax
call near ptr __umatherr
add esp, 024h
jmp short loc_82e87c
loc_82e862:
push eax
call near ptr unknown_libname_80
mov dword ptr [esp], 0FFFFh
push dword ptr [ebp + 028h]
call near ptr __ctrlfp
fld qword ptr [ebp + 020h]
pop ecx
pop ecx
loc_82e87c:
mov ecx, dword ptr [esp + 07Ch]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
mov esp, ebp
pop ebp
ret
.text ends
end
