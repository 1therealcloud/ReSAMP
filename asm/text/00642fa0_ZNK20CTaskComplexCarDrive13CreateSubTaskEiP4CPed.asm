.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCreateCarAndGetIn__ctor:near
extern CTask_858EB0__constructor:near
extern CTask_86EAAC__constructor:near
extern CTask_86EADC__constructor:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN5CTasknwEj:near
extern _ZTV31CTaskComplexEnterAnyCarAsDriver:byte
extern _eh_handler_642fa0:near
extern sub_673d00:near
public _ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed
public loc_642fee
public loc_643035
public loc_643071
public loc_6430b1
public loc_6430eb
public loc_643129
public loc_64313e
public def_642FE7
public loc_643153
public loc_643173
public loc_6431ba
public jpt_642FE7
public loc_6431f0
.text segment byte public use32 'CODE'
_ZNK20CTaskComplexCarDrive13CreateSubTaskEiP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_642fa0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 02CDh
push edi
db 0Fh,08Fh,05Eh,01h,00h,00h ; jg 0x643129
db 0Fh,084h,01Ah,01h,00h,00h ; je 0x6430eb
add ecx, 0FFFFFD44h
cmp ecx, 0Eh
db 0Fh,087h,060h,01h,00h,00h ; ja 0x643140
db 0Fh,0B6h,089h ; movzx ecx, byte ptr [ecx + 0x6431f0]
dd offset loc_6431f0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x6431dc]
dd offset jpt_642FE7
loc_642fee:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 02Ch]
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_64313e
mov ecx, dword ptr [esi + 0Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_643035:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je near ptr loc_64313e
mov edx, dword ptr [esi + 0Ch]
push edx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_643071:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je near ptr loc_64313e
mov ecx, dword ptr [esi + 0Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr CTask_86EADC__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_6430b1:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 010h], 4
je short loc_64313e
push 0
push 1
push 0
mov ecx, eax
call near ptr CTask_858EB0__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_6430eb:
push 0Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 01Ch], esi
test esi, esi
mov dword ptr [esp + 010h], 3
je short loc_64313e
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset _ZTV31CTaskComplexEnterAnyCarAsDriver
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_643129:
sub ecx, 0340h
je short loc_643173
sub ecx, 050h
je short loc_643153
sub ecx, 0186h
jne short def_642FE7
loc_64313e:
xor eax, eax
def_642FE7:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_643153:
mov edx, dword ptr [esp + 01Ch]
push edx
call near ptr sub_673d00
add esp, 4
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_643173:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 5
je short loc_64313e
mov edi, dword ptr [esp + 01Ch]
mov edx, dword ptr [edi + 014h]
test edx, edx
je short loc_6431ba
mov ecx, dword ptr [esi + 014h]
push ecx
add edx, 030h
push edx
mov ecx, eax
call near ptr CTaskSimpleCreateCarAndGetIn__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 8
loc_6431ba:
mov ecx, dword ptr [esi + 014h]
push ecx
lea edx, [edi + 4]
push edx
mov ecx, eax
call near ptr CTaskSimpleCreateCarAndGetIn__ctor
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 8
jpt_642FE7:
dd offset loc_643071
dd offset loc_643035
dd offset loc_642fee
dd offset loc_6430b1
dd offset def_642FE7
loc_6431f0:
db 00h,01h,04h,04h,04h,04h,04h,04h,04h,02h,04h,04h,04h,04h,03h,090h
.text ends
end
