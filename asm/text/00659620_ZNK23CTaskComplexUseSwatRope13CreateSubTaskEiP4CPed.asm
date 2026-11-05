.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimplePause@@QAE@H@Z:near
extern CTaskSimpleAbseil__ctor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_659620:near
public _ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed
public loc_65969c
public loc_6596da
public loc_6596ee
public loc_659720
public loc_65975f
public loc_659761
.text segment byte public use32 'CODE'
_ZNK23CTaskComplexUseSwatRope13CreateSubTaskEiP4CPed:
mov eax, dword ptr fs:[0]
mov ecx, dword ptr [esp + 4]
push -1
push offset _eh_handler_659620
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
xor eax, eax
cmp ecx, 01A7h
jg near ptr loc_659720
je near ptr loc_6596ee
sub ecx, 0C8h
je short loc_65969c
sub ecx, 2
jne near ptr loc_659761
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je near ptr loc_65975f
push 0186A0h
mov ecx, eax
call near ptr ??0CTaskSimplePause@@QAE@H@Z
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_65969c:
push esi
push 8
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 020h], esi
test esi, esi
mov dword ptr [esp + 018h], 2
je short loc_6596da
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV15CTaskSimpleNone
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_6596da:
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_6596ee:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_65975f
mov ecx, eax
call near ptr CTaskSimpleAbseil__ctor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_659720:
cmp ecx, 0516h
jne short loc_659761
mov eax, dword ptr [esp + 020h]
or dword ptr [eax + 01Ch], 1
db 0C7h,044h,024h,00h,00h,00h,00h,00h ; mov dword ptr [esp], 0
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
add eax, 044h
mov dword ptr [eax], ecx
mov dword ptr [esp + 4], 0
mov edx, dword ptr [esp + 4]
mov dword ptr [esp + 8], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
loc_65975f:
xor eax, eax
loc_659761:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
