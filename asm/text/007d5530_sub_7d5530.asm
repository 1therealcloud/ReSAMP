.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5530
public loc_7d5561
public loc_7d5570
public loc_7d5582
public loc_7d5590
public loc_7d55a2
.text segment byte public use32 'CODE'
sub_7d5530:
mov ecx, dword ptr [esp + 4]
xor eax, eax
test ecx, ecx
push esi
je short loc_7d55a2
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d55a2
test byte ptr [ecx + 8], 010h
je short loc_7d55a2
cmp byte ptr [ecx + 019h], 3
jne short loc_7d5570
mov edx, dword ptr [esp + 010h]
test edx, edx
je short loc_7d5561
mov eax, dword ptr [ecx + 04Ch]
mov dword ptr [edx], eax
mov eax, 010h
loc_7d5561:
mov edx, dword ptr [esp + 018h]
test edx, edx
je short loc_7d5590
lea esi, [ecx + 050h]
mov dword ptr [edx], esi
jmp short loc_7d5590
loc_7d5570:
mov edx, dword ptr [esp + 018h]
test edx, edx
je short loc_7d5582
lea eax, [ecx + 050h]
mov dword ptr [edx], eax
mov eax, 010h
loc_7d5582:
mov edx, dword ptr [esp + 010h]
test edx, edx
je short loc_7d5590
mov dword ptr [edx], 0
loc_7d5590:
mov edx, dword ptr [esp + 014h]
test edx, edx
je short loc_7d55a2
xor esi, esi
or al, 010h
mov si, word ptr [ecx + 016h]
mov dword ptr [edx], esi
loc_7d55a2:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
