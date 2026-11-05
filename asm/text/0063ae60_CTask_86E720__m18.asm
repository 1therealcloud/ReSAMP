.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler16IsTemporaryEventERK6CEvent:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTask_86E720__m18
public loc_63ae8d
public loc_63ae9e
public loc_63aebb
.text segment byte public use32 'CODE'
CTask_86E720__m18:
mov edx, dword ptr [esp + 4]
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
push edi
mov edi, dword ptr [esp + 018h]
push ebp
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
push edx
call dword ptr [eax + 018h]
mov bl, al
test bl, bl
je short loc_63aebb
cmp edi, 1
je short loc_63ae8d
cmp edi, 2
jne short loc_63aebb
loc_63ae8d:
test ebp, ebp
je short loc_63ae9e
push ebp
call near ptr _ZN13CEventHandler16IsTemporaryEventERK6CEvent
add esp, 4
test al, al
jne short loc_63aebb
loc_63ae9e:
mov al, byte ptr [esi + 020h]
test al, al
je short loc_63aebb
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 01Ch]
mov byte ptr [esi + 021h], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
sub ecx, eax
mov dword ptr [esi + 01Ch], ecx
loc_63aebb:
pop edi
pop esi
pop ebp
mov al, bl
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
