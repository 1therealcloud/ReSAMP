.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN24CInformFriendsEventQueue22ms_informFriendsEventsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_a9b01c:byte
public _ZN24CInformFriendsEventQueue7ProcessEv
public loc_4ac2f0
public loc_4ac32a
public loc_4ac33c
public loc_4ac33f
.text segment byte public use32 'CODE'
_ZN24CInformFriendsEventQueue7ProcessEv:
push ebx
push esi
push edi
mov esi, offset _ZN24CInformFriendsEventQueue22ms_informFriendsEventsE
or ebx, 0FFFFFFFFh
jmp short loc_4ac2f0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ac2f0:
mov eax, dword ptr [esi - 4]
test eax, eax
lea edi, [esi - 4]
je short loc_4ac32a
mov ecx, dword ptr [esi + 4]
cmp ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jae short loc_4ac33f
mov edx, dword ptr [esi]
mov ecx, dword ptr [eax + 047Ch]
push 0
push edx
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_4ac32a
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], 0
loc_4ac32a:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ac33c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi], 0
loc_4ac33c:
mov dword ptr [esi + 4], ebx
loc_4ac33f:
add esi, 0Ch
cmp esi, offset unk_a9b01c
jl short loc_4ac2f0
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
