.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexJump@@6B@:byte
extern CTaskComplexFallAndGetUp__ctor:near
extern CTaskComplexFleePoint__ctor:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_67ba80:near
extern _rand:near
extern unk_858b8c:byte
public sub_67ba80
public loc_67bb1d
public loc_67bb70
public loc_67bbd7
public loc_67bbe7
public loc_67bbe9
public loc_67bbfc
public loc_67bc3e
public loc_67bc41
public loc_67bc9f
public loc_67bcbd
.text segment byte public use32 'CODE'
sub_67ba80:
mov eax, dword ptr fs:[0]
mov ecx, dword ptr [esp + 4]
push -1
push offset _eh_handler_67ba80
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
xor ebx, ebx
xor eax, eax
cmp ecx, 0D3h
push esi
jg near ptr loc_67bbd7
je near ptr loc_67bb70
sub ecx, 0CBh
je short loc_67bb1d
sub ecx, 5
jne near ptr loc_67bbe9
mov eax, dword ptr [esp + 028h]
mov eax, dword ptr [eax + 047Ch]
push 018h
mov word ptr [eax + 0270h], bx
mov word ptr [eax + 0272h], bx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 1
je near ptr loc_67bbe7
push 03E8h
push ebx
push 01Ah
mov ecx, eax
call near ptr CTaskComplexFallAndGetUp__ctor
pop esi
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_67bb1d:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 046Ch]
or ecx, 1
push 020h
mov dword ptr [eax + 046Ch], ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], ebx
je near ptr loc_67bbe7
push 041000000h
push ebx
push ebx
push 01388h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop esi
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_67bb70:
mov eax, dword ptr [esp + 028h]
or dword ptr [eax + 046Ch], 1
mov eax, dword ptr [eax + 047Ch]
push 014h
mov word ptr [eax + 0270h], bx
mov word ptr [eax + 0272h], bx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 028h], esi
cmp esi, ebx
mov dword ptr [esp + 01Ch], 2
je short loc_67bbe7
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov byte ptr [esi + 010h], bl
mov dword ptr [esi], offset ??_7CTaskComplexJump@@6B@
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_67bbd7:
cmp ecx, 038Ch
je short loc_67bbfc
cmp ecx, 0516h
jne short loc_67bbe9
loc_67bbe7:
xor eax, eax
loc_67bbe9:
pop esi
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
loc_67bbfc:
mov esi, dword ptr [esp + 028h]
mov edx, dword ptr [esi + 046Ch]
mov eax, dword ptr [esi + 014h]
or edx, 1
cmp eax, ebx
mov dword ptr [esi + 046Ch], edx
fld dword ptr [eax + 018h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 010h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
je short loc_67bc3e
add eax, 030h
jmp short loc_67bc41
loc_67bc3e:
lea eax, [esi + 4]
loc_67bc41:
fsubr dword ptr [eax + 8]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 028h]
fld dword ptr [eax]
fsub dword ptr [esp + 8]
fstp dword ptr [esp + 8]
fstp dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
call near ptr _rand
test al, 1
mov esi, dword ptr [esi + 014h]
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esi]
fmul dword ptr ds:[unk_858b8c]
je short loc_67bc9f
fadd dword ptr [esp + 8]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
jmp short loc_67bcbd
loc_67bc9f:
fld dword ptr [esp + 8]
fsub st(0), st(1)
fstp dword ptr [esp + 8]
fstp st(0)
fld dword ptr [esp + 0Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fld dword ptr [esp + 010h]
fsub st(0), st(1)
loc_67bcbd:
fstp dword ptr [esp + 010h]
push 03Ch
fstp st(0)
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
cmp eax, ebx
mov dword ptr [esp + 01Ch], 3
je near ptr loc_67bbe7
push 02710h
push 040A00000h
push ebx
lea ecx, [esp + 014h]
push ecx
mov ecx, eax
call near ptr CTaskComplexFleePoint__ctor
mov ecx, dword ptr [esp + 014h]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
