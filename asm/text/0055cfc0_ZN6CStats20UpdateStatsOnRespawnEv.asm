.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats14m_DeathCounterE:byte
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern unk_858c54:byte
extern unk_85a700:byte
extern unk_b78f74:byte
extern unk_b78ff4:byte
extern unk_b793e0:byte
public _ZN6CStats20UpdateStatsOnRespawnEv
public loc_55cfd6
public loc_55d017
public loc_55d023
.text segment byte public use32 'CODE'
_ZN6CStats20UpdateStatsOnRespawnEv:
push ecx
mov eax, dword ptr ds:[_ZN6CStats14m_DeathCounterE]
fild dword ptr ds:[_ZN6CStats14m_DeathCounterE]
test eax, eax
jge short loc_55cfd6
fadd dword ptr ds:[unk_858c54]
loc_55cfd6:
fcomp dword ptr ds:[unk_b78ff4]
fnstsw ax
test ah, 041h
jne short loc_55d023
fld dword ptr ds:[unk_b793e0]
fcomp dword ptr ds:[unk_85a700]
fnstsw ax
test ah, 041h
jne short loc_55d017
mov ecx, dword ptr ds:[unk_b78f74]
push ecx
push 018h
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f74]
push edx
push 018h
push 0
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
loc_55d017:
mov dword ptr ds:[_ZN6CStats14m_DeathCounterE], 0
pop ecx
ret
loc_55d023:
inc dword ptr ds:[_ZN6CStats14m_DeathCounterE]
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
