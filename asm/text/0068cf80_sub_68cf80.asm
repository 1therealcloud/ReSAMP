.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDestroyCar__ctor:near
extern CTaskComplexMoveSeekEntity__ctor:near
extern CTaskSimpleArrestPed__ctor:near
extern CTaskSimpleWaitUntilPedIsOutCar__ctor:near
extern CTask_86EB0C__constructor:near
extern CTask_86EB3C__constructor:near
extern CTask_86EB6C__constructor:near
extern CVector__Sub:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_68cf80:near
extern unk_859e30:byte
extern unk_859e34:byte
extern unk_87097c:byte
extern unk_870980:byte
public sub_68cf80
public loc_68cfcc
public loc_68d00d
public loc_68d050
public loc_68d090
public loc_68d0a1
public loc_68d0b0
public loc_68d0b3
public loc_68d0ff
public loc_68d11e
public loc_68d17a
public loc_68d1e2
public loc_68d227
public loc_68d263
public def_68CFC5
public jpt_68CFC5
public loc_68d2c4
.text segment byte public use32 'CODE'
sub_68cf80:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_68cf80
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 0Ch
cmp eax, 038Bh
push esi
mov esi, ecx
db 0Fh,08Fh,0D0h,01h,00h,00h ; jg 0x68d17a
db 0Fh,084h,04Fh,01h,00h,00h ; je 0x68d0ff
add eax, 0FFFFFD41h
cmp eax, 07Eh
db 0Fh,087h,0DCh,02h,00h,00h ; ja 0x68d29a
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x68d2c4]
dd offset loc_68d2c4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x68d2b0]
dd offset jpt_68CFC5
loc_68cfcc:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 1
je near ptr def_68CFC5
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + 058Ch]
push edx
mov ecx, eax
call near ptr CTask_86EB0C__constructor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_68d00d:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 2
je near ptr def_68CFC5
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + 058Ch]
push 8
push edx
mov ecx, eax
call near ptr CTask_86EB3C__constructor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_68d050:
push 054h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 3
je near ptr def_68CFC5
mov ecx, dword ptr [esi + 010h]
push 0186A0h
push ecx
mov ecx, eax
call near ptr CTask_86EB6C__constructor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_68d090:
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_68d0a1
lea edx, [ecx + 4]
loc_68d0a1:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_68d0b0
lea eax, [ecx + 030h]
jmp short loc_68d0b3
loc_68d0b0:
add eax, 4
loc_68d0b3:
push edx
push eax
lea edx, [esp + 0Ch]
push edx
call near ptr CVector__Sub
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 010h
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 7
je near ptr def_68CFC5
mov edx, dword ptr [esi + 010h]
lea ecx, [esp + 4]
push ecx
push edx
mov ecx, eax
call near ptr CTaskSimpleWaitUntilPedIsOutCar__ctor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_68d0ff:
mov eax, dword ptr ds:[unk_87097c]
mov ecx, dword ptr [esi + 010h]
mov dword ptr [esp + 020h], eax
test byte ptr [ecx + 0474h], 040h
je short loc_68d11e
mov edx, dword ptr ds:[unk_870980]
mov dword ptr [esp + 020h], edx
loc_68d11e:
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 018h], 5
je near ptr def_68CFC5
mov ecx, dword ptr ds:[unk_859e34]
mov edx, dword ptr ds:[unk_859e30]
push 1
push 1
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
push 03E8h
push 0C350h
push edx
mov ecx, eax
call near ptr CTaskComplexMoveSeekEntity__ctor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_68d17a:
cmp eax, 044Ch
jg near ptr def_68CFC5
je near ptr loc_68d227
sub eax, 03E8h
je short loc_68d1e2
sub eax, 3
jne near ptr def_68CFC5
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 6
je near ptr def_68CFC5
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 0
push 0
push edx
mov ecx, eax
call near ptr CTaskComplexDestroyCar__ctor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_68d1e2:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 0
je near ptr def_68CFC5
mov ecx, dword ptr [esi + 010h]
push 1
push 0
push 0
push 0
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_68d227:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_68d263
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_68d263
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [edx + 058Ch]
or byte ptr [eax + 0428h], 020h
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 058Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 048h
mov byte ptr [eax + 036h], cl
loc_68d263:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je short def_68CFC5
mov edx, dword ptr [esi + 010h]
push edx
mov ecx, eax
call near ptr CTaskSimpleArrestPed__ctor
pop esi
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
def_68CFC5:
mov ecx, dword ptr [esp + 010h]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
mov edi, edi
jpt_68CFC5:
dd offset loc_68d050
dd offset loc_68cfcc
dd offset loc_68d00d
dd offset loc_68d090
dd offset def_68CFC5
loc_68d2c4:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,01h,04h,04h,04h,04h,04h,02h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
