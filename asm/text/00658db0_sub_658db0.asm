.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__ctor:near
extern CTask_86EAAC__constructor:near
extern CTask_86EADC__constructor:near
extern CTask_86F48C__constructor:near
extern CTask_86F4EC__constructor:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi:near
extern _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif:near
extern _ZN5CTasknwEj:near
extern _eh_handler_658db0:near
extern random:near
extern unk_86f444:byte
extern unk_86fc88:byte
public sub_658db0
public loc_658e45
public loc_658e80
public loc_658ebf
public loc_658f17
public loc_658f52
public loc_658f91
public loc_658fb1
public loc_658ff3
public loc_659042
public loc_659088
public loc_6590d3
public def_658FAA
public jpt_658FAA
public loc_6590fc
.text segment byte public use32 'CODE'
sub_658db0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_658db0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 02C5h
jg near ptr loc_658f91
je near ptr loc_658f52
cmp ecx, 02BCh
jg near ptr loc_658ebf
je near ptr loc_658e80
sub ecx, 065h
je short loc_658e45
sub ecx, 066h
db 0Fh,085h,0D5h,02h,00h,00h ; jne 0x6590d5
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 7
db 0Fh,084h,0B5h,02h,00h,00h ; je 0x6590d3
push 041000000h
push 0
push 0
push 02710h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_658e45:
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 8
db 0Fh,084h,070h,02h,00h,00h ; je 0x6590d3
mov ecx, dword ptr [esi + 018h]
push ecx
mov ecx, eax
call near ptr CTask_86F4EC__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_658e80:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 5
db 0Fh,084h,035h,02h,00h,00h ; je 0x6590d3
mov edx, dword ptr [esi + 0Ch]
push 0
push 0Bh
push edx
mov ecx, eax
call near ptr CTask_86EADC__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_658ebf:
sub ecx, 02BDh
je short loc_658f17
sub ecx, 3
db 0Fh,085h,05h,02h,00h,00h ; jne 0x6590d5
push 034h
mov byte ptr [esi + 028h], 1
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 9
db 0Fh,084h,0E1h,01h,00h,00h ; je 0x6590d3
mov ecx, dword ptr [esi + 0Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_658f17:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 6
db 0Fh,084h,09Eh,01h,00h,00h ; je 0x6590d3
mov edx, dword ptr [esi + 0Ch]
push edx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_658f52:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
db 0Fh,084h,063h,01h,00h,00h ; je 0x6590d3
mov ecx, dword ptr [esi + 0Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_658f91:
add ecx, 0FFFFFD3Ah
cmp ecx, 0CAh
db 0Fh,087h,032h,01h,00h,00h ; ja 0x6590d5
db 0Fh,0B6h,091h ; movzx edx, byte ptr [ecx + 0x6590fc]
dd offset loc_6590fc
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x6590e8]
dd offset jpt_658FAA
loc_658fb1:
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_6590d3
mov ecx, dword ptr [esi + 0Ch]
push 041F00000h
push 2
push ecx
mov ecx, eax
call near ptr _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_658ff3:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_6590d3
mov ecx, dword ptr [esi + 0Ch]
push 2
push 0BF800000h
push -1
push 0
push 041F00000h
lea edx, [esi + 01Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN24CTaskComplexDriveToPointC2EP8CVehicleRK7CVectorfiifi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_659042:
push 028h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov dword ptr [esp + 0Ch], 3
je short loc_6590d3
push 1
push 8
push 0
call near ptr random
add esp, 8
push eax
push 4
mov ecx, esi
call near ptr CTask_86F48C__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_659088:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 4
je short loc_6590d3
mov edx, dword ptr ds:[unk_86fc88]
mov ecx, dword ptr ds:[unk_86f444]
push 0
push 0
push edx
push ecx
add esi, 01Ch
push esi
push 6
mov ecx, eax
call near ptr CTaskComplexMoveGoToPointAndStandStill__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_6590d3:
xor eax, eax
def_658FAA:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
nop
jpt_658FAA:
dd offset loc_658ff3
dd offset loc_658fb1
dd offset loc_659088
dd offset loc_659042
dd offset def_658FAA
loc_6590fc:
db 00h,01h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,02h,04h,04h,04h,04h,04h,04h,04h,04h,03h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
