.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAttractor__ctor:near
extern __vt__CEventScriptedAttractor:byte
public CEventScriptedAttractor__ctor
.text segment byte public use32 'CODE'
CEventScriptedAttractor__ctor:
mov eax, dword ptr [esp + 8]
push esi
push 0
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
mov ecx, esi
call near ptr CEventAttractor__ctor
mov dword ptr [esi], offset __vt__CEventScriptedAttractor
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
