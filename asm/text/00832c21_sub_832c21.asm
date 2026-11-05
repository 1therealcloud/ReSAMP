.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ld12told:near
extern sub_82aad4:near
extern sub_832b79:near
extern sub_8346e2:near
extern unk_8e31bc:byte
public sub_832c21
.text segment byte public use32 'CODE'
sub_832c21:
push ebp
mov ebp, esp
sub esp, 014h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov dword ptr [ebp - 4], eax
xor eax, eax
push eax
push eax
push eax
push eax
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 014h]
push eax
call near ptr sub_8346e2
push dword ptr [ebp + 8]
lea eax, [ebp - 014h]
push eax
call near ptr sub_832b79
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
add esp, 024h
call near ptr sub_82aad4
leave
ret
push ebp
mov ebp, esp
sub esp, 014h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov dword ptr [ebp - 4], eax
xor eax, eax
push eax
push eax
push eax
push 1
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 014h]
push eax
call near ptr sub_8346e2
push dword ptr [ebp + 8]
lea eax, [ebp - 014h]
push eax
call near ptr __ld12told
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
add esp, 024h
call near ptr sub_82aad4
leave
ret
.text ends
end
