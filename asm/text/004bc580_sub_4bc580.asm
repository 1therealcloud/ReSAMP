.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler16IsTemporaryEventERK6CEvent:near
public sub_4bc580
public loc_4bc59a
public loc_4bc5c2
public loc_4bc5e4
public loc_4bc5ee
public loc_4bc5f5
.text segment byte public use32 'CODE'
sub_4bc580:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
test eax, eax
push edi
je short loc_4bc59a
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx]
pop edi
pop esi
mov dword ptr [esp + 4], eax
jmp dword ptr [edx + 02Ch]
loc_4bc59a:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4bc5f5
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr _ZN13CEventHandler16IsTemporaryEventERK6CEvent
add esp, 4
test al, al
je short loc_4bc5c2
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [edi]
push ecx
mov ecx, edi
call dword ptr [eax + 02Ch]
pop edi
pop esi
ret 4
loc_4bc5c2:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [edi]
push eax
mov ecx, edi
call dword ptr [edx + 02Ch]
test al, al
je short loc_4bc5ee
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_4bc5e4
mov edx, dword ptr [edi]
push esi
mov ecx, edi
call dword ptr [edx + 02Ch]
test al, al
je short loc_4bc5ee
loc_4bc5e4:
pop edi
mov eax, 1
pop esi
ret 4
loc_4bc5ee:
pop edi
xor eax, eax
pop esi
ret 4
loc_4bc5f5:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
