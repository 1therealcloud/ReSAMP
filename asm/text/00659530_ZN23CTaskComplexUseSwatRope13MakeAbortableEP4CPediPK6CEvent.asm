.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_blendDist_:byte
public _ZN23CTaskComplexUseSwatRope13MakeAbortableEP4CPediPK6CEvent
public loc_6595b6
public loc_659612
.text segment byte public use32 'CODE'
_ZN23CTaskComplexUseSwatRope13MakeAbortableEP4CPediPK6CEvent:
sub esp, 0Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 01Ch]
cmp ebp, 2
push esi
mov esi, dword ptr [esp + 024h]
sete al
test al, al
push edi
mov edi, dword ptr [esp + 020h]
mov ebx, ecx
jne short loc_6595b6
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 0Ah
je short loc_6595b6
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 034h
je short loc_6595b6
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 03Ah
je short loc_6595b6
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 042h
je short loc_6595b6
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 040h
je short loc_6595b6
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 049h
je short loc_6595b6
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 029h
je short loc_6595b6
fld dword ptr [edi + 0540h]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 5
jp short loc_659612
loc_6595b6:
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx]
push esi
push ebp
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_659612
mov edx, dword ptr [edi + 01Ch]
and dword ptr [edi + 046Ch], 0FFFFFFFEh
mov eax, 1
or edx, eax
mov dword ptr [edi + 01Ch], edx
add edi, 044h
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [edi], ecx
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], ecx
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 0Ch
loc_659612:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h
.text ends
end
