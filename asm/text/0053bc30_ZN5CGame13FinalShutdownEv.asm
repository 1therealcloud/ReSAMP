.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern TheText:byte
extern _Z16CdStreamShutdownv:near
extern _ZN14CTempColModels8ShutdownEv:near
extern _ZN5CText6UnloadEh:near
extern _ZN9CPathFind8ShutdownEv:near
extern _ZN9CPedStats8ShutdownEv:near
extern _ZN9CTxdStore8ShutdownEv:near
public _ZN5CGame13FinalShutdownEv
.text segment byte public use32 'CODE'
_ZN5CGame13FinalShutdownEv:
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind8ShutdownEv
call near ptr _ZN14CTempColModels8ShutdownEv
call near ptr _ZN9CTxdStore8ShutdownEv
call near ptr _ZN9CPedStats8ShutdownEv
push 0
mov ecx, offset TheText
call near ptr _ZN5CText6UnloadEh
jmp near ptr _Z16CdStreamShutdownv
db 090h,090h,090h,090h,090h,090h
.text ends
end
