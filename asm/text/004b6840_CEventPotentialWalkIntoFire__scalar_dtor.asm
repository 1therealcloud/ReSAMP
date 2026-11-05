.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPotentialWalkIntoFire__dtor:near
extern _ZN6CPools13ms_pEventPoolE:byte
public CEventPotentialWalkIntoFire__scalar_dtor
public loc_4b6887
public loc_4b6889
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoFire__scalar_dtor:
push esi
call near ptr CEventPotentialWalkIntoFire__dtor
test byte ptr [esp + 8], 1
je short loc_4b6887
mov esi, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
push ebx
mov ebx, dword ptr [esi]
mov edx, ecx
sub edx, ebx
mov eax, 078787879h
imul edx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esi + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [esi + 0Ch]
pop ebx
mov eax, ecx
jge short loc_4b6889
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_4b6887:
mov eax, ecx
loc_4b6889:
pop esi
ret 4
db 090h,090h,090h
.text ends
end
