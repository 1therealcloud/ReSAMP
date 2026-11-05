.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
public _ZN19CInformFriendsEvent3SetEP4CPedP6CEventi
public loc_4ac143
.text segment byte public use32 'CODE'
_ZN19CInformFriendsEvent3SetEP4CPedP6CEventi:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_4ac143
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ac143:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 4], eax
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, ecx
mov dword ptr [esi + 8], edx
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
