.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern __ftol2:near
extern __vt__CTask_86FA68:byte
extern _eh_handler_660b30:near
extern _rand:near
extern unk_858b14:byte
extern unk_85b320:byte
extern unk_8631f0:byte
public CTask_86FA8C__m20
public loc_660b87
public loc_660bc8
public loc_660c1c
public loc_660ca2
.text segment byte public use32 'CODE'
CTask_86FA8C__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_660b30
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0398h
jne short loc_660bc8
mov esi, dword ptr [esi + 010h]
cmp esi, -1
jne short loc_660b87
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_8631f0]
call near ptr __ftol2
mov esi, eax
loc_660b87:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je near ptr loc_660ca2
push 041000000h
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
pop esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_660bc8:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
jne short loc_660c1c
push 0Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
test esi, esi
mov dword ptr [esp + 014h], 1
je near ptr loc_660ca2
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset __vt__CTask_86FA68
mov byte ptr [esi + 8], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_660c1c:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 04BEh
jne short loc_660ca2
mov al, byte ptr [esi + 015h]
test al, al
je short loc_660ca2
mov al, byte ptr [esi + 014h]
test al, al
je short loc_660ca2
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 2
je short loc_660ca2
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85b320]
call near ptr __ftol2
push 0
mov ecx, 0117h
sub ecx, eax
push 040800000h
push ecx
push 034h
mov ecx, esi
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
pop esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
loc_660ca2:
mov ecx, dword ptr [esp + 0Ch]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
