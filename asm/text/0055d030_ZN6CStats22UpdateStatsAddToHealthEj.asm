.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats20m_AddToHealthCounterE:byte
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern unk_858c54:byte
extern unk_b78f3c:byte
extern unk_b78ff8:byte
public _ZN6CStats22UpdateStatsAddToHealthEj
public loc_55d050
public loc_55d087
.text segment byte public use32 'CODE'
_ZN6CStats22UpdateStatsAddToHealthEj:
mov eax, dword ptr ds:[_ZN6CStats20m_AddToHealthCounterE]
add eax, dword ptr [esp + 4]
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov dword ptr ds:[_ZN6CStats20m_AddToHealthCounterE], eax
jge short loc_55d050
fadd dword ptr ds:[unk_858c54]
loc_55d050:
fcomp dword ptr ds:[unk_b78ff8]
fnstsw ax
test ah, 041h
jne short loc_55d087
mov eax, dword ptr ds:[unk_b78f3c]
push eax
push 018h
call near ptr _ZN6CStats13IncrementStatEtf
mov ecx, dword ptr ds:[unk_b78f3c]
push ecx
push 018h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
mov dword ptr ds:[_ZN6CStats20m_AddToHealthCounterE], 0
loc_55d087:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
