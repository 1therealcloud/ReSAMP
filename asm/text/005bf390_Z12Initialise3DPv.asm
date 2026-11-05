.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RsRwInitializePv:near
extern _ZN5CGame20InitialiseRenderWareEv:near
public _Z12Initialise3DPv
public loc_5bf3aa
.text segment byte public use32 'CODE'
_Z12Initialise3DPv:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _Z14RsRwInitializePv
add esp, 4
test eax, eax
je short loc_5bf3aa
call near ptr _ZN5CGame20InitialiseRenderWareEv
movzx eax, al
ret
loc_5bf3aa:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
