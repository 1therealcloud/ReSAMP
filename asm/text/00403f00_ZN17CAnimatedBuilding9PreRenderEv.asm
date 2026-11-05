.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CEntity9PreRenderEv:near
public _ZN17CAnimatedBuilding9PreRenderEv
public loc_403f1e
.text segment byte public use32 'CODE'
_ZN17CAnimatedBuilding9PreRenderEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_403f1e
call near ptr _ZN7CEntity9PreRenderEv
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov ecx, esi
pop esi
jmp near ptr _ZN7CEntity13UpdateRpHAnimEv
loc_403f1e:
pop esi
ret
.text ends
end
