.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexUseScriptedAttractor:byte
public CTaskComplexUseScriptedAttractor__constructor
.text segment byte public use32 'CODE'
CTaskComplexUseScriptedAttractor__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTaskComplexUseScriptedAttractor
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
