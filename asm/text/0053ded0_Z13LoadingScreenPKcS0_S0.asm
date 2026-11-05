.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CLoadingScreen14NewChunkLoadedEv:near
extern _ZN14CLoadingScreen16SetLoadingBarMsgEPKcS1_:near
public _Z13LoadingScreenPKcS0_S0_
public loc_53dee6
.text segment byte public use32 'CODE'
_Z13LoadingScreenPKcS0_S0_:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_53dee6
mov ecx, dword ptr [esp + 8]
push ecx
push eax
call near ptr _ZN14CLoadingScreen16SetLoadingBarMsgEPKcS1_
add esp, 8
loc_53dee6:
jmp near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
db 090h,090h,090h,090h,090h
.text ends
end
