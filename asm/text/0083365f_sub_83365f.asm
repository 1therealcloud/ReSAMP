.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ctrlfp:near
extern __handle_exc:near
extern __raise_exc:near
extern sub_82aad4:near
extern sub_833605:near
extern unk_8e31bc:byte
extern unk_8e3ae0:byte
extern unknown_libname_80:near
public sub_83365f
public loc_8336a6
public loc_8336ae
public loc_8336b2
public loc_8336b6
public loc_8336ba
public loc_8336bc
public loc_8336e8
public loc_8336fd
public loc_833716
public loc_83373f
public loc_833747
.text segment byte public use32 'CODE'
sub_83365f:
push ebp
mov ebp, esp
and esp, 0FFFFFFF0h
sub esp, 084h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
mov dword ptr [esp + 084h], eax
mov eax, dword ptr [ebp + 010h]
movzx ecx, word ptr [eax]
push esi
mov esi, dword ptr [ebp + 0Ch]
mov eax, dword ptr [esi]
dec eax
push edi
mov dword ptr [esp + 0Ch], ecx
je short loc_8336ba
dec eax
je short loc_8336b6
dec eax
je short loc_8336b2
dec eax
je short loc_8336ae
dec eax
je short loc_8336ba
dec eax
dec eax
je short loc_8336a6
dec eax
jne short loc_833716
push 010h
jmp short loc_8336bc
loc_8336a6:
mov dword ptr [esi], 1
jmp short loc_833716
loc_8336ae:
push 012h
jmp short loc_8336bc
loc_8336b2:
push 011h
jmp short loc_8336bc
loc_8336b6:
push 4
jmp short loc_8336bc
loc_8336ba:
push 8
loc_8336bc:
pop ebx
push ecx
lea edi, [esi + 018h]
push edi
push ebx
call near ptr __handle_exc
add esp, 0Ch
test eax, eax
jne short loc_833716
mov eax, dword ptr [ebp + 8]
cmp eax, 010h
je short loc_8336e8
cmp eax, 016h
je short loc_8336e8
cmp eax, 01Dh
je short loc_8336e8
and dword ptr [esp + 050h], 0FFFFFFFEh
jmp short loc_8336fd
loc_8336e8:
mov ecx, dword ptr [esp + 050h]
fld qword ptr [esi + 010h]
and ecx, 0FFFFFFE3h
fstp qword ptr [esp + 040h]
or ecx, 3
mov dword ptr [esp + 050h], ecx
loc_8336fd:
push edi
lea ecx, [esi + 8]
push ecx
push eax
push ebx
lea eax, [esp + 01Ch]
push eax
lea eax, [esp + 024h]
push eax
call near ptr __raise_exc
add esp, 018h
loc_833716:
push 0FFFFh
push dword ptr [esp + 010h]
call near ptr __ctrlfp
cmp dword ptr [esi], 8
pop ecx
pop ecx
je short loc_83373f
cmp dword ptr ds:[unk_8e3ae0], 0
jne short loc_83373f
push esi
call near ptr sub_833605
test eax, eax
pop ecx
jne short loc_833747
loc_83373f:
push dword ptr [esi]
call near ptr unknown_libname_80
pop ecx
loc_833747:
mov ecx, dword ptr [esp + 08Ch]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
.text ends
end
