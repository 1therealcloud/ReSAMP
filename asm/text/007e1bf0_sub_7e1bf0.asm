.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7da850:near
public sub_7e1bf0
public loc_7e1c18
public loc_7e1c1d
public loc_7e1c1f
public loc_7e1c7b
.text segment byte public use32 'CODE'
sub_7e1bf0:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, 1
test byte ptr [esi + 011Ch], 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e1c18
and eax, 0300h
cmp eax, 0300h
jne short loc_7e1c1f
jmp short loc_7e1c1d
loc_7e1c18:
test ah, 8
je short loc_7e1c1f
loc_7e1c1d:
xor edi, edi
loc_7e1c1f:
lea ecx, [esp + 8]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je short loc_7e1c7b
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 9]
mov ecx, dword ptr [esp + 0Ah]
and edx, 0FFh
shl edx, 8
and eax, 0FFh
and ecx, 0FFh
add edx, eax
mov eax, dword ptr [esp + 0Bh]
shl edx, 8
add edx, ecx
mov ecx, dword ptr [esi + 0110h]
shl edx, 8
and eax, 0FFh
pop edi
add edx, eax
xor eax, eax
cmp edx, ecx
pop esi
setne al
add esp, 8
ret
loc_7e1c7b:
pop edi
xor eax, eax
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
