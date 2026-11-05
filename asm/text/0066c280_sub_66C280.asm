.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66c280:near
extern unk_858b8c:byte
public _sub_66C280
public loc_66c304
.text segment byte public use32 'CODE'
_sub_66C280:
push -1
push offset _eh_handler_66c280
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
mov eax, dword ptr [ecx + 0Ch]
fld dword ptr [eax + 010h]
push 030h
fadd dword ptr [eax + 8]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
fld dword ptr [eax + 014h]
fadd dword ptr [eax + 0Ch]
mov eax, dword ptr [eax + 018h]
mov dword ptr [esp + 010h], eax
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je short loc_66c304
push 0
push 0
push 03F000000h
lea ecx, [esp + 010h]
push ecx
push 6
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_66c304:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
