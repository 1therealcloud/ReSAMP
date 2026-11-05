.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDie__ctor:near
extern _ZN13CEventHandler27ComputeKnockOffBikeResponseEP6CEventP5CTaskS3_:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4ba8b0:near
public sub_4ba8b0
public loc_4ba915
public loc_4ba939
public loc_4ba971
public loc_4ba973
public loc_4ba976
.text segment byte public use32 'CODE'
sub_4ba8b0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4ba8b0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je near ptr loc_4ba976
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 020000000h
mov eax, dword ptr [esi]
mov dword ptr [eax + 0540h], 0
mov eax, dword ptr [esi]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_4ba939
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_4ba939
cmp dword ptr [eax + 0590h], 9
je short loc_4ba915
cmp dword ptr [eax + 0594h], 2
jne short loc_4ba939
loc_4ba915:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
push edx
push eax
push ecx
mov ecx, esi
call near ptr _ZN13CEventHandler27ComputeKnockOffBikeResponseEP6CEventP5CTaskS3_
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
loc_4ba939:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_4ba971
push 0
push 0
push 0
push 0
push 0
push 040800000h
push 0Fh
push 0
push 033h
mov ecx, eax
call near ptr CTaskComplexDie__ctor
jmp short loc_4ba973
loc_4ba971:
xor eax, eax
loc_4ba973:
mov dword ptr [esi + 024h], eax
loc_4ba976:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
