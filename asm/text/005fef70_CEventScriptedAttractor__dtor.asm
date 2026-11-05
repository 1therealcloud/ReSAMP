.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAttractor__dtor:near
extern __vt__CEventScriptedAttractor:byte
public CEventScriptedAttractor__dtor
.text segment byte public use32 'CODE'
CEventScriptedAttractor__dtor:
mov dword ptr [ecx], offset __vt__CEventScriptedAttractor
jmp near ptr CEventAttractor__dtor
db 090h,090h,090h,090h,090h
.text ends
end
