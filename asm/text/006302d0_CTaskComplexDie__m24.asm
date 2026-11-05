.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplex_870520__ctor:near
extern CTaskSimpleDie__ctor:near
extern CTask_86DE30__constructor:near
extern CVector__Scale_0:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN16CPedIntelligence10ClearTasksEbb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86DE04:byte
extern _eh_handler_6302d0:near
extern sub_630100:near
public CTaskComplexDie__m24
public loc_630330
public loc_630371
public loc_6303e8
public loc_630427
public loc_630447
public loc_630460
public loc_630489
public loc_6304b1
public loc_6304c1
public def_630440
public loc_630511
public loc_630556
public jpt_630440
.text segment byte public use32 'CODE'
CTaskComplexDie__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6302d0
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push ebx
push esi
mov esi, dword ptr [esp + 030h]
push edi
push esi
mov edi, ecx
call near ptr sub_630100
mov eax, dword ptr [edi + 0Ch]
xor ebx, ebx
cmp eax, 035h
jne short loc_630371
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_630371
mov al, byte ptr [esi + 0478h]
test al, al
js short loc_630371
mov eax, dword ptr [esi + 058Ch]
cmp eax, ebx
je short loc_630330
mov eax, dword ptr [eax + 0594h]
cmp eax, 4
je short loc_630371
cmp eax, 3
je short loc_630371
loc_630330:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], ebx
db 0Fh,084h,0Ch,02h,00h,00h ; je 0x630556
mov ecx, dword ptr [esi + 058Ch]
push 1
push ebx
push ebx
push ebx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_630371:
push 036h
mov ecx, esi
call near ptr _ZN4CPed11SetPedStateE9ePedState
mov ecx, dword ptr [esi + 047Ch]
push 1
push ebx
call near ptr _ZN16CPedIntelligence10ClearTasksEbb
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_6303e8
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 034h], esi
cmp esi, ebx
mov dword ptr [esp + 02Ch], 1
db 0Fh,084h,0A3h,01h,00h,00h ; je 0x630556
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi], offset __vt__CTask_86DE04
pop edi
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], ebx
mov byte ptr [esi + 018h], bl
mov byte ptr [esi + 019h], bl
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_6303e8:
cmp dword ptr [edi + 0Ch], 035h
jne short loc_630427
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 2
db 0Fh,084h,04Ah,01h,00h,00h ; je 0x630556
mov ecx, eax
call near ptr CTask_86DE30__constructor
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_630427:
test byte ptr [edi + 020h], 2
db 0Fh,084h,0E0h,00h,00h,00h ; je 0x630511
mov eax, dword ptr [edi + 024h]
cmp eax, 3
mov esi, dword ptr [esi + 014h]
db 0Fh,087h,085h,00h,00h,00h ; ja 0x6304c5
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x63056c]
dd offset jpt_630440
loc_630447:
add esi, 010h
mov edx, dword ptr [esi]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [esi + 4]
mov dword ptr [esp + 010h], eax
mov ecx, dword ptr [esi + 8]
mov dword ptr [esp + 014h], ecx
jmp short def_630440
loc_630460:
push 0BF800000h
lea edx, [esp + 01Ch]
push esi
push edx
call near ptr CVector__Scale_0
mov ecx, dword ptr [eax]
mov dword ptr [esp + 018h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 014h], eax
jmp short def_630440
loc_630489:
push 0BF800000h
add esi, 010h
lea ecx, [esp + 01Ch]
push esi
push ecx
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
mov dword ptr [esp + 018h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
jmp short loc_6304c1
loc_6304b1:
mov eax, dword ptr [esi]
mov dword ptr [esp + 0Ch], eax
mov ecx, dword ptr [esi + 4]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [esi + 8]
loc_6304c1:
mov dword ptr [esp + 014h], edx
def_630440:
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 3
je short loc_630556
mov ecx, dword ptr [edi + 020h]
shr ecx, 2
push ebx
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [edi + 024h]
lea edx, [esp + 014h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskComplex_870520__ctor
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_630511:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov dword ptr [esp + 02Ch], 4
je short loc_630556
mov edx, dword ptr [edi + 01Ch]
mov ecx, dword ptr [edi + 018h]
push edx
mov edx, dword ptr [edi + 014h]
push ecx
mov ecx, dword ptr [edi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleDie__ctor
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_630556:
mov ecx, dword ptr [esp + 024h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
jpt_630440:
dd offset loc_630447
dd offset loc_630460
dd offset loc_630489
dd offset loc_6304b1
nop
nop
nop
nop
.text ends
end
