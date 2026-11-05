.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler16IsTemporaryEventERK6CEvent:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTask_86E74C__m14
public loc_63b311
.text segment byte public use32 'CODE'
CTask_86E74C__m14:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN13CEventHandler16IsTemporaryEventERK6CEvent
add esp, 4
test al, al
jne short loc_63b311
mov al, byte ptr [esi + 028h]
test al, al
je short loc_63b311
mov edx, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 024h]
mov byte ptr [esi + 029h], 1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, edx
sub ecx, eax
mov dword ptr [esi + 024h], ecx
loc_63b311:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
