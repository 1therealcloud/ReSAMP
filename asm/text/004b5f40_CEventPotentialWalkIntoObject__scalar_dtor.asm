.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85AF18__destructor:near
extern _ZN6CPools13ms_pEventPoolE:byte
public CEventPotentialWalkIntoObject__scalar_dtor
public loc_4b5f85
public loc_4b5f87
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoObject__scalar_dtor:
push esi
push edi
mov edi, ecx
call near ptr _CEvent_85AF18__destructor
test byte ptr [esp + 0Ch], 1
je short loc_4b5f85
mov esi, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
mov edx, dword ptr [esi]
mov ecx, edi
sub ecx, edx
mov eax, 078787879h
imul ecx
mov ecx, dword ptr [esi + 4]
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
lea eax, [ecx + edx*1]
or byte ptr [eax], 080h
cmp edx, dword ptr [esi + 0Ch]
mov eax, edi
jge short loc_4b5f87
pop edi
mov dword ptr [esi + 0Ch], edx
pop esi
ret 4
loc_4b5f85:
mov eax, edi
loc_4b5f87:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
