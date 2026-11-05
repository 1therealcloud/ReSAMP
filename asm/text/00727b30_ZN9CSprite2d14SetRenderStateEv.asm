.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _ZN9CSprite2d14SetRenderStateEv
public loc_727b45
.text segment byte public use32 'CODE'
_ZN9CSprite2d14SetRenderStateEv:
mov eax, dword ptr [ecx]
test eax, eax
jne short loc_727b45
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
call dword ptr [eax + 020h]
add esp, 8
ret
loc_727b45:
mov ecx, dword ptr [eax]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
push 1
call dword ptr [edx + 020h]
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
