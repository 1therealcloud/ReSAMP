.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleHitFromBack__ctor:near
extern CTaskSimpleHitFromFront__ctor:near
extern CTaskSimpleHitFromLeft__ctor:near
extern CTaskSimpleHitFromRight__ctor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_638040:near
public CTaskComplexHitResponse__m24
public loc_63806b
public loc_6380a1
public loc_6380d3
public loc_638105
public loc_638137
public def_638064
public jpt_638064
.text segment byte public use32 'CODE'
CTaskComplexHitResponse__m24:
push -1
push offset _eh_handler_638040
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov ecx, dword ptr [ecx + 0Ch]
xor eax, eax
cmp ecx, 3
db 0Fh,087h,0D5h,00h,00h,00h ; ja 0x638139
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x63814c]
dd offset jpt_638064
loc_63806b:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_638137
mov ecx, eax
call near ptr CTaskSimpleHitFromLeft__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6380a1:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je short loc_638137
mov ecx, eax
call near ptr CTaskSimpleHitFromRight__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6380d3:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_638137
mov ecx, eax
call near ptr CTaskSimpleHitFromFront__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_638105:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je short loc_638137
mov ecx, eax
call near ptr CTaskSimpleHitFromBack__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_638137:
xor eax, eax
def_638064:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
mov edi, edi
jpt_638064:
dd offset loc_6380d3
dd offset loc_63806b
dd offset loc_638105
dd offset loc_6380a1
nop
nop
nop
nop
.text ends
end
