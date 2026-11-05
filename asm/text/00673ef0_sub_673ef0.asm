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
extern _eh_handler_673ef0:near
extern _rand:near
extern random:near
extern unk_858b14:byte
extern unk_859000:byte
public sub_673ef0
public loc_673f25
public loc_673f6b
public loc_673fb3
public loc_673ffb
public def_673F1E
public loc_67409e
public jpt_673F1E
public loc_6740c4
.text segment byte public use32 'CODE'
sub_673ef0:
push -1
push offset _eh_handler_673ef0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 014h]
add eax, -6
cmp eax, 010h
push esi
db 0Fh,087h,02Ch,01h,00h,00h ; ja 0x674043
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6740c4]
dd offset loc_6740c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6740b0]
dd offset jpt_673F1E
loc_673f25:
push 050h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 0
je near ptr loc_67409e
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
loc_673f6b:
push 028h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 1
je near ptr loc_67409e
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
loc_673fb3:
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 2
je near ptr loc_67409e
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
loc_673ffb:
push 03Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
test esi, esi
mov dword ptr [esp + 010h], 3
je near ptr loc_67409e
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
def_673F1E:
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 010h], 4
je short loc_67409e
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
loc_67409e:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
jpt_673F1E:
dd offset loc_673f25
dd offset loc_673f6b
dd offset loc_673fb3
dd offset loc_673ffb
dd offset def_673F1E
loc_6740c4:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,01h,04h,02h,04h
db 03h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
