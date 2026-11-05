.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FA2C__constructor:near
extern CTask_86FA2C__destructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV15CTaskSimpleNone:byte
extern __ftol2:near
extern _eh_handler_5f9bd0:near
extern _rand:near
extern sub_5f7540:near
extern unk_858b14:byte
extern unk_859a44:byte
public sub_5f9bd0
public loc_5f9c14
public loc_5f9c17
public loc_5f9c23
public loc_5f9c26
public loc_5f9c72
public loc_5f9d20
public loc_5f9d3c
public loc_5f9d3d
.text segment byte public use32 'CODE'
sub_5f9bd0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5f9bd0
push eax
mov dword ptr fs:[0], esp
sub esp, 03Ch
push esi
mov esi, dword ptr [esp + 054h]
test esi, esi
je near ptr loc_5f9d3d
mov edx, dword ptr [esp + 050h]
mov eax, dword ptr [edx + 028h]
test eax, eax
push ebx
lea ebx, [edx + 030h]
je near ptr loc_5f9d3c
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5f9c14
add ecx, 030h
jmp short loc_5f9c17
loc_5f9c14:
lea ecx, [eax + 4]
loc_5f9c17:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_5f9c23
add eax, 030h
jmp short loc_5f9c26
loc_5f9c23:
lea eax, [esi + 4]
loc_5f9c26:
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax]
fsub dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859a44]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_5f9d3c
push ebp
add edx, 0Ch
push edi
mov edi, dword ptr [esp + 06Ch]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], 8
loc_5f9c72:
mov ebp, dword ptr [edx]
test ebp, ebp
je near ptr loc_5f9d20
mov esi, edi
neg esi
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov eax, edi
sub eax, esi
mov dword ptr [esp + 018h], eax
fmul dword ptr ds:[unk_858b14]
fild dword ptr [esp + 018h]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
mov ecx, dword ptr [esp + 068h]
mov edx, dword ptr [esp + 060h]
add eax, esi
add eax, ecx
push eax
mov eax, dword ptr [esp + 060h]
push edx
push eax
lea ecx, [esp + 030h]
call near ptr CTask_86FA2C__constructor
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 054h], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 01Ch], esi
push 0
push -1
lea ecx, [ebx + 0Ch]
push ecx
lea edx, [esp + 030h]
push edx
push ebp
mov ecx, ebx
mov byte ptr [esp + 068h], 1
call near ptr sub_5f7540
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 054h], 0
mov dword ptr [esp + 01Ch], esi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 024h]
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr CTask_86FA2C__destructor
loc_5f9d20:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
add edx, 4
dec eax
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
jne near ptr loc_5f9c72
pop edi
pop ebp
loc_5f9d3c:
pop ebx
loc_5f9d3d:
mov ecx, dword ptr [esp + 040h]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 048h
ret
db 090h
.text ends
end
