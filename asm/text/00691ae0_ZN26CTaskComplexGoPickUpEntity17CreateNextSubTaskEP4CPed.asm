.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern CTask_870B50__constructor:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_691ae0:near
extern unk_866cac:byte
extern unk_870a80:byte
extern unk_870a84:byte
extern unk_870a88:byte
public _ZN26CTaskComplexGoPickUpEntity17CreateNextSubTaskEP4CPed
public loc_691b3e
public loc_691b41
public loc_691b50
public loc_691b53
public loc_691bb5
public loc_691bcc
public loc_691bec
public loc_691c08
public loc_691c27
public loc_691c31
public loc_691c57
public loc_691c94
public loc_691c96
public loc_691cae
public loc_691cc3
public loc_691d1b
public loc_691d1d
public loc_691d36
.text segment byte public use32 'CODE'
_ZN26CTaskComplexGoPickUpEntity17CreateNextSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_691ae0
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
xor edi, edi
test eax, eax
je near ptr loc_691d36
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
sub eax, 0134h
je near ptr loc_691cc3
sub eax, 0252h
je near ptr loc_691bcc
dec eax
jne near ptr loc_691cae
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_691b3e
lea ecx, [eax + 030h]
jmp short loc_691b41
loc_691b3e:
add ecx, 4
loc_691b41:
mov esi, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_691b50
add eax, 030h
jmp short loc_691b53
loc_691b50:
lea eax, [esi + 4]
loc_691b53:
fld dword ptr [eax + 4]
push 018h
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax]
fsub dword ptr [ecx]
fstp dword ptr [esp + 010h]
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_691bb5
fld dword ptr [esp + 0Ch]
push 03A83126Fh
fchs
push 03F800000h
fld dword ptr [esp + 030h]
fpatan
push ecx
mov ecx, eax
fstp dword ptr [esp]
call near ptr CTaskSimpleMoveAchieveHeading__ctor
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_691bb5:
xor eax, eax
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_691bcc:
cmp dword ptr [esi + 02Ch], 051h
mov ecx, dword ptr ds:[unk_870a80]
mov dword ptr [esp + 8], ecx
jne short loc_691c57
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edi, [eax + 030h]
jne short loc_691bec
lea edi, [ecx + 4]
loc_691bec:
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 8]
mov edx, dword ptr [esp + 028h]
fadd dword ptr [edi + 8]
mov ecx, dword ptr [edx + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_691c08
lea eax, [edx + 4]
loc_691c08:
fcom dword ptr [eax + 8]
fnstsw ax
test ah, 041h
jne short loc_691c27
mov edx, dword ptr ds:[unk_870a88]
fstp st(0)
mov dword ptr [esi + 02Ch], 053h
mov dword ptr [esp + 8], edx
jmp short loc_691c57
loc_691c27:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_691c31
lea eax, [edx + 4]
loc_691c31:
fld dword ptr ds:[unk_866cac]
fadd st(0), st(1)
fld dword ptr [eax + 8]
fcompp
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_691c57
mov eax, dword ptr ds:[unk_870a84]
mov dword ptr [esi + 02Ch], 052h
mov dword ptr [esp + 8], eax
loc_691c57:
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 1
je short loc_691c94
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esi + 02Ch]
push ecx
push edx
mov edx, dword ptr [esi + 0Ch]
push 013Dh
push 1
push 6
lea ecx, [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr CTask_870B50__constructor
jmp short loc_691c96
loc_691c94:
xor eax, eax
loc_691c96:
add esi, 01Ch
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
mov edi, eax
add eax, 040h
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], esi
loc_691cae:
mov eax, edi
pop edi
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
loc_691cc3:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [esp + 028h]
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [edi + 047Ch]
push 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_691d36
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 2
je short loc_691d1b
mov edx, dword ptr [esi + 0Ch]
push 0
push 051h
push 013Eh
push 1
push 6
lea ecx, [esi + 010h]
push ecx
push edx
mov ecx, eax
call near ptr _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i
jmp short loc_691d1d
loc_691d1b:
xor eax, eax
loc_691d1d:
mov ecx, dword ptr [edi + 047Ch]
push 4
push eax
add ecx, 4
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_691d36:
mov ecx, dword ptr [esp + 018h]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
