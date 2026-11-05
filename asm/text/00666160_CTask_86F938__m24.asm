.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FBB4__constructor:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_666160:near
extern unk_858b8c:byte
extern unk_86c938:byte
extern unk_86f830:byte
extern unk_86fc2c:byte
extern unk_86fc30:byte
public CTask_86F938__m24
public loc_66618e
public loc_6661a3
public loc_666206
public loc_66625b
public loc_6662d9
public loc_6662db
public loc_66630f
.text segment byte public use32 'CODE'
CTask_86F938__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_666160
push eax
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, ecx
mov edx, dword ptr [edi + 010h]
test edx, edx
jne short loc_6661a3
mov eax, dword ptr [esp + 018h]
and dword ptr [eax + 0478h], 0FFFEFFFFh
loc_66618e:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6661a3:
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 046Ch]
shr eax, 8
and eax, 1
je short loc_666206
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je short loc_666206
cmp dword ptr [edx + 058Ch], ecx
jne short loc_666206
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66618e
mov ecx, dword ptr [esi + 058Ch]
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
ret 4
loc_666206:
test eax, eax
je short loc_66625b
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_66625b
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je near ptr loc_66618e
mov edx, dword ptr [esi + 058Ch]
push 0
push 1
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_66625b:
mov esi, dword ptr [esi + 047Ch]
mov esi, dword ptr [esi + 0274h]
mov edx, dword ptr ds:[unk_86c938]
mov cl, byte ptr [edi + 03Dh]
cmp esi, edx
setg al
test cl, 4
je near ptr loc_66630f
test al, al
jne near ptr loc_66630f
push 058h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_6662d9
mov ecx, dword ptr ds:[unk_86fc30]
fld dword ptr ds:[unk_86fc2c]
mov edx, dword ptr ds:[unk_86f830]
fmul dword ptr ds:[unk_858b8c]
push 1
push 0
push ecx
push edx
push ecx
mov ecx, dword ptr [edi + 010h]
fstp dword ptr [esp]
push 03E8h
push 0C350h
push ecx
mov ecx, eax
call near ptr CTask_86FBB4__constructor
jmp short loc_6662db
loc_6662d9:
xor eax, eax
loc_6662db:
add edi, 020h
mov ecx, dword ptr [edi]
mov edx, dword ptr [edi + 4]
mov esi, dword ptr [edi + 8]
lea edi, [eax + 044h]
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], esi
or byte ptr [eax + 054h], 8
mov dword ptr [eax + 050h], 7
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_66630f:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je near ptr loc_66618e
push 041000000h
push 0
push 0
push 01F4h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
