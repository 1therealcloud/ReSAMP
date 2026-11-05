.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CdStreamIniti:near
extern _ZN10CMemoryMgr4InitEv:near
extern _ZN13CLocalisation10InitialiseEv:near
extern _ZN4CPad10InitialiseEv:near
extern _ZN8CFileMgr10InitialiseEv:near
public _ZN5CGame22InitialiseOnceBeforeRWEv
.text segment byte public use32 'CODE'
_ZN5CGame22InitialiseOnceBeforeRWEv:
call near ptr _ZN10CMemoryMgr4InitEv
call near ptr _ZN13CLocalisation10InitialiseEv
call near ptr _ZN8CFileMgr10InitialiseEv
push 5
call near ptr _Z12CdStreamIniti
add esp, 4
call near ptr _ZN4CPad10InitialiseEv
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
