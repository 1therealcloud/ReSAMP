.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_85A23C__constructor:near
extern CTask_86F48C__constructor:near
extern CTask_870148__constructor:near
extern CTask_wander__constructor:near
extern _ZN18CTaskComplexWanderC2Eih:near
extern _ZN5CTasknwEj:near
extern __ftol2:near
extern _eh_handler_673d00:near
extern _rand:near
extern random:near
extern unk_858b14:byte
extern unk_859000:byte
public sub_673d00
public loc_673d3b
public loc_673d81
public loc_673dc9
public loc_673e11
public def_673D34
public loc_673eb4
public jpt_673D34
public loc_673edc
.text segment byte public use32 'CODE'
sub_673d00:
push -1
push offset _eh_handler_673d00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 014h]
mov eax, dword ptr [eax + 0598h]
add eax, -6
cmp eax, 010h
push esi
db 0Fh,087h,02Ch,01h,00h,00h ; ja 0x673e59
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x673edc]
dd offset loc_673edc
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x673ec8]
dd offset jpt_673D34
loc_673d3b:
push 050h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je near ptr loc_673eb4
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, esi
call near ptr _ZN18CTaskComplexWanderC2Eih
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_673d81:
push 028h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 1
je near ptr loc_673eb4
push 1
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, esi
call near ptr CTask_86F48C__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_673dc9:
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 2
je near ptr loc_673eb4
push 1
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, esi
call near ptr CTask_85A23C__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_673e11:
push 03Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 3
je near ptr loc_673eb4
push 1
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, esi
call near ptr CTask_870148__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
def_673D34:
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 010h], 4
je short loc_673eb4
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
push 1
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov ecx, esi
push eax
push 4
call near ptr CTask_wander__constructor
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_673eb4:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
mov edi, edi
jpt_673D34:
dd offset loc_673d3b
dd offset loc_673d81
dd offset loc_673dc9
dd offset loc_673e11
dd offset def_673D34
loc_673edc:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,01h,04h,02h,04h
db 03h,090h,090h,090h
.text ends
end
