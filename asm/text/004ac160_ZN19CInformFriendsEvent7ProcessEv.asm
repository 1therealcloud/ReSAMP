.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN19CInformFriendsEvent7ProcessEv
public loc_4ac19a
public loc_4ac1ae
public loc_4ac1b5
.text segment byte public use32 'CODE'
_ZN19CInformFriendsEvent7ProcessEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_4ac19a
mov ecx, dword ptr [esi + 8]
cmp ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jae short loc_4ac1b5
mov edx, dword ptr [esi + 4]
mov ecx, dword ptr [eax + 047Ch]
push 0
push edx
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ac19a
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ac19a:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4ac1ae
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 4], 0
loc_4ac1ae:
mov dword ptr [esi + 8], 0FFFFFFFFh
loc_4ac1b5:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
