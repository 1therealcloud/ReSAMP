.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGangHasslePed__ctor:near
extern CTaskComplexGangHasslePed__dtor:near
extern CTask_86F9D4__constructor:near
extern CTask_86F9D4__destructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5f9d50:near
extern sub_5f7540:near
extern sub_6d3ae0:near
extern unk_86c824:byte
public sub_5f9d50
public loc_5f9d9d
public loc_5f9da0
public loc_5f9dac
public loc_5f9daf
public loc_5f9e36
public loc_5f9ed0
public loc_5f9eef
public loc_5f9f03
public loc_5f9f7e
public loc_5f9fd8
public loc_5f9fe8
public loc_5fa002
public loc_5fa004
public loc_5fa005
.text segment byte public use32 'CODE'
sub_5f9d50:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5f9d50
push eax
mov dword ptr fs:[0], esp
sub esp, 088h
push ebx
mov ebx, dword ptr [esp + 0A0h]
test ebx, ebx
je near ptr loc_5fa005
mov edx, dword ptr [esp + 09Ch]
mov eax, dword ptr [edx + 028h]
test eax, eax
push esi
lea esi, [edx + 030h]
je near ptr loc_5fa004
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5f9d9d
add ecx, 030h
jmp short loc_5f9da0
loc_5f9d9d:
lea ecx, [eax + 4]
loc_5f9da0:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_5f9dac
add eax, 030h
jmp short loc_5f9daf
loc_5f9dac:
lea eax, [ebx + 4]
loc_5f9daf:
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
fcomp dword ptr ds:[unk_86c824]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_5fa004
mov eax, dword ptr [ebx + 046Ch]
test ah, 1
push ebp
push edi
je near ptr loc_5f9eef
mov eax, dword ptr [ebx + 058Ch]
test eax, eax
je near ptr loc_5f9eef
mov ecx, dword ptr [eax + 0594h]
test ecx, ecx
jne near ptr loc_5f9eef
mov al, byte ptr [esp + 0B4h]
test al, al
jne near ptr loc_5fa002
add edx, 0Ch
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], 8
mov ebp, offset _ZTV15CTaskSimpleNone
loc_5f9e36:
mov edi, dword ptr [edx]
test edi, edi
je near ptr loc_5f9ed0
mov ecx, dword ptr [ebx + 058Ch]
call near ptr sub_6d3ae0
cmp eax, -1
je near ptr loc_5f9ed0
mov eax, dword ptr [ebx + 058Ch]
push 03F266666h
push 03E800000h
push 0
push -1
push eax
lea ecx, [esp + 03Ch]
call near ptr CTask_86F9D4__constructor
lea ecx, [esp + 018h]
mov dword ptr [esp + 0A0h], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 018h], ebp
push 0
push -1
lea ecx, [esi + 0Ch]
push ecx
lea edx, [esp + 034h]
push edx
push edi
mov ecx, esi
mov byte ptr [esp + 0B4h], 1
call near ptr sub_5f7540
lea ecx, [esp + 018h]
mov byte ptr [esp + 0A0h], 0
mov dword ptr [esp + 018h], ebp
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 028h]
mov dword ptr [esp + 0A0h], 0FFFFFFFFh
call near ptr CTask_86F9D4__destructor
loc_5f9ed0:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
add edx, 4
dec eax
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
jne near ptr loc_5f9e36
jmp near ptr loc_5fa002
loc_5f9eef:
add edx, 0Ch
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], 8
mov ebp, offset _ZTV15CTaskSimpleNone
loc_5f9f03:
mov edi, dword ptr [edx]
test edi, edi
je near ptr loc_5f9fe8
mov al, byte ptr [esp + 0B4h]
test al, al
push 04E20h
push 02EE0h
je short loc_5f9f7e
push 2
push ebx
lea ecx, [esp + 038h]
call near ptr CTaskComplexGangHasslePed__ctor
lea ecx, [esp + 018h]
mov dword ptr [esp + 0A0h], 2
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 018h], ebp
push 0
push -1
lea eax, [esi + 0Ch]
push eax
lea ecx, [esp + 034h]
push ecx
push edi
mov ecx, esi
mov byte ptr [esp + 0B4h], 3
call near ptr sub_5f7540
lea ecx, [esp + 018h]
mov byte ptr [esp + 0A0h], 2
mov dword ptr [esp + 018h], ebp
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 028h]
jmp short loc_5f9fd8
loc_5f9f7e:
push 1
push ebx
lea ecx, [esp + 07Ch]
call near ptr CTaskComplexGangHasslePed__ctor
lea ecx, [esp + 020h]
mov dword ptr [esp + 0A0h], 4
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 020h], ebp
push 0
push -1
lea edx, [esi + 0Ch]
push edx
lea eax, [esp + 078h]
push eax
push edi
mov ecx, esi
mov byte ptr [esp + 0B4h], 5
call near ptr sub_5f7540
lea ecx, [esp + 020h]
mov byte ptr [esp + 0A0h], 4
mov dword ptr [esp + 020h], ebp
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 06Ch]
loc_5f9fd8:
mov dword ptr [esp + 0A0h], 0FFFFFFFFh
call near ptr CTaskComplexGangHasslePed__dtor
loc_5f9fe8:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
add edx, 4
dec eax
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], eax
jne near ptr loc_5f9f03
loc_5fa002:
pop edi
pop ebp
loc_5fa004:
pop esi
loc_5fa005:
mov ecx, dword ptr [esp + 08Ch]
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 094h
ret
db 090h,090h,090h
.text ends
end
