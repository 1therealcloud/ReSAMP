.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_5dedc0
public loc_5dedd9
public loc_5dee08
public loc_5dee3c
.text segment byte public use32 'CODE'
sub_5dedc0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0748h]
cmp eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jb short loc_5dedd9
mov al, byte ptr [esp + 010h]
test al, al
je short loc_5dee3c
loc_5dedd9:
mov ecx, dword ptr [esi + 046Ch]
mov edx, dword ptr [esp + 8]
and ecx, 0FFFFFFF7h
or ecx, 4
push edi
lea edi, [esi + 0738h]
mov dword ptr [esi + 046Ch], ecx
mov ecx, dword ptr [edi]
test ecx, ecx
mov dword ptr [esi + 073Ch], edx
je short loc_5dee08
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5dee08:
mov eax, dword ptr [esi + 0530h]
cmp eax, 032h
mov dword ptr [edi], 0
mov dword ptr [esi + 0748h], 0
pop edi
je short loc_5dee3c
cmp eax, 03Ah
je short loc_5dee3c
test dword ptr [esi + 046Ch], 04000000h
jne short loc_5dee3c
and dword ptr [esi + 0528h], 0FFFFFFFDh
loc_5dee3c:
pop esi
ret 0Ch
.text ends
end
