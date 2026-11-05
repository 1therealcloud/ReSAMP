.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler16IsTemporaryEventERK6CEvent:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTask_86E74C__m18
public loc_63b14d
public loc_63b15e
public loc_63b17b
.text segment byte public use32 'CODE'
CTask_86E74C__m18:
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
je short loc_63b17b
cmp edi, 1
je short loc_63b14d
cmp edi, 2
jne short loc_63b17b
loc_63b14d:
test ebp, ebp
je short loc_63b15e
push ebp
call near ptr _ZN13CEventHandler16IsTemporaryEventERK6CEvent
add esp, 4
test al, al
jne short loc_63b17b
loc_63b15e:
mov al, byte ptr [esi + 028h]
test al, al
je short loc_63b17b
mov edx, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 024h]
mov byte ptr [esi + 029h], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
sub ecx, eax
mov dword ptr [esi + 024h], ecx
loc_63b17b:
pop edi
pop esi
pop ebp
mov al, bl
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
