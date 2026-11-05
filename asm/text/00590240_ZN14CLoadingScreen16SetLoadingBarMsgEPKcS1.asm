.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN14CLoadingScreen16m_LoadingGxtMsg1E:byte
extern _ZN14CLoadingScreen16m_LoadingGxtMsg2E:byte
public _ZN14CLoadingScreen16SetLoadingBarMsgEPKcS1_
public loc_590258
public loc_59025f
public loc_590278
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen16SetLoadingBarMsgEPKcS1_:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_590258
push offset _ZN14CLoadingScreen16m_LoadingGxtMsg1E
push eax
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 8
jmp short loc_59025f
loc_590258:
mov byte ptr ds:[_ZN14CLoadingScreen16m_LoadingGxtMsg1E], 0
loc_59025f:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_590278
mov dword ptr [esp + 8], offset _ZN14CLoadingScreen16m_LoadingGxtMsg2E
mov dword ptr [esp + 4], eax
jmp near ptr _Z14AsciiToGxtCharPKcPc
loc_590278:
mov byte ptr ds:[_ZN14CLoadingScreen16m_LoadingGxtMsg2E], 0
ret
.text ends
end
