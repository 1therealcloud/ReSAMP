.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveSeekEntity__ctor:near
extern CTaskSimpleHitHead__ctor:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_695e40:near
extern sub_5f13a0:near
extern unk_858b90:byte
extern unk_859e30:byte
extern unk_859e34:byte
extern unk_85bacc:byte
extern unk_870c28:byte
public CTaskComplexFollowPedFootsteps__m2C
public loc_695ed6
public loc_695f1c
public loc_695f83
public loc_695f93
public loc_695f95
public loc_695fa8
public loc_695fc5
public loc_695fcf
.text segment byte public use32 'CODE'
CTaskComplexFollowPedFootsteps__m2C:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_695e40
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 0Ch]
test edi, edi
je near ptr loc_695f93
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je near ptr loc_695f93
mov edx, dword ptr [esp + 028h]
xor eax, eax
cmp edx, 0384h
jg near ptr loc_695f83
je near ptr loc_695f1c
cmp edx, 0CBh
je short loc_695ed6
cmp edx, 01F4h
jne near ptr loc_695f95
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 3
je near ptr loc_695f93
mov ecx, eax
call near ptr CTaskSimpleHitHead__ctor
pop edi
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 8
loc_695ed6:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je near ptr loc_695f93
push 041000000h
push 0
push 0
push 02710h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop edi
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 8
loc_695f1c:
lea eax, [ecx + 4]
mov edx, dword ptr [eax]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [eax + 8]
push 0
mov dword ptr [esp + 018h], eax
call near ptr sub_5f13a0
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 2
je short loc_695f93
mov ecx, dword ptr ds:[unk_870c28]
push 0
push 0
push ecx
movsx ecx, word ptr [esi + 01Ch]
lea edx, [esp + 018h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
pop edi
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 8
loc_695f83:
cmp edx, 038Bh
je short loc_695fa8
cmp edx, 0516h
jne short loc_695f95
loc_695f93:
xor eax, eax
loc_695f95:
pop edi
pop esi
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 8
loc_695fa8:
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_695fc5
fld dword ptr ds:[unk_85bacc]
fmul dword ptr ds:[unk_858b90]
fstp dword ptr [esp + 028h]
jmp short loc_695fcf
loc_695fc5:
mov edx, dword ptr ds:[unk_85bacc]
mov dword ptr [esp + 028h], edx
loc_695fcf:
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 020h], 1
je short loc_695f93
mov ecx, dword ptr ds:[unk_859e34]
mov edx, dword ptr ds:[unk_859e30]
push 1
push 1
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
mov edx, dword ptr [esi + 0Ch]
push ecx
push 03E8h
push 0C350h
push edx
mov ecx, eax
call near ptr CTaskComplexMoveSeekEntity__ctor
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
