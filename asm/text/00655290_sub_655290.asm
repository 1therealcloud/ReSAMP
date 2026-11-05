.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_655290:near
extern sub_655140:near
public sub_655290
public loc_6552c3
public loc_6552c5
public loc_6552d6
public loc_6552f1
.text segment byte public use32 'CODE'
sub_655290:
mov eax, dword ptr fs:[0]
mov edx, dword ptr [esp + 4]
push -1
push offset _eh_handler_655290
push eax
xor eax, eax
cmp edx, 0CBh
mov dword ptr fs:[0], esp
je short loc_6552f1
cmp edx, 0389h
je short loc_6552d6
cmp edx, 0516h
jne short loc_6552c5
loc_6552c3:
xor eax, eax
loc_6552c5:
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 8
loc_6552d6:
mov eax, dword ptr [esp + 014h]
push eax
call near ptr sub_655140
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 8
loc_6552f1:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0
je short loc_6552c3
push 041000000h
push 0
push 0
push 01F4h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
