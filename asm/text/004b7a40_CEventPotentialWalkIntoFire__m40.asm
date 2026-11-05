.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPotentialWalkIntoFire__ctor:near
extern CPool_CEvent_New:near
extern _ZN6CPools13ms_pEventPoolE:byte
public CEventPotentialWalkIntoFire__m40
public loc_4b7a67
.text segment byte public use32 'CODE'
CEventPotentialWalkIntoFire__m40:
push esi
mov esi, ecx
mov ecx, dword ptr ds:[_ZN6CPools13ms_pEventPoolE]
call near ptr CPool_CEvent_New
test eax, eax
je short loc_4b7a67
mov ecx, dword ptr [esi + 028h]
mov edx, dword ptr [esi + 020h]
push ecx
push edx
add esi, 014h
push esi
mov ecx, eax
call near ptr CEventPotentialWalkIntoFire__ctor
pop esi
ret
loc_4b7a67:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
