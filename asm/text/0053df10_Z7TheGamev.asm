.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CLoadingScreen14NewChunkLoadedEv:near
extern _ZN14CLoadingScreen16SetLoadingBarMsgEPKcS1_:near
extern _ZN5CGame10InitialiseEPKc:near
extern _ZN6CTimer10InitialiseEv:near
extern _printf:near
extern aDataGta_dat:byte
extern aIntoThegame:byte
extern aStartingGame:byte
public _Z7TheGamev
.text segment byte public use32 'CODE'
_Z7TheGamev:
push offset aIntoThegame
call near ptr _printf
call near ptr _ZN6CTimer10InitialiseEv
push offset aDataGta_dat
call near ptr _ZN5CGame10InitialiseEPKc
push 0
push offset aStartingGame
call near ptr _ZN14CLoadingScreen16SetLoadingBarMsgEPKcS1_
add esp, 010h
jmp near ptr _ZN14CLoadingScreen14NewChunkLoadedEv
db 090h,090h,090h
.text ends
end
