.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN7CWanted29ClearWantedLevelAndGoOnParoleEv
.text segment byte public use32 'CODE'
_ZN7CWanted29ClearWantedLevelAndGoOnParoleEv:
push esi
mov esi, ecx
fild dword ptr [esi + 02Ch]
push ecx
fstp dword ptr [esp]
push 084h
call near ptr _ZN6CStats13IncrementStatEtf
push -1
call near ptr _Z16FindPlayerWantedi
mov eax, dword ptr [eax]
push -1
mov dword ptr [esi + 4], eax
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
mov dword ptr [esi + 030h], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 010h
mov dword ptr [esi + 010h], edx
mov dword ptr [esi], 0
mov dword ptr [esi + 02Ch], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
