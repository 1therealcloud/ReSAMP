.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler16IsTemporaryEventERK6CEvent:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTask_8700A8__m14
public loc_669511
.text segment byte public use32 'CODE'
CTask_8700A8__m14:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN13CEventHandler16IsTemporaryEventERK6CEvent
add esp, 4
test al, al
jne short loc_669511
mov al, byte ptr [esi + 048h]
test al, al
je short loc_669511
mov edx, dword ptr [esi + 040h]
mov ecx, dword ptr [esi + 044h]
mov byte ptr [esi + 049h], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
sub ecx, eax
mov dword ptr [esi + 044h], ecx
loc_669511:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
