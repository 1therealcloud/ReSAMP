.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ctrlfp:near
extern sub_833605:near
extern unk_8e35c0:byte
extern unk_8e35c4:byte
extern unknown_libname_80:near
public __umatherr
public loc_82e5b7
public loc_82e5cb
public loc_82e621
public loc_82e627
public loc_82e630
.text segment byte public use32 'CODE'
__umatherr:
push ebp
mov ebp, esp
sub esp, 020h
xor eax, eax
loc_82e5b7:
mov ecx, dword ptr [eax*8 + unk_8e35c0]
cmp ecx, dword ptr [ebp + 0Ch]
je short loc_82e627
inc eax
cmp eax, 01Dh
jl short loc_82e5b7
xor eax, eax
loc_82e5cb:
test eax, eax
mov dword ptr [ebp - 01Ch], eax
je short loc_82e630
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 018h], eax
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ebp - 014h], eax
mov eax, dword ptr [ebp + 018h]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp + 01Ch]
push esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp + 020h]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 024h]
push 0FFFFh
push dword ptr [ebp + 028h]
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 4], eax
call near ptr __ctrlfp
lea eax, [ebp - 020h]
push eax
call near ptr sub_833605
add esp, 0Ch
test eax, eax
jne short loc_82e621
push esi
call near ptr unknown_libname_80
pop ecx
loc_82e621:
fld qword ptr [ebp - 8]
pop esi
leave
ret
loc_82e627:
mov eax, dword ptr [eax*8 + unk_8e35c4]
jmp short loc_82e5cb
loc_82e630:
push 0FFFFh
push dword ptr [ebp + 028h]
call near ptr __ctrlfp
push dword ptr [ebp + 8]
call near ptr unknown_libname_80
fld qword ptr [ebp + 020h]
add esp, 0Ch
leave
ret
.text ends
end
