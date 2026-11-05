.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _diPadEnum:near
extern _diPadSetRanges:near
extern unk_c17054:byte
public _initPads
public loc_74780c
public loc_74780f
public loc_747814
.text segment byte public use32 'CODE'
_initPads:
mov eax, dword ptr ds:[unk_c17054]
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr [eax]
push 1
push 0
push offset _diPadEnum
push 4
push eax
call dword ptr [ecx + 010h]
test eax, eax
jne short loc_747814
mov edx, dword ptr ds:[unk_c17054]
mov eax, dword ptr [edx + 020h]
test eax, eax
je short loc_74780f
push 0
push eax
call near ptr _diPadSetRanges
mov eax, dword ptr ds:[unk_c17054]
mov eax, dword ptr [eax + 024h]
add esp, 8
test eax, eax
je short loc_74780c
push 1
push eax
call near ptr _diPadSetRanges
add esp, 8
loc_74780c:
xor eax, eax
ret
loc_74780f:
mov eax, 1
loc_747814:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
