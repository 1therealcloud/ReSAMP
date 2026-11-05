.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RsRwInitializePv:near
extern _Z7RsTimerv:near
extern _ZN5CGame20InitialiseRenderWareEv:near
extern _srand:near
public _Z8GameInitv
public loc_5bf3c3
.text segment byte public use32 'CODE'
_Z8GameInitv:
push 0
call near ptr _Z14RsRwInitializePv
add esp, 4
test eax, eax
je short loc_5bf3c3
call near ptr _ZN5CGame20InitialiseRenderWareEv
loc_5bf3c3:
call near ptr _Z7RsTimerv
push eax
call near ptr _srand
pop ecx
ret
.text ends
end
