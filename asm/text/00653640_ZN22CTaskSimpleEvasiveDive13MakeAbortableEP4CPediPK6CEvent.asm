.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN22CTaskSimpleEvasiveDive13MakeAbortableEP4CPediPK6CEvent
public loc_653655
public loc_65365a
public loc_65368e
public loc_653694
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleEvasiveDive13MakeAbortableEP4CPediPK6CEvent:
cmp dword ptr [esp + 8], 2
jne short loc_65365a
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_653655
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_653655:
mov al, 1
ret 0Ch
loc_65365a:
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
je short loc_653694
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_653694
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_653694
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 2
jne short loc_653694
mov esi, dword ptr [esi + 01Ch]
cmp esi, 031h
je short loc_65368e
cmp esi, 032h
jne short loc_653694
loc_65368e:
mov al, 1
pop esi
ret 0Ch
loc_653694:
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
